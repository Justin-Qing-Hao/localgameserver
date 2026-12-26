using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private void TestRelic()
    {
        PrepareRecord("relic");
        Enter();
        const string route = "scene.magicWeaponHandler.";
        const string key = "equipped";
        const int growth = 101301003, blessing = 101301002, both = 101301001;
        JsonObject Weapon() => game.Equipment.FindMagicWeapon(key);
        JsonObject Stone(int attr, int stone) => new() { ["entityId"]=key, ["attr"]=attr, ["type"]=1, ["itemId"]=stone };
        JsonObject Confirm(int accept) => Call(route+"confirmResetAttr", new(){ ["confirm"]=accept })["magicWeapon"].AsObject();
        var item = RelicLifecycle.Create(game, 130010005, key, 0);
        game.info["p1"]["equipments"]["amulet"] = item;
        item["level"]=4;
        item["growthRate"]=50;
        item["fiveElements"]="2,4";
        item.Remove("srValue");
        RelicLifecycle.Refresh(game, item);
        Call(route+"tryResetAttr", Stone(1,growth), false);
        game.Inventory.AddItem(growth,2);
        game.Inventory.AddItem(blessing,1);
        game.Inventory.AddItem(both,1);
        Call(route+"tryResetAttr", Stone(2,growth), false);
        var result = Call(route+"tryResetAttr",Stone(1,growth));
        var preview = result["newMagicWeapon"];
        Check((int)result["type"]==1 && (int)result["consume"][0]["subType"]==growth &&
            (int)preview["growthRate"] is >=47 and <=95 && (string)preview["fiveElements"]=="2,4" &&
            (int)preview["srValue"]==10 && (int)Weapon()["growthRate"]==50, "成长洗练预览");
        Check((int)Confirm(0)["srValue"]==10 && (int)Weapon()["growthRate"]==50 &&
            game.Inventory.Count(growth)==1, "取消仅放弃替换");
        Call(route+"confirmResetAttr",new(){["confirm"]=1},false);
        var wish = Call(route+"tryResetAttr",Stone(2,blessing))["newMagicWeapon"];
        var selected = wish["fiveElements"].ToString().Split(',');
        Check(selected.Length is >=1 and <=4 && selected.Distinct().Count()==selected.Length &&
            (int)wish["growthRate"]==50 && (int)wish["srValue"]==20 && game.Inventory.Count(blessing)==0,
            "祝福单洗");
        Call(route+"confirmResetLuckyAttr",new(){["entityId"]=key,["attr"]=1},false);
        Weapon()["level"]=5;
        var accepted=Confirm(1);
        Check((int)accepted["level"]==5 && (string)accepted["fiveElements"]==(string)wish["fiveElements"],
            "确认不能回滚法宝等级");
        result=Call(route+"tryResetAttr",new(){["entityId"]=key,["attr"]=3,["type"]=0});
        Check((int)result["type"]==0 && game.Inventory.Count(both)==0 &&
            JsonNode.DeepEquals(Confirm(1),result["newMagicWeapon"]) && (int)Weapon()["srValue"]==23,"法宝双洗");

        var ticket = new JsonObject { ["entityId"]=key, ["attr"]=3 };
        Call(route+"tryResetAttrFreeVIP",ticket,false);
        game.info["vip"]["level"]=4;
        result=Call(route+"tryResetAttrFreeVIP",ticket);
        Check((int)result["everyDaySetting"]["amuletResetCnt"]==1 && result["consume"].AsArray().Count==0 &&
            JsonNode.DeepEquals(result["newMagicWeapon"], Weapon()) && (int)Weapon()["srValue"]==23, "VIP免费次数");
        Call(route+"tryResetAttrFreeVIP",ticket,false);
        game=new GameState(path,cfg);
        Check((int)Enter()["everyDaySetting"]["amuletResetCnt"]==1 && (int)Weapon()["srValue"]==23,"重登保留次数及圣光");
        game.info["__formationWashDay"]="20000101";
        Check((int)game.Equipment.WashDay()["amuletResetCnt"]==0,"跨日重置");

        var bag=RelicLifecycle.Create(game,130010001,"bag",0);
        game.info["bag"]["magicWeapon"]["bag"]=bag;
        var materials=new JsonObject { ["entityId"]="bag", ["attr"]=3 };
        foreach(int id in new[]{101002001,101003001,101004001}) game.Inventory.AddItem(id,6);
        Call(route+"tryResetAttrFree",materials,false);
        Check(game.Inventory.Count(101002001)==6,"材料不足不能部分扣除");
        game.Inventory.AddItem(101301004,1);
        result=Call(route+"tryResetAttrFree",materials);
        Check(result["consume"].AsArray().Count==4 && game.Inventory.Count(101002001)==0 &&
            game.Inventory.Count(101301004)==0 && JsonNode.DeepEquals(result["newMagicWeapon"],bag) &&
            (int)bag["srValue"]==0, "材料重置");
        Call(route+"tryResetLuckyAttr",new(){["entityId"]="bag",["attr"]=1},false);
        game.Inventory.AddItem(blessing,2);
        var retry = new JsonObject { ["entityId"]="bag", ["attr"]=2, ["type"]=1, ["itemId"]=blessing };
        Call(route+"tryResetAttr",retry);
        Call(route+"tryResetAttr",retry);
        Check((int)bag["srValue"]==20 && (int)Weapon()["srValue"]==23 && game.Inventory.Count(blessing)==0,
            "连续重洗分别计费，圣光只加给目标法宝");
        Call(route+"confirmResetAttr",new(){["entityId"]=key, ["confirm"]=1},false);
        bag["level"]=10;
        game.Inventory.AddItem(101301008,6);
        var advanced=Call(route+"advance",new(){["entityId"]="bag"})["magicWeapon"];
        Check((int)advanced["id"]==130010002 && (int)advanced["srValue"]==20,"进阶保留圣光");
        Call(route+"confirmResetAttr",new(){["confirm"]=1},false);

        Weapon()["growthRate"]=50;
        Weapon()["fiveElements"]="2,4";
        var pray = new JsonObject { ["entityId"]=key, ["attr"]=1, ["fiveList"]=new JsonArray() };
        var max=Call(route+"tryResetLuckyAttr",pray)["magicWeapon"];
        Check((int)max["growthRate"]==95 && (int)Weapon()["growthRate"]==50 &&
            (string)max["fiveElements"]=="2,4","成长祈愿预览");
        Call(route+"confirmResetAttr",new(){["confirm"]=1},false);
        Call(route+"confirmResetLuckyAttr",pray,false);
        Check((int)Weapon()["srValue"]==23 && (int)Weapon()["growthRate"]==50, "圣光不足不能扣费或替换");
        Weapon()["srValue"]=6225;
        Call(route+"tryResetLuckyAttr",pray);
        Check((int)Call(route+"confirmResetLuckyAttr",pray)["magicWeapon"]["srValue"]==5000 &&
            (int)Weapon()["growthRate"]==95,"成长祈愿按范围计费");
        Call(route+"confirmResetLuckyAttr",pray,false);
        Call(route+"tryResetAttr",Stone(1,growth),false);
        Check(game.Inventory.Count(growth)==1,"满成长不浪费单洗石");
        pray["attr"]=2;
        pray["fiveList"]=new JsonArray(1,1,2,4);
        Call(route+"tryResetLuckyAttr",pray,false);
        pray["fiveList"]=new JsonArray(1,2,4,6);
        Call(route+"tryResetLuckyAttr",pray,false);
        pray["fiveList"]=new JsonArray(1,2,4,5);
        Check((string)Call(route+"tryResetLuckyAttr",pray)["magicWeapon"]["fiveElements"]=="1,2,4,5" &&
            (int)Weapon()["srValue"]==5000,"祝福祈愿预览");
        pray["fiveList"]=new JsonArray(1,2,3,4);
        Call(route+"confirmResetLuckyAttr",pray,false);
        pray["fiveList"]=new JsonArray(1,2,4,5);
        Call(route+"confirmResetLuckyAttr",pray);
        game=new GameState(path,cfg);
        Enter();
        Check((int)Weapon()["srValue"]==0 && (int)Weapon()["growthRate"]==95 &&
            (string)Weapon()["fiveElements"]=="1,2,4,5" && (double)Weapon()["atk"]==(1090+4*95*0.225)*1.5,
            "祝福祈愿扣费、重算及重登");
    }
}
