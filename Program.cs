using System;
using System.IO;
using System.Net;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using Licensing;

internal static class Program
{
    private static async Task<int> Main(string[] args)
    {
        // 保留旧启动器传入的资源目录。存档始终相对服务端程序定位，与工作目录无关。
        var root = args.Length == 0 ? Path.Combine(AppContext.BaseDirectory, "..", "air_app") : args[0];
        try
        {
            if (args is ["--machine"]) { Console.WriteLine(GameLicense.MachineId()); return 0; }
            var license = await GameLicense.ActivateAsync();
            if (license == null) return 3;
            await using var app = CreateServer(root, Path.Combine(AppContext.BaseDirectory, "data"), license: license);
            await app.StartAsync();
            await app.WaitForShutdownAsync();
            return 0;
        }
        catch (Exception error)
        {
            DiagnosticLog.Write($"[local] startup failed: {error}");
            throw;
        }
    }

    /// <summary>共用正式与测试的启动流程。资源目录决定配置来源，数据目录和监听端口由调用方独立指定。</summary>
    internal static WebApplication CreateServer(string clientRoot, string dataDirectory,
        int httpPort = 8000, int pomeloPort = 3010, int policyPort = 843, GameLicense license = null)
    {
        var root = Path.GetFullPath(clientRoot);
        var config = Path.GetFullPath(Path.Combine(root, "..", "config"));
        if (!Directory.Exists(root))
            throw new DirectoryNotFoundException($"找不到客户端目录 {root}");
        if (!ConfigFiles.Exists(Path.Combine(config, "Equipment.json")))
            throw new FileNotFoundException($"找不到游戏配置 {config}");

        Directory.CreateDirectory(dataDirectory);
        var state = new GameState(Path.Combine(dataDirectory, "savegame.json"), config);
        var builder = WebApplication.CreateSlimBuilder(new WebApplicationOptions
        {
            ContentRootPath = AppContext.BaseDirectory
        });
        builder.Logging.SetMinimumLevel(LogLevel.Warning);
        builder.WebHost.ConfigureKestrel(options =>
        {
            options.Listen(IPAddress.Loopback, httpPort);
            options.Limits.MaxRequestBodySize = 65536;
        });

        // 充值与游戏请求必须共用同一份钱包、存档和状态锁。
        builder.Services.AddSingleton(state);
        if (license != null)
            builder.Services.AddHostedService(provider => new LicenseMonitor(license, provider.GetRequiredService<IHostApplicationLifetime>(), root));
        builder.Services.AddHostedService(provider =>
            new PomeloServer(pomeloPort, provider.GetRequiredService<GameState>()));
        builder.Services.AddHostedService(_ => new FlashPolicyServer(policyPort));

        var app = builder.Build();
        GameHttp.MapEndpoints(app, root);
        app.Lifetime.ApplicationStarted.Register(() =>
        {
            var message = $"[local] root={root} http={string.Join(",", app.Urls)}, pomelo=127.0.0.1:{pomeloPort}, policy=127.0.0.1:{policyPort}";
            Console.WriteLine(message);
            DiagnosticLog.Write(message);
        });
        return app;
    }
}
