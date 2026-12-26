using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 神兽森林、丹熏山与灵宠试炼
    private void TestTrial()
    {
        if (!hasSave) PrepareRecord("trial");
        const string trial="scene.petHandler.";
        Enter();
        game.info.Remove("__localPetTrialV1");
        game.info.Remove("petDungeonSetting");
        game.info.Remove("__localDailyV1");
        game.info["p1"]["level"]=168;
        var dailyTrial=Call("scene.dailyHandler.getLocalDaily");
        var forest=Call("createSinglePlayerCopy",new(){["mid"]=300101,["rnd"]=123,
            ["localDailyToken"]=dailyTrial["token"].DeepClone(),["localDailyDay"]=dailyTrial["day"].DeepClone()});
        Call("finishSingleCopy",new(){["win"]=true,["rnd"]=0,["star"]=0,["starInfo"]=0,
            ["localDailySession"]=forest["localDailySession"].DeepClone(),["localDailyNext"]=0});
        var storyRecords=game.info["dungeon"].AsArray();
        var pengqiu=storyRecords.FirstOrDefault(x=>x["id"]?.ToString()=="61") as JsonObject;
        if(pengqiu==null){
            pengqiu=new JsonObject{["id"]=61};
            storyRecords.Add(pengqiu);
        }
        pengqiu["passNum"]=0;
        var lockedBranch=Call("scene.dailyHandler.getLocalDaily")["groups"].AsArray().Single(g=>(int)g["id"]==27);
        Check(lockedBranch["stages"][0]["locked"].ToString().Contains("蓬丘"),"forest2 gate");
        pengqiu["passNum"]=1;
        for(int attempt=0;attempt<3;attempt++){
            var branchDaily=Call("scene.dailyHandler.getLocalDaily");
            var groups=branchDaily["groups"].AsArray();
            Check((int)groups.Single(g=>(int)g["id"]==25)["remaining"]==3,"forest shared count");
            Check((int)groups.Single(g=>(int)g["id"]==27)["remaining"]==2-attempt,"branch count");
            var branch=Call("createSinglePlayerCopy",new(){["mid"]=300113,["rnd"]=123,
                ["localDailyToken"]=branchDaily["token"].DeepClone(),["localDailyDay"]=branchDaily["day"].DeepClone()},attempt<2);
            if(attempt<2) Call("finishSingleCopy",new(){["win"]=true,["rnd"]=0,["star"]=0,["starInfo"]=0,
                ["localDailySession"]=branch["localDailySession"].DeepClone(),["localDailyNext"]=0});
        }
        game.info["sweepEnergy"]=40;
        game.SetMoney("ticket",1000);
        for(int run=1;run<=3;run++){
            var swept=Call("sweep",new(){["mid"]=300101});
            Check((int)swept["dungeon"]["dailyCount"]==run+1 && swept["give"].AsArray().Count>0,"forest sweep");
        }
        Call("sweep",new(){["mid"]=300101},false);
        var repeatForest=Call("sweep",new(){["mid"]=300101,["type"]=1});
        Check((int)repeatForest["ticket"]==900 && (int)repeatForest["sweepEnergy"]==0,"forest paid");
        var repeatBranch=Call("sweep",new(){["mid"]=300113,["type"]=1});
        Check((int)repeatBranch["ticket"]==680 && (int)repeatBranch["dungeon"]["id"]==300113,"branch paid");
        const string buyRuns="copyBuyCount", buyShared="buyDungeonTreasureCnt";
        var forestOrder=new JsonObject{["dungeonId"]=300101,["buyNum"]=1000};
        Call(buyRuns,forestOrder,false);
        Check(game.GetMoney("ticket")==680,"forest short balance");
        game.SetMoney("ticket",1000000);
        foreach(int bad in new[]{0,-1,1001}){
            Call(buyRuns,new(){["dungeonId"]=300101,["buyNum"]=bad},false);
            Call(buyShared,new(){["id"]=1400100,["num"]=bad},false);
            Call(buyShared,new(){["id"]=1400200,["num"]=bad},false);
        }
        var boughtForest=Call(buyRuns,forestOrder);
        Check((int)boughtForest["copyNum"]["300101"]==-996 && game.GetMoney("ticket")==900000,"forest batch");
        Call(buyRuns,new(){["dungeonId"]=300113,["buyNum"]=3});
        Check(game.GetMoney("ticket")==899400,"branch price");
        game.info["sweepEnergy"]=30;
        Check((int)Call("sweep",new(){["mid"]=300101})["dungeon"]["dailyCount"]==-995,"prepaid sweep");
        Check(game.GetMoney("ticket")==899400,"no second charge");
        game=new GameState(path,cfg);
        Enter();
        var restoredDaily=Call("scene.dailyHandler.getLocalDaily");
        int Remaining(int groupId)=>(int)restoredDaily["groups"].AsArray().Single(g=>(int)g["id"]==groupId)["remaining"];
        Check(Remaining(25)==999 && Remaining(27)==3,"forest reload");
        var fightForest=Call("createSinglePlayerCopy",new(){["mid"]=300101,["rnd"]=123,
            ["localDailyToken"]=restoredDaily["token"].DeepClone(),["localDailyDay"]=restoredDaily["day"].DeepClone()});
        Call("finishSingleCopy",new(){["win"]=true,["rnd"]=0,["star"]=0,["starInfo"]=0,
            ["localDailySession"]=fightForest["localDailySession"].DeepClone(),["localDailyNext"]=0});
        restoredDaily=Call("scene.dailyHandler.getLocalDaily");
        Check(Remaining(25)==998 && game.GetMoney("ticket")==899400,"prepaid fight");
        game.info["wildRemaining"]=2;
        game.info["nightmareUsed"]=2;
        Check((int)Call(buyShared,new(){["id"]=1400100,["num"]=1000})["dungeonTreasure"]["1400100"]["remainCnt"]==1002,"wild batch");
        Check((int)Call(buyShared,new(){["id"]=1400200,["num"]=1000})["dungeonTreasure"]["1400200"]["remainCnt"]==1000,"night batch");
        var eliteRecord=game.info["dungeon"].AsArray().FirstOrDefault(x=>(int)x["id"]==30010);
        if(eliteRecord==null) game.info["dungeon"].AsArray().Add(eliteRecord=new JsonObject{["id"]=30010});
        eliteRecord["dailyCount"]=2;
        Call(buyRuns,new(){["dungeonId"]=30010,["buyNum"]=1001},false);
        Check((int)Call(buyRuns,new(){["dungeonId"]=30010,["buyNum"]=1000})["dungeon"]["dailyCount"]==-998,"elite batch");
        Check(game.GetMoney("ticket")==299400,"batch prices");
        Console.WriteLine("forest OK");
        var snap=Call(trial+"getLocalPetTrial");
        Check((int)snap["localPetTrial"]["layerMax"]==21,"layers");
        JsonObject Meta(){
            var meta=snap["localPetTrial"];
            return new(){["localOwner"]=meta["owner"].DeepClone(),["localToken"]=meta["token"].DeepClone(),
                ["localDay"]=meta["day"].DeepClone(),["localConfig"]=meta["config"].DeepClone()};
        }
        var petId=game.info["p1"]["equipments"]["pet"]["entityId"].ToString();
        var team=Meta();
        team["pets"]=new JsonArray(petId,"-1","-1");
        snap=Call(trial+"savePetDungeonTeam",team);
        var startTrial=Meta();
        startTrial["petDungeonId"]=1;
        var sessionTrial=Call(trial+"beginChallengeDungeon",startTrial)["localPetTrialSession"];
        var endTrial=new JsonObject{["localSession"]=sessionTrial["token"].DeepClone(),["localOwner"]=sessionTrial["owner"].DeepClone(),
            ["petDungeonId"]=1,["mid"]=900101,["win"]=1};
        int beans=game.GetMoney("trialStone"),jade=game.GetMoney("lingyu");
        snap=Call(trial+"endChallengeDugeon",endTrial);
        // 结算响应丢失后重发请求，奖励内容应一致，余额只增加一次。
        var replayTrial=Call(trial+"endChallengeDugeon",endTrial);
        Check((bool)replayTrial["replayed"] && JsonNode.DeepEquals(snap["give"],replayTrial["give"]) && game.GetMoney("trialStone")==beans+60,"reward replay");
        foreach(int item in new[]{101000020,101000029,101038003}){
            game.AddGiveToBag(new(){["type"]="item",["subType"]=item,["count"]=2});
            Call("scene.itemHandler.useItem",new(){["id"]=item,["count"]=2});
        }
        Check(game.GetMoney("trialStone")==beans+20062 && game.GetMoney("lingyu")==jade+2,"trial currencies");
        Call("scene.shopHandler.buy",new(){["shopId"]=24001,["count"]=2});
        Check(game.GetMoney("trialStone")==beans+20056,"bean shop");
        Call("scene.shopHandler.buy",new(){["shopId"]=24013,["count"]=1},false);
        game.info["__localPetTrialV1"]["layerId"]=17;
        game.SetMoney("trialStone",490000);
        Call("scene.shopHandler.buy",new(){["shopId"]=24024,["count"]=1});
        Check(game.GetMoney("trialStone")==0,"branch shop");
        game.SetMoney("lingyu",100000);
        Call("scene.shopHandler.buy",new(){["shopId"]=24013,["count"]=3});
        int left=game.GetMoney("lingyu");
        Check(left<100000,"jade shop");
        game=new GameState(path,cfg);
        var loaded=Enter();
        Check((int)loaded["everyWeekSetting"]["shopBuyCount"]["24013"]["buyCount"]==3,"weekly reload");
        Call("scene.shopHandler.buy",new(){["shopId"]=24013,["count"]=1},false);
        Check(game.GetMoney("lingyu")==left,"weekly debit");
        Console.WriteLine("trial OK");
    }
}
