using System;
using System.IO;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Http;

/// <summary>保留 AIR 使用的资源地址、调试回执和本地充值协议，由 Kestrel 负责 HTTP 解析和传输。</summary>
internal static class GameHttp
{
    private static readonly byte[] Pixel = Convert.FromBase64String(
        "R0lGODlhAQABAIAAAAAAAP///ywAAAAAAQABAAACAUwAOw==");

    internal static void MapEndpoints(WebApplication app, string root)
    {
        app.Use(async (context, next) =>
        {
            var headers = context.Response.Headers;
            headers.CacheControl = "no-store, no-cache, must-revalidate";
            headers.Pragma = "no-cache";
            headers.Expires = "0";
            if (!context.Request.Path.StartsWithSegments("/save-editor")) headers.AccessControlAllowOrigin = "*";
            try
            {
                await next(context);
            }
            catch (OperationCanceledException) when (context.RequestAborted.IsCancellationRequested) { }
            catch (Exception ex) when (ex is not BadHttpRequestException)
            {
                DiagnosticLog.Write($"[http] failed {context.Request.Path}: {ex}");
                throw;
            }
        });

        SaveEditor.Map(app);
        app.MapGet("/recharge", () => Results.Bytes(RechargePage.Html, RechargePage.ContentType));
        app.MapGet("/recharge/state", (GameState game) => Results.Json(RechargeService.Snapshot(game)));
        app.MapGet("/recharge/open", (HttpContext context) => Results.Json(
            RechargeService.Launch($"http://127.0.0.1:{context.Connection.LocalPort}/recharge")));
        app.MapPost("/recharge/pay", PayAsync);
        app.MapGet("/recharge/pay", () => Results.Text("method not allowed", statusCode: StatusCodes.Status405MethodNotAllowed));
        app.MapGet("/activity-display.json", () => Results.Text("{}", "application/json; charset=utf-8"));
        app.MapMethods("/{**path}", new[] { "GET", "HEAD" }, (HttpContext context) => Resource(context.Request.Path.Value, root));
    }

    private static async Task<IResult> PayAsync(HttpContext context, GameState game)
    {
        int amount = 0;
        try
        {
            var payload = await JsonNode.ParseAsync(context.Request.Body, cancellationToken: context.RequestAborted);
            if (payload is JsonObject obj && obj["amount"] is JsonValue value)
                value.TryGetValue(out amount);
        }
        catch (JsonException ex)
        {
            DiagnosticLog.Write("[recharge] bad payload: " + ex.Message);
        }
        return Results.Json(RechargeService.Pay(game, amount));
    }

    private static IResult Resource(string path, string root)
    {
        if (IsClientTrace(path))
            return Results.Bytes(Pixel, "image/gif");

        // Kestrel 已解码请求路径。只从 air_app 目录提供文件，缺失的资源继续按单机模式返回 404。
        string relative = path == "/" ? "index.html" : path.TrimStart('/').Replace('/', Path.DirectorySeparatorChar);
        if (relative.IndexOfAny(Path.GetInvalidPathChars()) >= 0 || relative.Contains(':'))
            return Missing();
        string file = Path.GetFullPath(relative, root);
        string local = Path.GetRelativePath(root, file);
        if (Path.IsPathRooted(local) || local == ".." || local.StartsWith(".." + Path.DirectorySeparatorChar)
            || !File.Exists(file))
            return Missing();

        // 使用文件流发送大体积 SWF，避免每次请求都将完整文件读入内存。
        return Results.File(file, ContentType(file));
    }

    private static IResult Missing() => Results.Text("not found", statusCode: StatusCodes.Status404NotFound);

    private static bool IsClientTrace(string path)
    {
        if (!path.StartsWith("/__zm5", StringComparison.Ordinal)) return false;
        int end = path.IndexOf('/', 1);
        if (end < 0 || path[1..end] is not ("__zm5st" or "__zm5rb" or "__zm5aw" or "__zm5fz"
            or "__zm5pf" or "__zm5sc" or "__zm5sp" or "__zm5stuck_js")) return false;

        // 逐帧错误不刷屏。所有已知埋点必须回复图片，否则 Flash 会因加载失败重复上报。
        string tag = path[(end + 1)..];
        bool frame = path[1..end] == "__zm5st" && tag.Length > 7 && tag[0] == 'S'
            && tag.EndsWith("_error", StringComparison.Ordinal) && int.TryParse(tag.AsSpan(1, tag.Length - 7), out _);
        if (!frame) DiagnosticLog.Write("[client] " + path[..Math.Min(1024, path.Length)].Replace('\r', ' ').Replace('\n', ' '));
        return true;
    }

    private static string ContentType(string file) => Path.GetExtension(file).ToLowerInvariant() switch
    {
        ".html" or ".htm" => "text/html; charset=utf-8",
        ".swf" => "application/x-shockwave-flash",
        ".json" => "application/json",
        ".xml" => "application/xml",
        ".png" => "image/png",
        ".jpg" or ".jpeg" => "image/jpeg",
        ".gif" => "image/gif",
        ".mp3" => "audio/mpeg",
        ".css" => "text/css",
        ".js" => "text/javascript",
        _ => "application/octet-stream"
    };
}
