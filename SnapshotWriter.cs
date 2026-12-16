using System;
using System.Buffers;
using System.IO;
using System.Text.Json;
using System.Text.Json.Nodes;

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

	internal static void AtomicSave(GameState state)
	{
		WriteAtomic(state.path, state.user, state.info);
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

	internal static void WriteAtomic(string path, JsonObject user, JsonObject info)
	{
		string text = path + ".new-" + Guid.NewGuid().ToString("N");
		try
		{
			using (FileStream fileStream = new FileStream(text, FileMode.Create, FileAccess.Write, FileShare.Read))
			{
				WriteDocument(fileStream, user, info);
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
