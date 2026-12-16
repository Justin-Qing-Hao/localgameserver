using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Net.Http;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Threading;
using System.Threading.Tasks;

internal static class RemoteAssetCache
{
	[StructLayout(LayoutKind.Auto)]
	[CompilerGenerated]
	private struct _003CTryFetch_003Ed__4 : IAsyncStateMachine
	{
		internal int _003C_003E1__state;

		internal AsyncTaskMethodBuilder<bool> _003C_003Et__builder;

		internal string destination;

		internal string relative;

		private SemaphoreSlim _003CfileLock_003E5__2;

		private TaskAwaiter _003C_003Eu__1;

		private HttpResponseMessage _003Cresponse_003E5__3;

		private byte[] _003Cbytes_003E5__4;

		private string _003Cpart_003E5__5;

		private TaskAwaiter<HttpResponseMessage> _003C_003Eu__2;

		private TaskAwaiter<byte[]> _003C_003Eu__3;

		private void MoveNext()
		{
			int num = _003C_003E1__state;
			bool result;
			try
			{
				TaskAwaiter awaiter;
				if (num != 0)
				{
					if ((uint)(num - 1) <= 2u)
					{
						goto IL_00d5;
					}
					object locksGate = LocksGate;
					bool lockTaken = false;
					try
					{
						Monitor.Enter(locksGate, ref lockTaken);
						if (!Locks.TryGetValue(destination, out _003CfileLock_003E5__2))
						{
							_003CfileLock_003E5__2 = new SemaphoreSlim(1, 1);
							Locks[destination] = _003CfileLock_003E5__2;
						}
					}
					finally
					{
						if (num < 0 && lockTaken)
						{
							Monitor.Exit(locksGate);
						}
					}
					awaiter = _003CfileLock_003E5__2.WaitAsync().GetAwaiter();
					if (!awaiter.IsCompleted)
					{
						num = (_003C_003E1__state = 0);
						_003C_003Eu__1 = awaiter;
						_003C_003Et__builder.AwaitUnsafeOnCompleted(ref awaiter, ref this);
						return;
					}
				}
				else
				{
					awaiter = _003C_003Eu__1;
					_003C_003Eu__1 = default;
					num = (_003C_003E1__state = -1);
				}
				awaiter.GetResult();
				goto IL_00d5;
				IL_00d5:
				try
				{
					TaskAwaiter<HttpResponseMessage> awaiter2;
					if (num == 1)
					{
						awaiter2 = _003C_003Eu__2;
						_003C_003Eu__2 = default;
						num = (_003C_003E1__state = -1);
						goto IL_0186;
					}
					if ((uint)(num - 2) <= 1u)
					{
						goto IL_0198;
					}
					if (!File.Exists(destination))
					{
						string text = "https://sda.4399.com/4399swf/upload_swf/ftp22/csya/20170622/1/" + relative.Replace(Path.DirectorySeparatorChar, '/');
						DiagnosticLog.Write("[asset] fetching " + text);
						awaiter2 = Client.GetAsync(text, HttpCompletionOption.ResponseHeadersRead).GetAwaiter();
						if (!awaiter2.IsCompleted)
						{
							num = (_003C_003E1__state = 1);
							_003C_003Eu__2 = awaiter2;
							_003C_003Et__builder.AwaitUnsafeOnCompleted(ref awaiter2, ref this);
							return;
						}
						goto IL_0186;
					}
					result = true;
					goto end_IL_00d5;
					IL_0198:
					try
					{
						TaskAwaiter<byte[]> awaiter3;
						if (num == 2)
						{
							awaiter3 = _003C_003Eu__3;
							_003C_003Eu__3 = default;
							num = (_003C_003E1__state = -1);
							goto IL_0268;
						}
						if (num == 3)
						{
							awaiter = _003C_003Eu__1;
							_003C_003Eu__1 = default;
							num = (_003C_003E1__state = -1);
							goto IL_03b6;
						}
						if (_003Cresponse_003E5__3.IsSuccessStatusCode)
						{
							awaiter3 = _003Cresponse_003E5__3.Content.ReadAsByteArrayAsync().GetAwaiter();
							if (!awaiter3.IsCompleted)
							{
								num = (_003C_003E1__state = 2);
								_003C_003Eu__3 = awaiter3;
								_003C_003Et__builder.AwaitUnsafeOnCompleted(ref awaiter3, ref this);
								return;
							}
							goto IL_0268;
						}
						DiagnosticLog.Write($"[asset] upstream {(int)_003Cresponse_003E5__3.StatusCode} {relative}");
						result = false;
						goto end_IL_0198;
						IL_03b6:
						awaiter.GetResult();
						File.Move(_003Cpart_003E5__5, destination, overwrite: true);
						DiagnosticLog.Write($"[asset] cached {relative} bytes={_003Cbytes_003E5__4.Length}");
						result = true;
						goto end_IL_0198;
						IL_0268:
						byte[] result2 = awaiter3.GetResult();
						_003Cbytes_003E5__4 = result2;
						string text2 = _003Cresponse_003E5__3.Content.Headers.ContentType?.MediaType ?? string.Empty;
						if (_003Cbytes_003E5__4.Length != 0 && !text2.Contains("text/html", StringComparison.OrdinalIgnoreCase))
						{
							Directory.CreateDirectory(Path.GetDirectoryName(destination));
							_003Cpart_003E5__5 = destination + ".part";
							awaiter = File.WriteAllBytesAsync(_003Cpart_003E5__5, _003Cbytes_003E5__4).GetAwaiter();
							if (!awaiter.IsCompleted)
							{
								num = (_003C_003E1__state = 3);
								_003C_003Eu__1 = awaiter;
								_003C_003Et__builder.AwaitUnsafeOnCompleted(ref awaiter, ref this);
								return;
							}
							goto IL_03b6;
						}
						DiagnosticLog.Write($"[asset] rejected invalid response {relative} bytes={_003Cbytes_003E5__4.Length} type={text2}");
						result = false;
						end_IL_0198:;
					}
					finally
					{
						if (num < 0 && _003Cresponse_003E5__3 != null)
						{
							((IDisposable)_003Cresponse_003E5__3).Dispose();
						}
					}
					goto end_IL_00d5;
					IL_0186:
					HttpResponseMessage result3 = awaiter2.GetResult();
					_003Cresponse_003E5__3 = result3;
					goto IL_0198;
					end_IL_00d5:;
				}
				catch (Exception ex)
				{
					DiagnosticLog.Write("[asset] failed " + relative + ": " + ex.Message);
					result = false;
				}
				finally
				{
					if (num < 0)
					{
						_003CfileLock_003E5__2.Release();
					}
				}
			}
			catch (Exception exception)
			{
				_003C_003E1__state = -2;
				_003CfileLock_003E5__2 = null;
				_003C_003Et__builder.SetException(exception);
				return;
			}
			_003C_003E1__state = -2;
			_003CfileLock_003E5__2 = null;
			_003C_003Et__builder.SetResult(result);
		}

		void IAsyncStateMachine.MoveNext()
		{
			//ILSpy generated this explicit interface implementation from .override directive in MoveNext
			this.MoveNext();
		}

		[DebuggerHidden]
		private void SetStateMachine(IAsyncStateMachine stateMachine)
		{
			_003C_003Et__builder.SetStateMachine(stateMachine);
		}

		void IAsyncStateMachine.SetStateMachine(IAsyncStateMachine stateMachine)
		{
			//ILSpy generated this explicit interface implementation from .override directive in SetStateMachine
			this.SetStateMachine(stateMachine);
		}
	}

	private const string BaseUrl = "https://sda.4399.com/4399swf/upload_swf/ftp22/csya/20170622/1/";

	private static readonly HttpClient Client = CreateClient();

	private static readonly Dictionary<string, SemaphoreSlim> Locks = new Dictionary<string, SemaphoreSlim>(StringComparer.OrdinalIgnoreCase);

	private static readonly object LocksGate = new object();

	[AsyncStateMachine(typeof(_003CTryFetch_003Ed__4))]
	internal static Task<bool> TryFetch(string relative, string destination)
	{
		return ExtraRecords.OfflineAsset();
	}

	private static HttpClient CreateClient()
	{
		HttpClient httpClient = new HttpClient();
		httpClient.Timeout = TimeSpan.FromMinutes(2.0);
		httpClient.DefaultRequestHeaders.UserAgent.ParseAdd("Mozilla/5.0");
		httpClient.DefaultRequestHeaders.Referrer = new Uri("https://sda.4399.com/4399swf/upload_swf/ftp22/csya/20170622/1/v4630.swf");
		return httpClient;
	}
}
