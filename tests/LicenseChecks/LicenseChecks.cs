extern alias issuer;
using Authority = issuer::ZmLicense.Authority;
using System.Net;
using System.Net.Http.Json;
using System.Net.Sockets;
using System.Text.Json.Nodes;
using Licensing;
using Microsoft.Extensions.Hosting;

internal static class LicenseChecks
{
    private sealed class Clock : TimeProvider
    {
        public long Time;
        public override long GetTimestamp()=>Time;
        public override long TimestampFrequency=>1;
    }

    private static void Check(bool value,string label)
    {
        if(!value) throw new Exception(label);
    }

    public static async Task Main()
    {
        var dir=Directory.CreateTempSubdirectory("zm5-auth-");
        try { await Exercise(dir.FullName); }
        finally { dir.Delete(true); }
    }

    private static async Task Exercise(string dir)
    {
        var oldConfig=Path.Combine(dir,"license-server.txt");
        const string cloud="https://114.55.28.31/v1/check", local="http://127.0.0.1:18751/v1/check";
        var target=GameLicense.BuiltInEndpoint;
        Check(target.AbsoluteUri==cloud || target.AbsoluteUri==local,"built-in endpoint");
        foreach (var old in new[]{cloud,local})
        {
            File.WriteAllText(oldConfig,old+"\r\n");
            GameLicense.RetireLegacyConfig(dir);
            Check(!File.Exists(oldConfig) && GameLicense.BuiltInEndpoint==target,"legacy config retired");
        }
        File.WriteAllText(oldConfig,"https://example.org/v1/check");
        GameLicense.RetireLegacyConfig(dir);
        Check(File.Exists(oldConfig) && GameLicense.BuiltInEndpoint==target,"custom file ignored and kept");
        File.Delete(oldConfig);
        GameLicense.RetireLegacyConfig(dir);
        Console.WriteLine("PASS built-in endpoint and legacy file migration.");
        Authority.Initialize(dir);
        using var a=new TcpListener(IPAddress.Loopback,0);
        using var b=new TcpListener(IPAddress.Loopback,0);
        a.Start();b.Start();
        int checkPort=((IPEndPoint)a.LocalEndpoint).Port, adminPort=((IPEndPoint)b.LocalEndpoint).Port;
        a.Stop();b.Stop();
        await using var service=Authority.Create(dir,checkPort,adminPort);
        await service.StartAsync();
        using var admin=new HttpClient { BaseAddress=new Uri($"http://127.0.0.1:{adminPort}/") };
        using var player=new HttpClient { BaseAddress=new Uri($"http://127.0.0.1:{checkPort}/") };
        var endpoint=GameLicense.Endpoint(player.BaseAddress+"v1/check");
        string pub=File.ReadAllText(Path.Combine(dir,"public.pem"));
        var clock=new Clock();
        const string path="admin/licenses", machine="00112233445566778899AABBCCDDEEFF";
        string html=await admin.GetStringAsync("/");
        Check(html.Contains("游戏授权管理") && html.Contains("生成激活码") && html.Contains("授权记录"),"admin page");
        Check(html.Contains("永久删除授权") && html.Contains("'DELETE'"),"delete controls");
        Check((await player.DeleteAsync(path+"/1")).StatusCode==HttpStatusCode.NotFound,"no public delete");
        Check((await admin.DeleteAsync(path+"/1")).StatusCode==HttpStatusCode.Unauthorized,"delete needs admin");
        Check((await player.GetAsync("/")).StatusCode==HttpStatusCode.NotFound,"public page isolated");
        Check((await player.GetAsync(path)).StatusCode==HttpStatusCode.NotFound,"admin isolated");
        Check((await admin.GetAsync(path)).StatusCode==HttpStatusCode.Unauthorized,"admin login");
        Check((await admin.PostAsJsonAsync(path,new{machine})).StatusCode==HttpStatusCode.Unauthorized,"issue needs admin");
        admin.DefaultRequestHeaders.Authorization=new("Bearer",File.ReadAllText(Path.Combine(dir,"admin.txt")));
        async Task<string> Issue()
        {
            var r=await admin.PostAsJsonAsync(path,new{machine,note="测试"});
            r.EnsureSuccessStatusCode();
            return LicenseQuery.Digest((await r.Content.ReadFromJsonAsync<JsonObject>())["code"].ToString().Replace("-",""));
        }
        async Task<JsonNode> Latest()=>(await admin.GetFromJsonAsync<JsonArray>(path))[0];
        string proof=await Issue();
        Check((await admin.PostAsJsonAsync(path,new{machine})).StatusCode==HttpStatusCode.Conflict,"one active code");
        GameLicense Session(string device,string digest)=>new(endpoint,pub,device,digest,clock);
        var game=Session(machine,proof);
        Check(await Session(new string('F',32),proof).CheckAsync(default)==Verdict.Denied,"wrong machine");
        Check((await Latest())["firstUse"].ToString()=="","not activated");
        Check(await game.CheckAsync(default)==Verdict.Active,"activation");
        var row=await Latest();
        Check(row["firstUse"].ToString()!="" && row["lastSeen"].ToString()!="" && row["proof"]==null,"audit");
        var query=new LicenseQuery(machine,proof,new string('1',32));
        var check=await player.PostAsJsonAsync(endpoint,query);
        var response=await check.Content.ReadFromJsonAsync<LicenseReply>();
        Check(GameLicense.Verify(pub,query with {Nonce=new string('2',32)},response)==Verdict.Unavailable,"fresh response required");
        Check(GameLicense.Verify(pub,query,response with {Status="denied"})==Verdict.Unavailable,"signed status");
        await service.StopAsync();
        Check(await game.CheckAsync(default)==Verdict.Unavailable && !game.Expired(Verdict.Unavailable),"outage");
        clock.Time+=180;
        Check(game.Expired(Verdict.Unavailable),"timeout");
        await using var restart=Authority.Create(dir,checkPort,adminPort);
        await restart.StartAsync();
        Check(await game.CheckAsync(default)==Verdict.Active,"persistence");
        await using var host=Program.CreateServer("bin/x64/Release/air_app",Path.Combine(dir,"game"),0,0,0,game);
        await host.StartAsync();
        var shutdown=host.WaitForShutdownAsync();
        (await admin.PostAsync(path+"/"+row["id"]+"/revoke",null)).EnsureSuccessStatusCode();
        Check((await Latest())["revoked"].ToString()!="","revocation history");
        string next=await Issue();
        Check(next!=proof && await game.CheckAsync(default)==Verdict.Denied,"old code revoked");
        Check(await Session(machine,next).CheckAsync(default)==Verdict.Active,"new code works");
        string activePath=path+"/"+(await Latest())["id"];
        string oldPath=path+"/"+row["id"];
        Check((await admin.DeleteAsync(oldPath)).StatusCode==HttpStatusCode.NoContent,"delete revoked");
        Check((await admin.DeleteAsync(oldPath)).StatusCode==HttpStatusCode.NotFound,"repeat delete");
        Check(await Session(machine,next).CheckAsync(default)==Verdict.Active,"new code unaffected");
        Check((await admin.DeleteAsync(activePath)).StatusCode==HttpStatusCode.NoContent,"delete active");
        Check(await Session(machine,next).CheckAsync(default)==Verdict.Denied,"deleted code denied");
        Check((await admin.GetFromJsonAsync<JsonArray>(path)).Count==0,"deleted history absent");
        await restart.StopAsync();
        await using var reopened=Authority.Create(dir,checkPort,adminPort);
        await reopened.StartAsync();
        string pending=await Issue();
        string pendingPath=path+"/"+(await Latest())["id"];
        Check(pendingPath!=activePath && pendingPath!=oldPath,"no id reuse after restart");
        Check((await admin.DeleteAsync(activePath)).StatusCode==HttpStatusCode.NotFound,"stale delete ignored");
        Check((await admin.DeleteAsync(pendingPath)).StatusCode==HttpStatusCode.NoContent,"delete pending");
        Check(await Session(machine,pending).CheckAsync(default)==Verdict.Denied,"deleted pending denied");
        Console.WriteLine("PASS admin-only delete, reissue, restart and stale request.");
        Console.WriteLine("PASS issue, bind, history, restart, signed checks, outage, revoke and reissue. Waiting for live check.");
        await shutdown.WaitAsync(TimeSpan.FromSeconds(80));
        await reopened.StopAsync();
        Console.WriteLine("PASS revoked session stopped by the game host.");
    }
}
