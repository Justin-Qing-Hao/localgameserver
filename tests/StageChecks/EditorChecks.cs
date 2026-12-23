using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private void TestEditor()
    {
        if (!hasSave)
        {
            PrepareRecord("petbonus");
            Call("connector.roleHandler.createRecord", new() { ["index"]=1, ["roleId1"]=2002, ["roleId2"]=2003 });
            Call(GameState.EntryRoute,new(){["index"]=1});
        }
        Enter();
        var gear=game.info["p1"]["equipments"].AsObject();
        if(!hasSave)
        {
            gear["amulet"]=RelicLifecycle.Create(game,130010003,"test-relic",0);
            gear["amulet"]["level"]=10;
            RelicLifecycle.Refresh(game,gear["amulet"].AsObject());
            gear["amulet"]["inlay"]=new JsonObject { ["0"]=ExtraEquipmentGrants.Create(game,"rune",210010017,"test-rune") };
            game.info["formation"]=new JsonObject { ["101"]=ExtraEquipmentGrants.Create(game,"formationFlag",220030101,"test-flag") };
            game.info["bag"]["equip"]["test-bag"]=new JsonObject { ["type"]="equipment", ["id"]=110707063, ["entityId"]="test-bag", ["atk"]=2300, ["forgeSchemaVersion"]=3 };
            game.SaveActiveRoleLoadout(game.info["p1"].AsObject());
            game.Save();
        }
        JsonObject Read(int slot=0)=>SaveEditor.Run(game,new(){["action"]="read",["slot"]=slot});
        var sheet=Read();
        var groups=sheet["groups"].AsArray();
        string Find(string category)=>groups.IndexOf(groups.First(g=>g["category"].ToString()==category)).ToString();
        JsonObject Edit(string action,JsonObject changes,bool expanded=false,int slot=0)=>SaveEditor.Run(game,new(){
            ["action"]=action,["slot"]=slot,["expanded"]=expanded,["version"]=sheet["version"].DeepClone(),["changes"]=changes.DeepClone()});
        static void Reject(Action action)
        {
            try { action(); } catch(ArgumentException) { return; }
            throw new Exception("非法修改没有拒绝");
        }
        var before=File.ReadAllBytes(path);
        var original=game.info;
        var user=game.user;
        string pet=Find("灵宠"),rune=Find("灵符");
        JsonObject Change(int n)=>new(){["value"]=n};
        var bad=new JsonObject { ["0"]=new JsonObject{["ticket"]=Change(42)}, [pet]=new JsonObject{["atkQualification"]=Change(999999)} };
        Reject(()=>Edit("save",bad));
        Reject(()=>Edit("save",new(){["0"]=new JsonObject { ["unknown"]=Change(1) }}));
        game.activeCopy=new JsonObject();
        Reject(()=>Edit("save",new(){["0"]=new JsonObject { ["ticket"]=Change(1) }}));
        game.activeCopy=null;
        var runeKey=groups[int.Parse(rune)]["fields"][1]["key"].ToString();
        Reject(()=>Edit("save",new(){[rune]=new JsonObject{[runeKey]=Change(800000)}}));
        var edits=new JsonObject { [pet]=new JsonObject{["atkQualification"]=new JsonObject{["min"]=8000,["max"]=8000,["value"]=8000}} };
        Reject(()=>Edit("save",edits));
        var preview=Edit("preview",edits,true);
        Check(JsonNode.DeepEquals(preview["before"]["P1"],preview["after"]["P1"]) &&
            !JsonNode.DeepEquals(preview["before"],preview["after"]),"宠物独立战力");
        if(!hasSave)
        {
            var bag=Edit("preview",new(){[Find("人物装备")]=new JsonObject { ["atk"]=Change(2419) }});
            Check(JsonNode.DeepEquals(bag["before"],bag["after"]),"背包加战力");
        }
        var done=new HashSet<string>();
        for(int i=0;i<groups.Count;i++)
        {
            var g=groups[i];
            string category=g["category"].ToString();
            if(category is "灵宠" or "基础" or "道具" || g["location"].ToString().Contains("背包") || !done.Add(category)) continue;
            var field=g["fields"][0];
            int max=(int)field["high"]+500;
            var entry=new JsonObject{ ["min"]=max,["max"]=max };
            var patch=new JsonObject { [field["key"].ToString()]=entry };
            if(category=="灵符")
            {
                patch[g["fields"][1]["key"].ToString()]=Change(1);
                patch[g["fields"][2]["key"].ToString()]=Change(max-1);
            }
            else entry["value"]=max;
            var single=Edit("preview",new(){[i.ToString()]=patch.DeepClone()},true);
            Check(!JsonNode.DeepEquals(single["before"],single["after"]),category+" 未计入战力");
            edits[i.ToString()]=patch;
        }
        Console.WriteLine("洗练覆盖 "+string.Join("、",done));
        preview=Edit("preview",edits,true);
        Check(ReferenceEquals(original,game.info)&&ReferenceEquals(user,game.user)&&File.ReadAllBytes(path).SequenceEqual(before),"预览或拒绝污染了存档");
        var saved=Edit("save",edits,true);
        Check(JsonNode.DeepEquals(saved["after"],preview["after"]),"提交和预览不一致");
        Check(File.ReadAllBytes(Path.Combine(dir.FullName,"editor-backups",saved["backup"].ToString(),"savegame.json")).SequenceEqual(before),"备份不一致");
        Reject(()=>Edit("save",edits,true));
        game=new GameState(path,cfg);
        var entered=Enter();
        var actual=Read();
        Console.WriteLine("战力 "+preview["after"]["P1"]+" / "+actual["before"]["P1"]+" / "+entered["p1"]["fightPower"]);
        Check(JsonNode.DeepEquals(saved["after"],actual["before"]) && (int)entered["p1"]["fightPower"]==(int)saved["after"]["P1"],"重登战力不一致");
        var equipped=game.info["p1"]["equipments"];
        var beast=equipped["pet"].AsObject();
        Check(WashLimits.Roll(beast,"atkQualification",1,2)==8000,"扩展范围未保留");
        var socket=equipped["amulet"]["inlay"].AsObject().First(x=>x.Value is JsonObject).Value.AsObject();
        int sum=DemonTowerHandlerContract.RuneValues(game,(int)socket["id"],socket).Sum(x=>(int)x.Value);
        Check(sum==(int)edits[rune]["total"]["max"],"灵符洗练未使用扩展总额");
        if(!hasSave)
        {
            sheet=Read(1);
            var power=game.Power.Refresh();
            var p2=sheet["groups"].AsArray().First(g=>g["name"].ToString().StartsWith("P2"));
            string number=sheet["groups"].AsArray().IndexOf(p2).ToString();
            var other=Edit("save",new(){["2"]=new JsonObject{["level"]=Change(65),["atk"]=Change(5555)},
                [number]=new JsonObject{["atk"]=Change(8888)},
                ["0"]=new JsonObject{["ticket"]=Change(56789)}},slot:1);
            Check(game.activeRecordIndex==0 && power==game.Power.Refresh() && game.Wallet.Get("ticket")==56789,"切档或钱包污染");
            game=new GameState(path,cfg);
            var second=Call(GameState.EntryRoute,new(){["index"]=1})["info"];
            Check((int)second["p1"]["level"]==65 && (int)second["p1"]["fightPower"]==(int)other["after"]["P1"],"非活动槽未保存");
            Check((int)second["p2"]["fightPower"]==(int)other["after"]["P2"] &&
                (int)other["after"]["P2"]>(int)other["before"]["P2"],"副角色战力未同步");
            Enter();
            Check(game.Wallet.Get("ticket")==56789 && power==game.Power.Refresh(),"独立档或共享余额被覆盖");
        }
    }
}
