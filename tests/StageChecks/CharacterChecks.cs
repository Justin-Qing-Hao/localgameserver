using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 激活消耗材料，只有装备后才增加战力。三个位置用满后先卸下再验证替换。
    private void TestSecret()
    {
        if (!hasSave) PrepareRecord("secret");
        Enter();
        var hero=game.info["p1"].AsObject();
        hero.Remove("secretSkill");
        hero["skill"]["1107010"]=20;
        int PowerNow()=>game.Power.Refresh().P1;
        int baseScore=PowerNow();
        JsonObject Book(int n,int mode=-1,bool ok=true)=>Call("scene.skillHandler."+
            (mode<0?"upgradeSecretSkill":"equipSecretSill"),new(){["index"]=0,["secretId"]=17010000+n,["type"]=mode},ok);
        foreach(int item in new[]{101049001,101049002})
            game.AddGiveToBag(new(){["type"]="item",["subType"]=item,["count"]=50});
        Book(1,1,false);
        int stockBefore=game.GetBagItemCount(101049002);
        Book(1);
        Check(PowerNow()==baseScore && game.GetBagItemCount(101049002)==stockBefore-5,"activation cost");
        Book(1,1);
        int wearing=PowerNow();
        Book(1);
        Check(wearing>baseScore && PowerNow()>wearing,"upgrade equipped");
        for(int n=2;n<=4;n++){Book(n);Book(n,1,n<4);}
        Book(1,0);
        Book(4,1);
        int savedScore=PowerNow();
        game=new GameState(path,cfg);
        var books=Enter()["p1"]["secretSkill"]["1107010"];
        Check((int)books["17010001"]["level"]==2 && (int)books["17010001"]["equip"]==0 &&
            (int)books["17010004"]["equip"]==1 && PowerNow()==savedScore,"secret reload");
        Console.WriteLine("Secret skills OK");
    }

    // 光环激活、培养与皮肤
    private void TestHalo()
    {
        if (!hasSave) PrepareRecord("halo");
        var loaded=Enter()["halo"]["bag"].AsObject();
        Console.WriteLine($"Loaded {loaded.Count} halos, role power {game.info["power"]}");
        if(loaded["230020001"]!=null) Check((int)loaded["230020001"]["atk"]>=41,"old halo repair");
        var state=game.info["halo"].AsObject();
        state["bag"]=new JsonObject();
        state["body"]=-1;
        int Score()=>game.Power.Refresh().P1;
        int baselineHalo=Score();
        void GiveHalo(int id,int n)=>game.AddGiveToBag(new(){["type"]="item",["subType"]=id,["count"]=n});
        JsonObject HaloCall(string action,string key,JsonNode value,bool ok=true)=>
            Call("scene.haloHandler."+action,new(){[key]=value},ok);
        GiveHalo(101046011,2);
        var activation=HaloCall("activeHalo","haloId",230010001);
        int activated=Score();
        Check(activated>baselineHalo && (int)activation["power"]==activated,"activation");
        HaloCall("activeHalo","haloId",230010001,false);
        GiveHalo(101046001,50);
        HaloCall("trainHalo","trainId","230010001_102",false);
        int stock=game.GetBagItemCount(101046001);
        var trained=HaloCall("trainHalo","trainId","230010001_101");
        int nodeScore=Score();
        Check(nodeScore>activated && (int)trained["halo"]["bag"]["230010001"]["hit"]==95 &&
            stock-game.GetBagItemCount(101046001)==18,"training");
        GiveHalo(101046105,2);
        HaloCall("changeFacade","facadeId",231010002,false);
        var skin=HaloCall("activeFacade","facadeId",231010002);
        int finalScore=Score();
        Check(finalScore>nodeScore && (int)skin["halo"]["bag"]["230010001"]["lucky"]==39,"skin");
        HaloCall("activeFacade","facadeId",231010002,false);
        HaloCall("changeFacade","facadeId",231010002);
        HaloCall("equipHalo","haloId",230010001);
        const string toggle="scene.characterHandler.setShowHalo";
        void Show(int value) => Call(toggle,new(){["show"]=value,["index"]=0});
        void Appearance(JsonNode role,int show,int id,int facade)
        {
            Check((int)role["showHalo"]==show && (int)role["haloId"]==id &&
                (int)role["haloFacadeId"]==facade,"光环显示或外观不一致");
        }
        JsonNode SceneRole() => Call("scene.userHandler.enterScene",new(){["sceneId"]=1})["curRecord"]["p1"];
        Show(0);
        Appearance(SceneRole(),0,230010001,231010002);
        game=new GameState(path,cfg);
        Appearance(Enter()["p1"],0,230010001,231010002);
        HaloCall("changeFacade","facadeId",231010001);
        Appearance(SceneRole(),0,230010001,231010001);
        Check(Score()==finalScore,"skin switch");
        Show(1);
        Call(toggle,new(){["index"]=0,["show"]=2},false);
        game=new GameState(path,cfg);
        var reloaded=Enter();
        Appearance(reloaded["p1"],1,230010001,231010001);
        Check((int)reloaded["p1"]["fightPower"]==finalScore && (int)reloaded["halo"]["bag"]["230010001"]["hit"]==95,"halo reload");
        HaloCall("equipHalo","haloId",0);
        Appearance(SceneRole(),1,-1,-1);
        Check(Score()==finalScore,"卸下或隐藏光环影响战力");
        Console.WriteLine($"Halo OK {baselineHalo} {activated} {nodeScore} {finalScore}");
    }

    // 称号激活、升级与穿戴
    private void TestTitles()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        Check(game.info["bag"]["title"].AsObject().Count==0,"preloaded titles");
        const string activate="scene.titleHandler.activeTitle";
        var rules=JsonNode.Parse(ConfigFiles.ReadAllText(Path.Combine(cfg,"TitleOpen.json"))).AsObject();
        int activated=0, blocked=0;
        Call(activate,new(){["titleId"]=140002002},false);
        foreach(var rule in rules.Select(p=>p.Value).OrderBy(r=>(int)r["id"]))
        {
            int id=(int)rule["id"], sub=(int)rule["openSubType"], amount=(int)rule["openCount"];
            var req=new JsonObject{["titleId"]=id};
            if(id>=140010006 && id<=140010011)
            {
                Call(activate,req,false);
                blocked++;
                continue;
            }
            if(id==140027001)
            {
                Call(activate,req,false);
                game.info["p2"]=new JsonObject{["charId"]=2002,["equipments"]=new JsonObject()};
            }
            bool material=rule["openType"].ToString()=="itemId";
            if(material)
            {
                Call(activate,req,false);
                game.AddGiveToBag(new(){["type"]="item",["subType"]=sub,["count"]=amount});
            }
            else if(rule["openType"].ToString()=="vip")
            {
                game.info["vip"]["level"]=sub-1;
                Call(activate,req,false);
                game.info["vip"]["level"]=sub;
            }
            else
            {
                Call(activate,req,false);
                game.info["dungeon"].AsArray().Add(new JsonObject{["id"]=sub,["passNum"]=1});
            }
            var reply=Call(activate,req);
            var item=reply["give"][0]["data"];
            Check((int)item["id"]==id,"title "+id);
            if(material) Check(game.GetBagItemCount(sub)==0 && (int)reply["consume"][0]["count"]==amount,"cost "+id);
            Call(activate,req,false);
            if(id==140002001)
                Call("scene.characterHandler.putOnEquip",new(){["type"]="title",["part"]="title",["entityId"]=item["entityId"].ToString(),["index"]=0});
            activated++;
        }
        Call("scene.characterHandler.setShowTitle",new(){["index"]=0,["show"]=0});
        var role=Enter()["p1"];
        Check((int)role["equipments"]["title"]["id"]==140002004,"equipped upgrade");
        Check(game.info["bag"]["title"].AsObject().Count==34 && activated==180 && blocked==6,"series count");
        Console.WriteLine($"PASS {activated} activated, {blocked} blocked, equipped upgrade and reload");
    }
}
