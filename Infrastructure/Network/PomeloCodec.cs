using System;
using System.IO;
using System.Text;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Threading;
using System.Threading.Tasks;

/// <summary>客户端使用原始 TCP。每帧为 1 字节类型、3 字节大端长度和消息体。</summary>
internal static class PomeloCodec
{
    internal const byte Handshake = 1, HandshakeAck = 2, Heartbeat = 3, Data = 4;

    internal static async Task<Package?> ReadAsync(Stream stream, CancellationToken token)
    {
        var header = new byte[4];
        try
        {
            await stream.ReadExactlyAsync(header, token);
            int length = (header[1] << 16) | (header[2] << 8) | header[3];
            var body = new byte[length];
            await stream.ReadExactlyAsync(body, token);
            return new Package(header[0], body);
        }
        catch (EndOfStreamException)
        {
            // 断线时可能只收到了半帧，不能把残缺请求交给业务层。
            return null;
        }
    }

    internal static async Task WriteAsync(Stream stream, byte type, byte[] body, CancellationToken token)
    {
        if (body.Length > 0xffffff)
            throw new InvalidDataException("Pomelo 帧长度超过 24 位上限");
        var frame = new byte[4 + body.Length];
        frame[0] = type;
        frame[1] = (byte)(body.Length >> 16);
        frame[2] = (byte)(body.Length >> 8);
        frame[3] = (byte)body.Length;
        body.CopyTo(frame, 4);

        // 充值和剧情会在同一连接主动推送，必须与普通回包共用写锁，避免帧交错。
        var gate = RechargeService.WriteGate(stream);
        await gate.WaitAsync(token);
        try
        {
            await stream.WriteAsync(frame, token);
        }
        finally
        {
            gate.Release();
        }
    }

    internal static Message? DecodeMessage(byte[] body)
    {
        if (body.Length == 0) return null;
        using var input = new MemoryStream(body, writable: false);
        using var reader = new BinaryReader(input);
        int type = (reader.ReadByte() >> 1) & 7;
        int id = type is 0 or 2 ? reader.Read7BitEncodedInt() : 0;
        string route = string.Empty;
        if (type is 0 or 1 or 3)
        {
            if (input.Position >= input.Length) return null;
            int length = reader.ReadByte();
            if (length > input.Length - input.Position) return null;
            route = Encoding.UTF8.GetString(reader.ReadBytes(length));
        }

        // 兼容客户端省略 JSON 参数的通知。
        JsonObject payload = new();
        if (input.Position < input.Length)
        {
            try
            {
                payload = JsonNode.Parse(body.AsSpan((int)input.Position)) as JsonObject ?? new();
            }
            catch (JsonException) { /* 沿用旧协议的空参数处理 */ }
        }
        return new Message(type, id, route, payload);
    }

    internal static byte[] EncodeResponse(int id, JsonObject payload)
    {
        using var output = new MemoryStream();
        using var writer = new BinaryWriter(output);
        writer.Write((byte)(2 << 1)); // RESPONSE，随后是变长请求编号和 UTF-8 JSON。
        writer.Write7BitEncodedInt(id);
        writer.Write(Encoding.UTF8.GetBytes(payload.ToJsonString()));
        return output.ToArray();
    }
}
