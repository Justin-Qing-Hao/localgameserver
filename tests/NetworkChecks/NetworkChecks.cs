using System.Net;
using System.Net.Sockets;
using System.Text;
using System.Text.Json.Nodes;
using Microsoft.Extensions.Hosting;

/// <summary>用真实 HTTP/TCP 连接验证 Flash 协议。测试只向临时存档写入角色和点券。</summary>
internal static class NetworkChecks
{
    static void Check(bool condition, string name)
    {
        if (!condition) throw new Exception(name);
    }

    static async Task Main(string[] args)
    {
        Console.OutputEncoding = Encoding.UTF8;
        var root = Path.GetFullPath(args.Length == 0 ? "bin/x64/Release/air_app" : args[0]);
        // 存档与程序目录分离，确保剧情和技能也从本次客户端对应的配置目录读取。
        var data = Directory.CreateTempSubdirectory("zm5-network-");
        using var deadline = new CancellationTokenSource(TimeSpan.FromSeconds(60));
        var token = deadline.Token;
        try
        {
            // 可选的第二个参数只作为只读来源，所有写入都落在新建的测试目录。
            bool copySave = args.Length > 1;
            if (copySave) SaveFixture.Copy(args[1], Path.Combine(data.FullName, "savegame.json"));
            using var pomelo = new TcpListener(IPAddress.Loopback, 0);
            using var policy = new TcpListener(IPAddress.Loopback, 0);
            pomelo.Start();
            policy.Start();
            int pomeloPort = ((IPEndPoint)pomelo.LocalEndpoint).Port;
            int policyPort = ((IPEndPoint)policy.LocalEndpoint).Port;
            pomelo.Stop();
            policy.Stop();
            await using var app = Program.CreateServer(root, data.FullName, 0, pomeloPort, policyPort);
            await app.StartAsync(token);
            using var http = new HttpClient(new HttpClientHandler { UseProxy = false })
            {
                BaseAddress = new Uri(app.Urls.Single()), Timeout = TimeSpan.FromSeconds(15)
            };
            Check((await http.GetStringAsync("/")).Contains("game.swf"), "index");
            Check((await http.GetStringAsync("/index.html")).Contains("game.swf"), "launcher");
            var swf = await http.GetAsync("/game.swf?v=171");
            Check(swf.Content.Headers.ContentType.MediaType == "application/x-shockwave-flash"
                && swf.Headers.CacheControl.NoStore && swf.Headers.Contains("Access-Control-Allow-Origin")
                && (await swf.Content.ReadAsByteArrayAsync()).SequenceEqual(File.ReadAllBytes(Path.Combine(root, "game.swf"))), "SWF");
            Check((await http.GetAsync("/assets/zm5-missing-check.swf")).StatusCode == HttpStatusCode.NotFound, "404");
            Check((await http.GetAsync("/__zm5st/S17_error")).Content.Headers.ContentType.MediaType == "image/gif", "trace");
            Check(await http.GetStringAsync("/activity-display.json") == "{}", "activity");
            Check((await http.GetStringAsync("/recharge/")).Contains("充值"), "recharge");
            Check((await http.GetStringAsync("/save-editor")).Contains("战力预览"), "editor");
            using var editor = new HttpRequestMessage(HttpMethod.Post, "/save-editor");
            editor.Headers.Add("Origin", http.BaseAddress.GetLeftPart(UriPartial.Authority));
            editor.Content = new StringContent("{\"action\":\"slots\"}", Encoding.UTF8, "application/json");
            using var response = await http.SendAsync(editor, token);
            Check(response.IsSuccessStatusCode && !response.Headers.Contains("Access-Control-Allow-Origin"), "editor origin");
            Check((await http.PostAsync("/save-editor", new StringContent("{}",Encoding.UTF8,"application/json"),token))
                .StatusCode == HttpStatusCode.Forbidden, "editor rejects missing origin");
            Check((await http.GetAsync("/recharge/pay")).StatusCode == HttpStatusCode.MethodNotAllowed, "pay method");
            Console.WriteLine("PASS HTTP");

            using var policyClient = new TcpClient();
            await policyClient.ConnectAsync(IPAddress.Loopback, policyPort, token);
            var policyStream = policyClient.GetStream();
            await policyStream.WriteAsync("<policy-file-request/>\0"u8.ToArray(), token);
            using var reader = new StreamReader(policyStream);
            Check((await reader.ReadToEndAsync(token)).EndsWith("</cross-domain-policy>\0", StringComparison.Ordinal), "policy");

            using var client = new TcpClient();
            await client.ConnectAsync(IPAddress.Loopback, pomeloPort, token);
            var socket = client.GetStream();
            async Task<byte[]> Receive(int type)
            {
                byte[] header = new byte[4];
                await socket.ReadExactlyAsync(header, token);
                Check(header[0] == type, "frame type");
                byte[] bytes = new byte[(header[1]<<16) | (header[2]<<8) | header[3]];
                await socket.ReadExactlyAsync(bytes, token);
                return bytes;
            }
            // 手写客户端帧，覆盖拆包、粘包、多字节请求编号和大于 64 KiB 的入档回包。
            await socket.WriteAsync(new byte[]{1,0}, token);
            await socket.WriteAsync(new byte[]{0,2,123,125}, token);
            var greeting = JsonNode.Parse(await Receive(1));
            Check((int)greeting["code"] == 200 && (int)greeting["sys"]["heartbeat"] == 60, "handshake");
            await socket.WriteAsync(new byte[]{2,0,0,0,3,0,0,0}, token);
            Check((await Receive(3)).Length == 0, "heartbeat");
            async Task<JsonNode> Request(string route, string payload = "{}")
            {
                byte[] body = [0, 0xac, 2, (byte)route.Length, ..Encoding.UTF8.GetBytes(route+payload)];
                byte[] packet = [4, 0, 0, checked((byte)body.Length), ..body];
                await socket.WriteAsync(packet, token);
                var reply = await Receive(4);
                Check(reply[0]==4 && reply[1]==0xac && reply[2]==2, "response id");
                var obj = JsonNode.Parse(reply.AsSpan(3));
                Check((int)obj["code"]==200, route+" "+obj["code"]+" "+obj["msg"]+" "+obj["error"]);
                return obj;
            }
            Check((int)(await Request("gate.gateHandler.queryEntry"))["port"]==3010,"game port");
            var initial = await Request("connector.entryHandler.auth");
            if (!copySave) await Request("connector.roleHandler.createRecord", """{"index":0,"roleId1":2001}""");
            var entered = await Request("connector.entryHandler.entry", """{"index":0}""");
            Check(entered["info"]?["localMall"]?["3"] != null, "entry");
            if (copySave && initial["user"]?["__activeSlot"] is JsonValue slot && slot.GetValue<int>() > 0)
            {
                // 先切到第一档，再返回原来的存档，检查每次入档都重新生成模块数据。
                var previous = await Request("connector.entryHandler.entry", new JsonObject { ["index"]=slot.GetValue<int>() }.ToJsonString());
                Check(previous["info"]?["petDungeonSetting"] != null, "switch record");
                Console.WriteLine("PASS switch save and return");
            }
            Console.WriteLine("PASS policy, handshake, heartbeat, login, entry (" + (copySave ? "save copy" : "new record") + ")");

            async Task<JsonNode> Pay(string body)
            {
                using var result = await http.PostAsync("/recharge/pay", new StringContent(body, Encoding.UTF8, "application/json"));
                return JsonNode.Parse(await result.Content.ReadAsStringAsync());
            }
            var before = JsonNode.Parse(await http.GetStringAsync("/recharge/state"));
            foreach (var body in new[] { "bad-json", """{"amount":0}""", """{"amount":-1}""",
                """{"amount":100001}""", """{"amount":1.5}""" })
                Check(!(bool)(await Pay(body))["ok"], "invalid payment " + body);
            var rejected = JsonNode.Parse(await http.GetStringAsync("/recharge/state"));
            foreach (var key in new[] { "ticket", "totalRechargeMoney", "rechargeMoney", "vipExp", "vipLevel" })
                Check(JsonNode.DeepEquals(before[key], rejected[key]), "payment rejection changed " + key);
            var paid = await Pay("""{"amount":1}""");
            Check((int)paid["ticket"] == (int)before["ticket"]+100, "ticket");
            Check((long)paid["vipExp"] == Math.Min(int.MaxValue, (long)before["vipExp"] + 100), "VIP experience");
            // 客户端先更新 VIP 等级，再重绘余额。交换推送顺序也会造成界面显示旧等级。
            foreach (string route in new[]{"onVIPUpgrade","onRecharge"})
            {
                var push = await Receive(4);
                Check(push[0]==6 && Encoding.UTF8.GetString(push,2,push[1])==route, "push "+route);
                var payload = JsonNode.Parse(push.AsSpan(2 + push[1]));
                if (route == "onVIPUpgrade")
                    Check((int)payload["vip"]["level"] == (int)paid["vipLevel"] &&
                        (int)payload["vip"]["exp"] == (int)paid["vipExp"], "VIP push");
                else
                    Check((int)payload["remain"] == (int)paid["ticket"] &&
                        (int)payload["total"] == (int)paid["vipExp"], "recharge push");
            }
            var auth = await Request("connector.entryHandler.auth");
            Check((int)auth["user"]["ticket"]==(int)paid["ticket"], "shared wallet");
            if (!copySave)
            {
                await Request("connector.roleHandler.createRecord", """{"index":1,"roleId1":2002}""");
                foreach (int index in new[] { 1, 0 })
                {
                    var reply = await Request("connector.entryHandler.entry", new JsonObject { ["index"] = index }.ToJsonString());
                    Check((int)reply["info"]["pointTicket"] == (int)paid["ticket"] &&
                        (int)reply["info"]["vip"]["exp"] == (int)paid["vipExp"], "wallet at slot " + index);
                }
            }
            await app.StopAsync(token);
            Check(await socket.ReadAsync(new byte[1], token)==0, "connection shutdown");
            Console.WriteLine("PASS simulated payment, both pushes, shared wallet and shutdown");
        }
        finally
        {
            data.Delete(recursive:true);
        }
    }
}
