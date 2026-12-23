using System;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Http;
using static GameState;

internal static class SaveEditor
{
    internal static void Map(WebApplication app)
    {
        app.MapGet("/save-editor", (HttpContext context) =>
        {
            context.Response.Headers.ContentSecurityPolicy =
                "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; connect-src 'self'; frame-ancestors 'none'; base-uri 'none'";
            return Results.Stream(typeof(SaveEditor).Assembly.GetManifestResourceStream("SaveEditor.html"),
                "text/html; charset=utf-8");
        });
        app.MapPost("/save-editor", Request);
    }

    private static async Task<IResult> Request(HttpContext context,GameState game)
    {
        var req=context.Request;
        if(req.Host.Host is not ("127.0.0.1" or "localhost") || req.Host.Port!=context.Connection.LocalPort ||
            req.Headers.Origin.ToString()!="http://"+req.Host || !req.HasJsonContentType())
            return Results.StatusCode(403);
        try
        {
            if(await JsonNode.ParseAsync(req.Body,cancellationToken:context.RequestAborted) is not JsonObject input)
                throw new ArgumentException("无效请求");
            return Results.Json(Run(game,input));
        }
        catch(ArgumentException e) { return Results.BadRequest(new { error=e.Message }); }
        catch(JsonException) { return Results.BadRequest(new { error="数据格式不正确" }); }
        catch(Exception e) when(e is not OperationCanceledException)
        {
            DiagnosticLog.Write("[save-editor] "+e);
            return Results.Json(new { error="无法完成操作，请检查配置、存档和诊断日志。" },statusCode:500);
        }
    }

    internal static JsonObject Run(GameState game,JsonObject request)
    {
        lock(game.stateGate)
        {
            string action=ReadString(request,"action","");
            var records=game.user["records"].AsArray();
            var slots=new JsonArray();
            for(int i=0;i<records.Count;i++)
                if(records[i] is JsonObject rec && ReadInt(rec,"status",0) is not (0 or 3) && rec["__initialized"] is JsonValue initialized
                    && initialized.TryGetValue<bool>(out bool ready) && ready)
                    slots.Add(new JsonObject { ["index"]=i, ["name"]=rec["p1"]?["name"]?.ToString(),
                        ["level"]=rec["p1"]?["level"]?.DeepClone() });
            int active=game.activeRecordIndex;
            if(action=="slots") return new JsonObject { ["slots"]=slots, ["active"]=active };
            int index=ReadInt(request,"slot",-1);
            if(action is not ("read" or "preview" or "save") || !slots.Any(s=>(int)s["index"]==index))
                throw new ArgumentException("请选择已进入过的存档");
            if(action=="save" && game.activeCopy!=null) throw new ArgumentException("请结束副本并返回选档界面再保存");
            var oldUser=game.user;
            var oldInfo=game.info;
            string key="slot-"+records[index]["__dataId"];
            var snapshot=index==active ? null : game.Storage.ReadSlot(key,true);
            bool committed=false;
            try
            {
                // 在游戏请求使用的同一把锁内挂载副本，预览、拒绝或异常都恢复原引用，不触发真实切档。
                game.user=oldUser.DeepClone().AsObject();
                game.info=snapshot==null?oldInfo.DeepClone().AsObject():snapshot["info"].AsObject();
                game.activeRecordIndex=index;
                game.user["__activeSlot"]=index;
                if(snapshot!=null)
                {
                    // 非活动槽快照里的账户余额可能已过时。只用主档的共享钱包。
                    game.info["p1"]["spirit"]=oldInfo["p1"]["spirit"]?.DeepClone();
                    game.info["halo"]??=new JsonObject();
                    game.info["halo"]["haloMoney"]=oldInfo["halo"]?["haloMoney"]?.DeepClone()??0;
                }
                var sheet=new EditorSheet(game);
                var groups=sheet.Build();
                var before=sheet.Scores();
                var version=Convert.ToHexString(SHA256.HashData(JsonSerializer.SerializeToUtf8Bytes(new {key,active,groups,before})));
                var result=new JsonObject { ["version"]=version, ["before"]=before };
                if(action=="read")
                {
                    result["groups"]=groups;
                    return result;
                }
                if(request["version"]?.ToString()!=version) throw new ArgumentException("存档已发生变化，请重新读取后编辑");
                sheet.Apply(request["changes"] as JsonObject, request["expanded"] is JsonValue flag && flag.TryGetValue<bool>(out var on) && on);
                var after=sheet.Scores();
                if(after.Any(pair=>ReadInt(after,pair.Key,0)==int.MaxValue))
                    throw new ArgumentException("战力超出游戏可表示的上限，请降低部分属性");
                result["after"]=after;
                if(action=="preview") return result;
                var p1=game.info["p1"].AsObject();
                game.SaveActiveRoleLoadout(p1);
                game.UpdateActiveRecordSummary(p1);
                var record=game.user["records"][index];
                foreach(string slot in new[]{"p1","p2"})
                    if(game.info[slot] is JsonObject role && after[slot.ToUpperInvariant()]!=null)
                    {
                        role["fightPower"]=after[slot.ToUpperInvariant()].DeepClone();
                        if(record[slot] is JsonObject summary) summary["level"]=role["level"]?.DeepClone();
                    }
                if(snapshot!=null)
                {
                    var wallet=AccountWallet.Capture(game);
                    game.info=oldInfo.DeepClone().AsObject();
                    game.activeRecordIndex=active;
                    game.user["__activeSlot"]=active;
                    foreach(string kind in new[]{"ticket","yuanbao","baoquan","haloMoney"})
                        game.Wallet.Set(kind,ReadInt(wallet,kind,0));
                    game.Wallet.SetSpirit((long)wallet["spirit"]);
                }
                result["backup"]=game.Storage.SaveEdited(key,snapshot);
                committed=true;
                if(snapshot==null)
                {
                    game.pendingMagicWeapon=game.pendingRune=null;
                    game.pendingMagicWeaponEntityId=game.pendingRuneEntityId="";
                    game.Pets.ClearPetRoll();
                }
                return result;
            }
            finally
            {
                game.activeRecordIndex=active;
                if(!committed) { game.user=oldUser; game.info=oldInfo; }
            }
        }
    }
}
