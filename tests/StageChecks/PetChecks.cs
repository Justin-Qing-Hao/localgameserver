using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 同一技能连续遗忘两次，重载后应只消耗一朵去灵花，其他技能仍然保留。
    private void TestForget()
    {
        if (!hasSave) PrepareRecord("forget");
        Enter();
        var pet=game.info["p1"]["equipments"]["pet"];
        string entity=pet["entityId"].ToString();
        var skills=pet["skill"]["passivity"].AsObject();
        var keys=skills.Select(x=>x.Key).ToArray();
        int before=game.GetBagItemCount(101704002);
        Check(keys.Length>1 && before>0,"need active pet with multiple passives and a flower");
        const string route="scene.petHandler.removePassivitySkill";
        var req=new JsonObject{["petEntityId"]=entity,["skillId"]=keys[0],["skLev"]=1};
        var reply=Call(route,req);
        Check(reply["pet"]["skill"]["passivity"][keys[0]]==null,"selected skill");
        Call(route,req,false);
        game=new GameState(path,cfg);
        var left=Enter()["p1"]["equipments"]["pet"]["skill"]["passivity"].AsObject();
        Check(left.Count==keys.Length-1 && keys.Skip(1).All(left.ContainsKey) &&
            game.GetBagItemCount(101704002)==before-1,"forget reload");
        Console.WriteLine("Forget OK "+keys.Length+" -> "+left.Count);
    }

    // 幻兽培养、光环与喂养
    private void TestFairy()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        var fairyTest=new JsonObject {["entityId"]="testFairy",["id"]=190080001,["level"]=1,["exp"]=20,["step"]=2,
            ["index"]=0,["type"]="fairy",["train"]=new JsonObject{["atk"]=200,["hit"]=0,["critical"]=0,["lucky"]=0}};
        game.info["bag"]["fairy"]["testFairy"]=fairyTest;
        game.info["p1"]["level"]=32;
        game.EnsureBagItemCountAtLeast(101035002,41);
        const string fairyRoute="scene.fairyHandler.";
        var trainRequest=new JsonObject{["entityId"]="testFairy",["attr"]="atk"};
        for(int n=1;n<=40;n++){
            var training=Call(fairyRoute+"fairyRandomTrain",trainRequest);
            var stats=training["fairy"]["train"].AsObject();
            Check((int)stats["atk"]==200 && FairyContract.FairyTrainTotal(stats)==200+5*n,"random training");
        }
        Call(fairyRoute+"fairyRandomTrain",trainRequest,false);
        Check(game.GetBagItemCount(101035002)==1,"training cap");
        game.SetMoney("spirit",500);
        var feeding=Call(fairyRoute+"upgrade",new(){["entityId"]="testFairy",["feedId"]=1});
        Check((int)feeding["fairy"]["level"]==2 && (int)feeding["everyDaySetting"]["feedDayNum_0"]==1,"feeding");
        game.EnsureBagItemCountAtLeast(101035001,1);
        var itemFeed=Call(fairyRoute+"upgrade",new(){["entityId"]="testFairy",["feedId"]=99999});
        Check((int)itemFeed["fairy"]["level"]>2 && game.GetBagItemCount(101035001)==0,"item feeding");
        var requirements=FairyContract.ParseFairyRequirements(game.fairyCatalog.GetHalo(190080001,1));
        foreach(var req in requirements) game.EnsureBagItemCountAtLeast(req.Id,req.Count);
        int FairyPower() => game.Power.Refresh().P1;
        int beforeHalo=FairyPower();
        var haloReply=Call(fairyRoute+"upgradeHalo",trainRequest);
        Check((int)haloReply["fairy"]["haloLevel"]==1,"halo");
        int boosted=FairyPower();
        Check(boosted>beforeHalo && (int)haloReply["power"]==boosted,"halo power");
        game=new GameState(path,cfg);
        Enter();
        var roleFairy=game.info["p1"].AsObject();
        var stored=game.info["bag"]["fairy"]["testFairy"].AsObject();
        int restored=FairyPower();
        roleFairy["equipments"]["fairy"]=stored.DeepClone();
        Check(FairyPower()==restored,"duplicate halo");
        game.info["bag"]["fairy"].AsObject().Remove("testFairy");
        Check(FairyPower()==restored,"equipped halo");
        roleFairy["equipments"].AsObject().Remove("fairy");
        Check(restored-FairyPower()==boosted-beforeHalo,"halo reload");
        Check(requirements.Count>0 && requirements.All(x=>game.GetBagItemCount(x.Id)==0),"halo cost");
        Console.WriteLine("fairy training, halo and feeding OK");
    }
}
