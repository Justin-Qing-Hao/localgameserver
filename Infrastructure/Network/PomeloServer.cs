using System;
using System.Net.Sockets;
using System.Threading;
using System.Threading.Tasks;

/// <summary>负责握手、心跳和请求应答。玩法分发与存档事务仍由 GameState.Handle 处理。</summary>
internal sealed class PomeloServer(int port, GameState game) : LocalTcpService(port)
{
    private static readonly byte[] Greeting = """{"code":200,"sys":{"heartbeat":60}}"""u8.ToArray();

    protected override async Task ServeAsync(NetworkStream stream, CancellationToken token)
    {
        if (await PomeloCodec.ReadAsync(stream, token) is not { Type: PomeloCodec.Handshake })
            return;

        RechargeService.Attach(stream);
        try
        {
            await PomeloCodec.WriteAsync(stream, PomeloCodec.Handshake, Greeting, token);
            while (await PomeloCodec.ReadAsync(stream, token) is Package frame)
            {
                switch (frame.Type)
                {
                    case PomeloCodec.HandshakeAck:
                        break;
                    case PomeloCodec.Heartbeat:
                        await PomeloCodec.WriteAsync(stream, PomeloCodec.Heartbeat, Array.Empty<byte>(), token);
                        break;
                    case PomeloCodec.Data:
                        if (PomeloCodec.DecodeMessage(frame.Body) is Message message)
                            await DispatchAsync(stream, message, token);
                        break;
                }
            }
        }
        finally
        {
            RechargeService.Detach(stream);
        }
    }

    private async Task DispatchAsync(NetworkStream stream, Message request, CancellationToken token)
    {
        var reply = game.Handle(request.Route, request.Payload);
        if (reply.ContainsKey("__storyEvents"))
        {
            var gate = RechargeService.WriteGate(stream);
            await gate.WaitAsync(token);
            try { StoryPrototype.Push(stream, reply); }
            finally { gate.Release(); }
        }
        if (request.Id == 0) return; // 通知不需要响应，剧情推送仍需发送。
        var body = PomeloCodec.EncodeResponse(request.Id, reply);
        await PomeloCodec.WriteAsync(stream, PomeloCodec.Data, body, token);
    }
}
