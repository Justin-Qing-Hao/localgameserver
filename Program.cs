using System;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Runtime.CompilerServices;
using System.Text;
using System.Text.Json.Nodes;
using System.Threading;
using System.Threading.Tasks;

[CompilerGenerated]
internal class Program
{
	private static async Task Main(string[] args)
	{
		string fullPath = Path.GetFullPath((args.Length != 0) ? args[0] : Path.Combine(AppContext.BaseDirectory, "..", "air_app"));
		string text = Path.Combine(AppContext.BaseDirectory, "data");
		Directory.CreateDirectory(text);
		string fullPath2 = Path.GetFullPath(Path.Combine(fullPath, "..", "config"));
		if (!ConfigFiles.Exists(Path.Combine(fullPath2, "Equipment.json")))
		{
			throw new FileNotFoundException("The local game configuration archive is missing", Path.Combine(fullPath2, "game-config.zip"));
		}
		GameState state = new GameState(Path.Combine(text, "savegame.json"), fullPath2);
		Console.WriteLine("[local] root=" + fullPath);
        Console.WriteLine($"[local] http=127.0.0.1:{8000}, pomelo=127.0.0.1:{3010}, policy=127.0.0.1:{843}");
        DiagnosticLog.Write("[local] root=" + fullPath);
		DiagnosticLog.Write($"[local] http=127.0.0.1:{8000}, pomelo=127.0.0.1:{3010}, policy=127.0.0.1:{843}");
		CancellationTokenSource stop = new CancellationTokenSource();
		try
		{
			Console.CancelKeyPress += (object? _, ConsoleCancelEventArgs e) =>
			{
				e.Cancel = true;
				stop.Cancel();
			};
			await Task.WhenAll(RunHttp(fullPath, state, stop.Token), RunPolicy(stop.Token), RunPomelo(state, stop.Token));
		}
		finally
		{
			if (stop != null)
			{
				((IDisposable)stop).Dispose();
			}
		}
		static string ContentType(string path)
		{
			string text2 = Path.GetExtension(path).ToLowerInvariant();
			if (text2 != null)
			{
				int length = text2.Length;
				if (length != 4)
				{
					if (length == 5)
					{
						switch (text2[2])
						{
						case 't':
							break;
						case 's':
							if (text2 == ".json")
							{
								return "application/json";
							}
							goto IL_01af;
						case 'p':
							goto IL_00ce;
						default:
							goto IL_01af;
						}
						if (text2 == ".html")
						{
							goto IL_0167;
						}
					}
				}
				else
				{
					switch (text2[1])
					{
					case 'h':
						break;
					case 'x':
						if (text2 == ".xml")
						{
							return "application/xml";
						}
						goto IL_01af;
					case 's':
						if (text2 == ".swf")
						{
							return "application/x-shockwave-flash";
						}
						goto IL_01af;
					case 'p':
						if (text2 == ".png")
						{
							return "image/png";
						}
						goto IL_01af;
					case 'j':
						goto IL_012b;
					case 'g':
						if (text2 == ".gif")
						{
							return "image/gif";
						}
						goto IL_01af;
					case 'm':
						if (text2 == ".mp3")
						{
							return "audio/mpeg";
						}
						goto IL_01af;
					case 'c':
						if (text2 == ".css")
						{
							return "text/css";
						}
						goto IL_01af;
					default:
						goto IL_01af;
					}
					if (text2 == ".htm")
					{
						goto IL_0167;
					}
				}
			}
			goto IL_01af;
			IL_018f:
			return "image/jpeg";
			IL_012b:
			if (text2 == ".jpg")
			{
				goto IL_018f;
			}
			goto IL_01af;
			IL_00ce:
			if (text2 == ".jpeg")
			{
				goto IL_018f;
			}
			goto IL_01af;
			IL_01af:
			return "application/octet-stream";
			IL_0167:
			return "text/html; charset=utf-8";
		}
		static Message? DecodeMessage(byte[] body)
		{
			if (body.Length == 0)
			{
				return null;
			}
			int pos = 0;
			int num = (body[pos++] >> 1) & 7;
			int id = 0;
			if (num == 0 || num == 2)
			{
				id = ReadVarint(body, ref pos);
			}
			string route;
			if (((uint)num <= 1u || num == 3) ? true : false)
			{
				if (pos >= body.Length)
				{
					return null;
				}
				byte b = body[pos++];
				if (pos + b > body.Length)
				{
					return null;
				}
				route = Encoding.UTF8.GetString(body, pos, b);
				pos += b;
			}
			else
			{
				route = string.Empty;
			}
			string json = ((pos < body.Length) ? Encoding.UTF8.GetString(body, pos, body.Length - pos) : "{}");
			JsonObject payload;
			try
			{
				payload = JsonNode.Parse(json)?.AsObject() ?? new JsonObject();
			}
			catch
			{
				payload = new JsonObject();
			}
			return new Message(num, id, route, payload);
		}
		static byte[] EncodeResponse(int id, JsonObject payload)
		{
			using MemoryStream memoryStream = new MemoryStream();
			memoryStream.WriteByte(4);
			WriteVarint(memoryStream, id);
			byte[] bytes = Encoding.UTF8.GetBytes(payload.ToJsonString());
			memoryStream.Write(bytes);
			return memoryStream.ToArray();
		}
		static async Task<byte[]?> ReadExactly(Stream stream, int length)
		{
			byte[] buffer = new byte[length];
			int num;
			for (int offset = 0; offset < length; offset += num)
			{
				num = await stream.ReadAsync(buffer.AsMemory(offset, length - offset));
				if (num == 0)
				{
					return null;
				}
			}
			return buffer;
		}
		static async Task<byte[]?> ReadHeader(Stream stream)
		{
			List<byte> bytes = new List<byte>();
			byte[] buffer = new byte[1];
			while (bytes.Count < 65536)
			{
				if (await stream.ReadAsync(buffer) == 0)
				{
					return null;
				}
				bytes.Add(buffer[0]);
				if (bytes.Count >= 4)
				{
					if (bytes[bytes.Count - 4] == 13)
					{
						if (bytes[bytes.Count - 3] == 10)
						{
							if (bytes[bytes.Count - 2] == 13)
							{
								if (bytes[bytes.Count - 1] == 10)
								{
									return bytes.ToArray();
								}
							}
						}
					}
				}
			}
			return null;
		}
		static async Task<Package?> ReadPackage(Stream stream)
		{
			byte[] header = await ReadExactly(stream, 4);
			if (header == null)
			{
				return null;
			}
			int length = (header[1] << 16) | (header[2] << 8) | header[3];
			byte[] array = await ReadExactly(stream, length);
			return (array == null) ? ((Package?)null) : new Package?(new Package(header[0], array));
		}
		static int ReadVarint(byte[] data, ref int pos)
		{
			int num = 0;
			int num2 = 0;
			while (pos < data.Length)
			{
				byte b = data[pos++];
				num |= (b & 0x7F) << num2;
				if ((b & 0x80) == 0)
				{
					break;
				}
				num2 += 7;
			}
			return num;
		}
		static async Task RunHttp(string root, GameState state, CancellationToken cancellationToken)
		{
			TcpListener listener = new TcpListener(IPAddress.Loopback, 8000);
			listener.Start();
			try
			{
				while (!cancellationToken.IsCancellationRequested)
				{
					TcpClient client = await listener.AcceptTcpClientAsync(cancellationToken);
					Task.Run(() => ServeHttp(client, root, state), cancellationToken);
				}
			}
			catch (OperationCanceledException)
			{
			}
			finally
			{
				listener.Stop();
			}
		}
		static async Task RunPolicy(CancellationToken cancellationToken)
		{
			TcpListener listener = new TcpListener(IPAddress.Loopback, 843);
			listener.Start();
			byte[] body = Encoding.ASCII.GetBytes("<cross-domain-policy><allow-access-from domain=\"*\" to-ports=\"*\" /></cross-domain-policy>\0");
			try
			{
				while (!cancellationToken.IsCancellationRequested)
				{
					TcpClient client = await listener.AcceptTcpClientAsync(cancellationToken);
					Task.Run(async () =>
					{
						using (client)
						{
							using NetworkStream stream = client.GetStream();
							_ = 1;
							try
							{
								byte[] array = new byte[256];
								await stream.ReadAsync(array);
								await stream.WriteAsync(body);
							}
							catch
							{
							}
						}
					}, cancellationToken);
				}
			}
			catch (OperationCanceledException)
			{
			}
			finally
			{
				listener.Stop();
			}
		}
		static async Task RunPomelo(GameState state2, CancellationToken cancellationToken)
		{
			TcpListener listener = new TcpListener(IPAddress.Loopback, 3010);
			listener.Start();
			try
			{
				while (!cancellationToken.IsCancellationRequested)
				{
					TcpClient client = await listener.AcceptTcpClientAsync(cancellationToken);
					Task.Run(() => ServePomelo(client, state2), cancellationToken);
				}
			}
			catch (OperationCanceledException)
			{
			}
			finally
			{
				listener.Stop();
			}
		}
		static async Task ServeHttp(TcpClient client, string root, GameState state)
		{
			using (client)
			{
				using NetworkStream stream = client.GetStream();
				_ = 6;
				try
				{
					byte[] array = await ReadHeader(stream);
					if (array == null)
					{
						return;
					}
					string[] array2 = Encoding.ASCII.GetString(array).Split("\r\n")[0].Split(' ', StringSplitOptions.RemoveEmptyEntries);
					if (array2.Length < 2)
					{
						return;
					}
					string method = array2[0];
					string path = Uri.UnescapeDataString(array2[1].Split('?')[0]);
					int end = path.Length > 1 ? path.IndexOf('/', 1) : -1;
					if (method == "GET" && path.StartsWith("/__zm5", StringComparison.Ordinal)
						&& end > 0
						&& path[1..end] is "__zm5st" or "__zm5rb" or "__zm5aw" or "__zm5fz" or "__zm5pf" or "__zm5sc" or "__zm5sp" or "__zm5stuck_js")
					{
						// A failed trace request can trigger another Flash IOError report.
						string tag = path[(end + 1)..];
						bool frame = path[1..end] == "__zm5st" && tag.Length > 7 && tag[0] == 'S'
							&& tag.EndsWith("_error", StringComparison.Ordinal) && int.TryParse(tag.AsSpan(1, tag.Length - 7), out _);
						if (!frame)
							DiagnosticLog.Write("[client] " + path[..Math.Min(1024, path.Length)].Replace('\r', ' ').Replace('\n', ' '));
						await WriteHttp(stream, 200, "image/gif", Convert.FromBase64String("R0lGODlhAQABAIAAAAAAAP///ywAAAAAAQABAAACAUwAOw=="));
						return;
					}
					DiagnosticLog.Write("[http] " + array2[0] + " " + path);
					if (path == "/recharge" || path == "/recharge/" || path.StartsWith("/recharge/", StringComparison.Ordinal))
					{
						await ServeRecharge(stream, state, method, path, array);
						return;
					}
					if (path == "/activity-display.json")
					{
						await WriteHttp(stream, 200, "application/json; charset=utf-8", Encoding.UTF8.GetBytes("{}"));
						return;
					}
					if (path == "/")
					{
						path = "/index.html";
					}
					string relative = path.TrimStart('/').Replace('/', Path.DirectorySeparatorChar);
					string full = Path.GetFullPath(Path.Combine(root, relative));
					if (!full.StartsWith(root, StringComparison.OrdinalIgnoreCase))
					{
						DiagnosticLog.Write("[http] rejected path " + path + " -> " + relative);
						await WriteHttp(stream, 404, "text/plain; charset=utf-8", Encoding.UTF8.GetBytes("not found"));
						return;
					}
					if (!File.Exists(full) && relative.StartsWith("assets" + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
					{
						await RemoteAssetCache.TryFetch(relative, full);
					}
					if (!File.Exists(full))
					{
						DiagnosticLog.Write("[http] 404 " + path + " -> " + relative);
						await WriteHttp(stream, 404, "text/plain; charset=utf-8", Encoding.UTF8.GetBytes("not found"));
						return;
					}
					Stream stream2 = stream;
					string contentType = ContentType(full);
					await WriteHttp(stream2, 200, contentType, await File.ReadAllBytesAsync(full));
				}
				catch (Exception value)
				{
					DiagnosticLog.Write($"[http] {value}");
				}
			}
		}
		// Local top-up page. Every client recharge entry ends up here instead of the
		// original 4399 payment flow, so nothing ever leaves the machine.
		static async Task ServeRecharge(Stream stream, GameState state, string method, string path, byte[] header)
		{
			if (path == "/recharge" || path == "/recharge/")
			{
				await WriteHttp(stream, 200, RechargePage.ContentType, RechargePage.Html);
				return;
			}
			if (path == "/recharge/state")
			{
				await WriteJson(stream, RechargeService.Snapshot(state));
				return;
			}
			if (path == "/recharge/open")
			{
				await WriteJson(stream, RechargeService.Launch("http://127.0.0.1:8000/recharge"));
				return;
			}
			if (path == "/recharge/pay")
			{
				if (!string.Equals(method, "POST", StringComparison.OrdinalIgnoreCase))
				{
					await WriteHttp(stream, 405, "text/plain; charset=utf-8", Encoding.UTF8.GetBytes("method not allowed"));
					return;
				}
				byte[] body = await ReadRequestBody(stream, header);
				int amount = 0;
				try
				{
					if (body.Length != 0)
					{
						amount = JsonNode.Parse(body)?["amount"]?.GetValue<int>() ?? 0;
					}
				}
				catch (Exception ex)
				{
					DiagnosticLog.Write("[recharge] bad payload: " + ex.Message);
				}
				await WriteJson(stream, RechargeService.Pay(state, amount));
				return;
			}
			await WriteHttp(stream, 404, "text/plain; charset=utf-8", Encoding.UTF8.GetBytes("not found"));
		}
		static async Task<byte[]> ReadRequestBody(Stream stream, byte[] header)
		{
			int length = 0;
			foreach (string item in Encoding.ASCII.GetString(header).Split("\r\n"))
			{
				int num = item.IndexOf(':');
				if (num > 0 && item.Substring(0, num).Trim().Equals("Content-Length", StringComparison.OrdinalIgnoreCase))
				{
					int.TryParse(item.Substring(num + 1).Trim(), out length);
				}
			}
			if (length <= 0)
			{
				return Array.Empty<byte>();
			}
			if (length > 65536)
			{
				length = 65536;
			}
			return await ReadExactly(stream, length) ?? Array.Empty<byte>();
		}
		static Task WriteJson(Stream stream, JsonObject payload)
		{
			return WriteHttp(stream, 200, "application/json; charset=utf-8", Encoding.UTF8.GetBytes(payload.ToJsonString()));
		}
		static async Task ServePomelo(TcpClient client, GameState gameState)
		{
			using (client)
			{
				client.NoDelay = true;
				using NetworkStream network = client.GetStream();
				_ = 4;
				RechargeService.Attach(network);
				try
				{
					DiagnosticLog.Write($"[pomelo] accepted {client.Client.RemoteEndPoint}");
					Package? package = await ReadPackage(network);
					if (!package.HasValue || package.Value.Type != 1)
					{
						DiagnosticLog.Write("[pomelo] missing client handshake");
					}
					else
					{
						DiagnosticLog.Write("[pomelo] client handshake received body=" + Convert.ToHexString(package.Value.Body));
						JsonObject jsonObject = new JsonObject
						{
							["code"] = 200,
							["sys"] = new JsonObject { ["heartbeat"] = 60 }
						};
						byte[] bytes = Encoding.UTF8.GetBytes(jsonObject.ToJsonString());
						DiagnosticLog.Write("[pomelo] server handshake json=" + jsonObject.ToJsonString() + " bytes=" + Convert.ToHexString(bytes));
						await WritePackage(network, 1, bytes);
						DiagnosticLog.Write("[pomelo] server handshake sent");
						while (true)
						{
							package = await ReadPackage(network);
							if (!package.HasValue)
							{
								break;
							}
							if (package.Value.Type != 2)
							{
								if (package.Value.Type == 3)
								{
									await WritePackage(network, 3, Array.Empty<byte>());
								}
								else if (package.Value.Type == 4)
								{
									Message? message = DecodeMessage(package.Value.Body);
									if (message.HasValue)
									{
										Message value = message.Value;
										DiagnosticLog.Write($"[pomelo] {value.Route} id={value.Id} payload={value.Payload}");
										JsonObject jsonObject2 = gameState.Handle(value.Route, value.Payload);
										StoryPrototype.Push(network, jsonObject2);
										if (value.Id != 0)
										{
											byte[] array = EncodeResponse(value.Id, jsonObject2);
											DiagnosticLog.Write($"[pomelo] response route={value.Route} id={value.Id} code={jsonObject2["code"]} bytes={array.Length}");
											await WritePackage(network, 4, array);
										}
									}
								}
							}
						}
					}
					return;
				}
				catch (Exception value2)
				{
					DiagnosticLog.Write($"[pomelo] {value2}");
				}
				finally
				{
					RechargeService.Detach(network);
				}
			}
		}
		static async Task WriteHttp(Stream stream, int status, string contentType, byte[] body)
		{
			byte[] bytes = Encoding.ASCII.GetBytes($"HTTP/1.1 {status} {((status == 200) ? "OK" : "Not Found")}\r\nContent-Type: {contentType}\r\nContent-Length: {body.Length}\r\nCache-Control: no-store, no-cache, must-revalidate\r\nPragma: no-cache\r\nExpires: 0\r\nConnection: close\r\nAccess-Control-Allow-Origin: *\r\n\r\n");
			await stream.WriteAsync(bytes);
			await stream.WriteAsync(body);
		}
		static async Task WritePackage(Stream stream, byte type, byte[] body)
		{
			byte[] array = new byte[4 + body.Length];
			array[0] = type;
			array[1] = (byte)(body.Length >> 16);
			array[2] = (byte)(body.Length >> 8);
			array[3] = (byte)body.Length;
			if (body.Length != 0)
			{
				Buffer.BlockCopy(body, 0, array, 4, body.Length);
			}
			System.Threading.SemaphoreSlim writeGate = RechargeService.WriteGate(stream);
			await writeGate.WaitAsync();
			try
			{
				await stream.WriteAsync(array);
				await stream.FlushAsync();
			}
			finally
			{
				writeGate.Release();
			}
		}
		static void WriteVarint(Stream stream, int value)
		{
			while (value >= 128)
			{
				stream.WriteByte((byte)((value & 0x7F) | 0x80));
				value >>= 7;
			}
			stream.WriteByte((byte)value);
		}
	}
}
