using System.Net.Sockets;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

/// <summary>Flash 在连接游戏端口前会请求跨域策略，响应必须带有末尾的 NUL 字节。</summary>
internal sealed class FlashPolicyServer(int port) : LocalTcpService(port)
{
    private static readonly byte[] Policy = Encoding.ASCII.GetBytes(
        "<cross-domain-policy><allow-access-from domain=\"*\" to-ports=\"*\" /></cross-domain-policy>\0");

    protected override async Task ServeAsync(NetworkStream stream, CancellationToken token)
    {
        if (await stream.ReadAsync(new byte[256], token) > 0)
            await stream.WriteAsync(Policy, token);
    }
}
