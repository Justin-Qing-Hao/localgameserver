using System;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Json;
using System.Net.NetworkInformation;
using System.Security.Cryptography;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;
using Microsoft.Extensions.Hosting;

namespace Licensing;

internal enum Verdict { Active, Denied, Unavailable }

internal sealed class GameLicense
{
    private static readonly HttpClient Client = new(new HttpClientHandler { AllowAutoRedirect=false })
        { Timeout=TimeSpan.FromSeconds(8), MaxResponseContentBufferSize=4096 };
    private readonly Uri endpoint;
    private readonly string publicKey;
    private readonly string machine;
    private readonly string proof;
    private readonly TimeProvider clock;
    private long lastSuccess;

    internal static string MachineId()
    {
        // 不按当前联网状态挑选网卡，避免断网、切换无线/有线时机器码变化。
        var nic = NetworkInterface.GetAllNetworkInterfaces()
            .Where(x=>x.NetworkInterfaceType is NetworkInterfaceType.Ethernet or NetworkInterfaceType.Wireless80211)
            .Select(x=>new { x.Id, x.Description, x.NetworkInterfaceType, Mac=x.GetPhysicalAddress().GetAddressBytes() })
            .Where(x=>x.Mac.Length==6 && (x.Mac[0]&1)==0 && x.Mac.Any(b=>b!=0))
            .OrderBy(x=>new[]{"Virtual","VMware","Hyper-V","VPN","TAP-","Wi-Fi Direct","Loopback","Bluetooth"}
                .Any(s=>x.Description.Contains(s,StringComparison.OrdinalIgnoreCase)))
            .ThenByDescending(x=>x.NetworkInterfaceType==NetworkInterfaceType.Wireless80211)
            .ThenBy(x=>x.Id,StringComparer.OrdinalIgnoreCase).FirstOrDefault()
            ?? throw new InvalidOperationException("未找到具有有效 MAC 的网卡");
        return LicenseQuery.Digest("ZM5/device/v1/"+Convert.ToHexString(nic.Mac))[..32];
    }

    internal static Uri Endpoint(string value)
    {
        var url=new Uri(value.Trim(),UriKind.Absolute);
        if ((url.Scheme!=Uri.UriSchemeHttps && !(url.Scheme==Uri.UriSchemeHttp && url.Host=="127.0.0.1"))
            || url.UserInfo!="" || url.Query!="" || url.Fragment!="" || url.AbsolutePath!="/v1/check")
            throw new InvalidDataException("授权服务需要 HTTPS 地址，本机测试允许 127.0.0.1");
        return url;
    }

    // 公网地址属于连接信息，授权可信性由 HTTPS 和内置公钥验签保证。
    private static readonly Uri CloudEndpoint = new UriBuilder(Uri.UriSchemeHttps,
        new IPAddress(new byte[] { 114, 55, 28, 31 }).ToString(), 443, "/v1/check").Uri;
    private const string LocalEndpoint = "http://127.0.0.1:18751/v1/check";
#if ZM5_LOCAL_LICENSE
    internal static Uri BuiltInEndpoint => Endpoint(LocalEndpoint);
#else
    internal static Uri BuiltInEndpoint => CloudEndpoint;
#endif

    // 旧版一键更新只会覆盖文件。仅清理随 V1.0.51/52 发放的两种旧配置，
    // 自定义文件、链接、只读目录一律保留，清理结果不参与地址选择。
    internal static void RetireLegacyConfig(string directory)
    {
        try
        {
            var file=new FileInfo(Path.Combine(directory,"license-server.txt"));
            if(!file.Exists || file.Length>256 ||
                (file.Attributes & (FileAttributes.ReparsePoint | FileAttributes.ReadOnly))!=0) return;
            var text=File.ReadAllText(file.FullName).Trim();
            if(text==CloudEndpoint.AbsoluteUri || text==LocalEndpoint) file.Delete();
        }
        catch(Exception e) when(e is IOException or UnauthorizedAccessException) { }
    }

    internal GameLicense(Uri endpoint,string publicKey,string machine,string proof,TimeProvider clock)
    {
        this.endpoint=endpoint;
        this.publicKey=publicKey;
        this.machine=machine;
        this.proof=proof;
        this.clock=clock;
    }

    internal static Verdict Verify(string publicKey, LicenseQuery query, LicenseReply reply)
    {
        if (reply == null || reply.Status is not ("active" or "denied") || string.IsNullOrEmpty(reply.Signature))
            return Verdict.Unavailable;
        using var key=ECDsa.Create();
        key.ImportFromPem(publicKey);
        if (!key.VerifyData(query.Message(reply.Status),Convert.FromBase64String(reply.Signature),HashAlgorithmName.SHA256))
            return Verdict.Unavailable;
        return reply.Status=="active" ? Verdict.Active : Verdict.Denied;
    }

    internal async Task<Verdict> CheckAsync(CancellationToken cancellation)
    {
        var query=new LicenseQuery(machine,proof,Convert.ToHexString(RandomNumberGenerator.GetBytes(16)));
        try
        {
            using var response=await Client.PostAsJsonAsync(endpoint,query,cancellation);
            if (!response.IsSuccessStatusCode) return Verdict.Unavailable;
            var reply=await response.Content.ReadFromJsonAsync<LicenseReply>(cancellation);
            var result=Verify(publicKey,query,reply);
            if(result==Verdict.Active) Interlocked.Exchange(ref lastSuccess,clock.GetTimestamp());
            return result;
        }
        catch (OperationCanceledException) when (!cancellation.IsCancellationRequested) { }
        catch (Exception ex) when (ex is HttpRequestException or IOException or JsonException or CryptographicException or FormatException) { }
        return Verdict.Unavailable;
    }

    internal bool Expired(Verdict result) => result==Verdict.Denied ||
        result==Verdict.Unavailable && clock.GetElapsedTime(Interlocked.Read(ref lastSuccess))>=TimeSpan.FromMinutes(3);

    // 窗口只负责输入及 Windows 当前用户加密缓存，能否启动由游戏服务端独立校验。
    internal static async Task<GameLicense> ActivateAsync()
    {
        string dir=AppContext.BaseDirectory;
        var endpoint=BuiltInEndpoint;
        RetireLegacyConfig(dir);
        using var reader=new StreamReader(typeof(GameLicense).Assembly.GetManifestResourceStream("AuthorityPublic.pem"));
        string publicKey=reader.ReadToEnd();
        string machine=MachineId();
        using var prompt=Process.Start(new ProcessStartInfo(Path.Combine(dir,"LicensePrompt.exe"),machine) {
            WorkingDirectory=dir,UseShellExecute=false,CreateNoWindow=true,
            RedirectStandardInput=true,RedirectStandardOutput=true
        });
        while(await prompt.StandardOutput.ReadLineAsync() is string proof)
        {
            if(!LicenseQuery.Hex(proof,64)) return null;
            var license=new GameLicense(endpoint,publicKey,machine,proof,TimeProvider.System);
            var result=await license.CheckAsync(CancellationToken.None);
            await prompt.StandardInput.WriteLineAsync(result.ToString());
            if(result==Verdict.Active)
            {
                await prompt.WaitForExitAsync();
                return prompt.ExitCode==0 ? license : null;
            }
        }
        return null;
    }
}

// 明确作废立即结束服务。短时故障只给已激活的本次会话留恢复时间，重启必须在线通过。
internal sealed class LicenseMonitor(GameLicense license,IHostApplicationLifetime lifetime,string root) : BackgroundService
{
    protected override async Task ExecuteAsync(CancellationToken token)
    {
        using var timer=new PeriodicTimer(TimeSpan.FromMinutes(1));
        while(await timer.WaitForNextTickAsync(token))
        {
            var status=await license.CheckAsync(token);
            if(status==Verdict.Active) continue;
            DiagnosticLog.Write("[license] "+(status==Verdict.Denied?"授权已失效":"暂时无法连接授权服务"));
            if(!license.Expired(status)) continue;
            lifetime.StopApplication();
            // 只提示当前目录的玩家。后台空闲时不弹窗，也不结束客户端进程。
            if(OperatingSystem.IsWindows())
            {
                foreach(var process in Process.GetProcessesByName("zmxy_online"))
                using(process)
                {
                    try
                    {
                        if(!string.Equals(process.MainModule?.FileName,Path.Combine(root,"zmxy_online.exe"),
                            StringComparison.OrdinalIgnoreCase)) continue;
                        Process.Start(new ProcessStartInfo(Path.Combine(AppContext.BaseDirectory,"LicensePrompt.exe"),
                            status==Verdict.Denied ? "--revoked" : "--offline") { UseShellExecute=false,CreateNoWindow=true })?.Dispose();
                        break;
                    }
                    catch(Exception ex) when(ex is InvalidOperationException or System.ComponentModel.Win32Exception)
                    { DiagnosticLog.Write("[license] 无法显示授权提示"); }
                }
            }
            return;
        }
    }
}
