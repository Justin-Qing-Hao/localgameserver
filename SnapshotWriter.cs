using System;
using System.Buffers;
using System.IO;
using System.Text.Json;
using System.Text.Json.Nodes;

/// <summary>将 JSON 分块写入目标流，避开整份存档转成字符串再编码的额外内存开销。</summary>
internal sealed class SnapshotWriter : IBufferWriter<byte>
{

	private readonly Stream output;

	private byte[] buffer = new byte[16384];

	internal SnapshotWriter(Stream output)
	{
		this.output = output;
	}

	public void Advance(int count)
	{
		if (count < 0 || count > buffer.Length)
		{
			throw new ArgumentOutOfRangeException("count");
		}
		output.Write(buffer, 0, count);
	}

	private void Ensure(int sizeHint)
	{
		if (sizeHint < 0)
		{
			throw new ArgumentOutOfRangeException("sizeHint");
		}
		if (sizeHint > buffer.Length)
		{
			buffer = new byte[sizeHint];
		}
	}

	public Memory<byte> GetMemory(int sizeHint = 0)
	{
		Ensure(sizeHint);
		return buffer;
	}

	public Span<byte> GetSpan(int sizeHint = 0)
	{
		Ensure(sizeHint);
		return buffer;
	}


	internal static void WriteDocument(Stream output, JsonObject user, JsonObject info)
	{
		using Utf8JsonWriter utf8JsonWriter = new Utf8JsonWriter(new SnapshotWriter(output));
		utf8JsonWriter.WriteStartObject();
		utf8JsonWriter.WritePropertyName("user");
		if (user == null)
		{
			utf8JsonWriter.WriteNullValue();
		}
		else
		{
			user.WriteTo(utf8JsonWriter);
		}
		utf8JsonWriter.WritePropertyName("info");
		if (info == null)
		{
			utf8JsonWriter.WriteNullValue();
		}
		else
		{
			info.WriteTo(utf8JsonWriter);
		}
		utf8JsonWriter.WriteEndObject();
		utf8JsonWriter.Flush();
	}

	/// <summary>先在同目录写完并关闭临时文件，再替换目标。原子性仅限单个文件，主档与角色快照分别写入。</summary>
	internal static void WriteAtomic(string path, Action<Stream> write)
	{
		string text = path + ".new-" + Guid.NewGuid().ToString("N");
		try
		{
			using (FileStream fileStream = new FileStream(text, FileMode.Create, FileAccess.Write, FileShare.Read))
			{
				write(fileStream);
			}
			File.Move(text, path, overwrite: true);
		}
		finally
		{
			if (File.Exists(text))
			{
				File.Delete(text);
			}
		}
	}
}
