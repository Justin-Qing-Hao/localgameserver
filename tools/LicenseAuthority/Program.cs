using System.Net;
using System.Security.Cryptography;
using System.Text;
using Microsoft.AspNetCore.RateLimiting;
using Licensing;

namespace ZmLicense;

internal static class Authority
{
    internal const int PublicPort = 18751, AdminPort = 18752;
    internal static void Initialize(string dir)
    {
        Directory.CreateDirectory(dir);
        if (Directory.EnumerateFileSystemEntries(dir).Any())
            throw new IOException("授权数据目录非空，禁止覆盖已有的密钥与记录。");
        if (!OperatingSystem.IsWindows())
            File.SetUnixFileMode(dir, UnixFileMode.UserRead|UnixFileMode.UserWrite|UnixFileMode.UserExecute);
        using var key = ECDsa.Create(ECCurve.NamedCurves.nistP256);
        File.WriteAllText(Path.Combine(dir,"signing.pem"),key.ExportPkcs8PrivateKeyPem());
        File.WriteAllText(Path.Combine(dir,"public.pem"),key.ExportSubjectPublicKeyInfoPem());
        File.WriteAllText(Path.Combine(dir,"admin.txt"),Convert.ToHexString(RandomNumberGenerator.GetBytes(32)));
        _ = new LicenseStore(dir,true);
    }

    internal static async Task Main(string[] args)
    {
        string dir = Environment.GetEnvironmentVariable("ZM5_AUTH_DATA") ??
            Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"ZM5-LicenseAuthority");
        Console.WriteLine("授权数据目录 " + Path.GetFullPath(dir));
        if (args is ["--init"]) { Initialize(dir); return; }
        await using var app = Create(dir);
        Console.WriteLine($"管理员入口 http://127.0.0.1:{AdminPort}/  管理口令见授权数据目录 admin.txt");
        await app.RunAsync();
    }

    internal static WebApplication Create(string dir, int verifyPort=PublicPort, int adminPort=AdminPort)
    {
        var store = new LicenseStore(dir,false);
        var key = ECDsa.Create();
        key.ImportFromPem(File.ReadAllText(Path.Combine(dir,"signing.pem")));
        var admin = File.ReadAllText(Path.Combine(dir,"admin.txt")).Trim();
        if (!LicenseQuery.Hex(admin,64)) throw new InvalidDataException("管理口令格式不正确");
        using var page = new StreamReader(typeof(Authority).Assembly.GetManifestResourceStream("Admin.html")!);
        string html = page.ReadToEnd();
        var builder = WebApplication.CreateBuilder();
        builder.Logging.SetMinimumLevel(LogLevel.Warning);
        builder.WebHost.ConfigureKestrel(k=>{
            k.Listen(IPAddress.Loopback,verifyPort);
            k.Listen(IPAddress.Loopback,adminPort);
            k.Limits.MaxRequestBodySize=2048;
        });
        builder.Services.AddRateLimiter(options=>{
            options.RejectionStatusCode=429;
            options.AddFixedWindowLimiter("checks",o=>{o.PermitLimit=200; o.Window=TimeSpan.FromSeconds(1);});
            options.AddFixedWindowLimiter("admin",o=>{o.PermitLimit=60; o.Window=TimeSpan.FromMinutes(1);});
        });
        var app=builder.Build();
        app.Lifetime.ApplicationStopped.Register(key.Dispose);
        app.Use(async (ctx,next)=>{
            ctx.Response.Headers.CacheControl="no-store";
            ctx.Response.Headers.XContentTypeOptions="nosniff";
            if (ctx.Connection.LocalPort==verifyPort)
            {
                if (ctx.Request.Path!="/v1/check") { ctx.Response.StatusCode=404; return; }
            }
            else
            {
                // 管理接口只接受管理监听端口的请求。公开校验端口不能发码或作废。
                if (ctx.Connection.LocalPort!=adminPort || ctx.Request.Host.Value!=$"127.0.0.1:{adminPort}"
                    || ctx.Request.Path=="/v1/check") { ctx.Response.StatusCode=404; return; }
                ctx.Response.Headers.ContentSecurityPolicy="default-src 'self'; frame-ancestors 'none'; base-uri 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'";
                if (ctx.Request.Path!="/" && !CryptographicOperations.FixedTimeEquals(
                    Encoding.UTF8.GetBytes(ctx.Request.Headers.Authorization.ToString()),
                    Encoding.ASCII.GetBytes("Bearer "+admin))) { ctx.Response.StatusCode=401; return; }
            }
            await next(ctx);
        });
        app.UseRateLimiter();
        app.MapPost("/v1/check",IResult (LicenseQuery query)=>{
            if(!query.Valid) return Results.BadRequest();
            string status=store.Verify(query) ? "active" : "denied";
            byte[] signature;
            lock(key) signature=key.SignData(query.Message(status),HashAlgorithmName.SHA256);
            return Results.Ok(new LicenseReply(status,Convert.ToBase64String(signature)));
        }).RequireRateLimiting("checks");
        app.MapGet("/",()=>Results.Content(html,"text/html; charset=utf-8"));
        var api=app.MapGroup("/admin").RequireRateLimiting("admin");
        api.MapGet("/licenses",()=>store.List());
        api.MapPost("/licenses",IResult (IssueRequest request)=>{
            string machine=(request.Machine??"").Replace("-","").Trim().ToUpperInvariant();
            string note=(request.Note??"").Trim();
            if(!LicenseQuery.Hex(machine,32)||note.Length>80) return Results.BadRequest();
            return store.Issue(machine,note);
        });
        api.MapPost("/licenses/{id:long}/revoke",IResult (long id)=>store.Revoke(id)? Results.Ok():Results.NotFound());
        api.MapDelete("/licenses/{id:long}",IResult (long id)=>store.Delete(id)? Results.NoContent():Results.NotFound());
        return app;
    }

    internal record IssueRequest(string? Machine,string? Note);
}
