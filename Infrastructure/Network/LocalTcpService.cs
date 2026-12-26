using System;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Threading;
using System.Threading.Tasks;
using Microsoft.Extensions.Hosting;

/// <summary>两个 Flash TCP 服务共用的生命周期。端口占用时让主机启动失败，避免启动器误判就绪。</summary>
internal abstract class LocalTcpService(int port) : BackgroundService
{
    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        using var listener = new TcpListener(IPAddress.Loopback, port);
        listener.Start();
        var sessions = new HashSet<Task>();
        try
        {
            while (!stoppingToken.IsCancellationRequested)
            {
                var client = await listener.AcceptTcpClientAsync(stoppingToken);
                sessions.RemoveWhere(session => session.IsCompleted);
                sessions.Add(RunSession(client, stoppingToken));
            }
        }
        catch (OperationCanceledException) when (stoppingToken.IsCancellationRequested) { }
        finally
        {
            listener.Stop();
            await Task.WhenAll(sessions);
        }
    }

    private async Task RunSession(TcpClient client, CancellationToken token)
    {
        using (client)
        {
            try
            {
                client.NoDelay = true;
                await ServeAsync(client.GetStream(), token);
            }
            catch (OperationCanceledException) when (token.IsCancellationRequested) { }
            catch (IOException ex) when (ex.InnerException is SocketException) { /* 客户端断开 */ }
            catch (Exception ex)
            {
                // 单个连接出错不能终止监听循环。
                DiagnosticLog.Write($"[{GetType().Name}] session failed: {ex}");
            }
        }
    }

    protected abstract Task ServeAsync(NetworkStream stream, CancellationToken token);
}
