using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private void TestFls()
    {
        const int fu=200101, lu=200201, shou=200301;
        const string create="createSinglePlayerCopy", finish="finishSingleCopy", sweep="sweepBuffCopy";
        JsonObject Daily() => Call("scene.dailyHandler.getLocalDaily");
        JsonNode Group(int id) => Daily()["groups"].AsArray().Single(x=>(int)x["id"]==id);
        JsonObject Request(int mid, int cost=0)
        {
            var panel=Daily();
            return new() { ["mid"]=mid, ["rnd"]=123, ["localDailyCost"]=cost,
                ["localDailyToken"]=panel["token"].ToString(), ["localDailyDay"]=panel["day"].ToString(),
                ["token"]=panel["token"].ToString(), ["day"]=panel["day"].ToString() };
        }
        JsonObject Fight(int mid, int score, int cost=0, bool win=true)
        {
            var q=Request(mid,cost);
            var start=Call(create,q);
            var consume=start["consume"].AsArray();
            Check(cost==0 ? consume.Count==0 : consume.Count==1 && (int)consume[0]["count"]==cost &&
                consume[0]["subType"].ToString()=="ticket","进本扣款");
            var end=new JsonObject { ["win"]=win, ["rnd"]=0, ["star"]=0, ["starInfo"]=0,
                ["localDailySession"]=start["localDailySession"].ToString(), ["sceneBuffScore"]=score };
            var result=Call(finish,end);
            Call(create,q,false);
            q["localDailySession"]=start["localDailySession"].ToString();
            Call(create,q,false);
            return result;
        }

        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        Call(create,Request(fu),false);
        Start(1001); Finish(1); Commit(1); Start(1); Finish();
        game.info["p1"]["level"]=6;
        Call("canEnterCopy",new(){["mid"]=fu},false);
        game.info["p1"]["level"]=7;
        foreach (int mid in new[]{fu,lu,shou})
            Check((bool)Call("canEnterCopy",new(){["mid"]=mid})["canEnter"],"预检 "+mid);
        Call(create,new(){["mid"]=fu},false);
        var stale=Request(fu);
        stale["localDailyDay"]="20000101";
        Call(create,stale,false);
        ProgressConsistency.RecordWin(game,30040,3,7);
        ProgressConsistency.RecordWin(game,30060,3,7);
        game.info["sweepEnergy"]=60;
        JsonArray EliteSweep() => Call("sweep",new(){["mid"]=30040})["give"].AsArray();
        var normalSweep=EliteSweep();
        var baseline=game.Stages.BuildCopyDrops(1,123);
        var first=Fight(fu,100);
        Check((int)first["buffId"]==101010 && first["buffs"].AsArray().Count==1,"福星满档");
        Check((int)Group(1)["remaining"]==0 && (int)Group(8)["remaining"]==1 &&
            (int)Group(9)["remaining"]==1,"独立次数");
        Call(sweep,Request(fu,200),false);
        Check((int)Fight(lu,19)["buffId"]==102001,"禄星档位");
        Check(BlessingRewards.ForDrops(game).SpiritCount(100)==110,"禄星百分比取整");
        Check((int)Fight(shou,9)["buffId"]==-1 && BlessingRewards.Bonus(game,103)==0,"不足10分");
        game.SetMoney("ticket",199);
        Call(create,Request(lu,200),false);
        Check(game.GetMoney("ticket")==199,"余额不足扣券");
        game.SetMoney("ticket",1000);
        Call(create,Request(lu),false);
        Call(create,Request(lu,199),false);
        Fight(lu,100,200);
        Fight(shou,100,200,false);
        Check(BlessingRewards.Bonus(game,103)==0 && game.GetMoney("ticket")==600,"失败发放或重复扣券");
        var third=Fight(shou,100,200);
        Check(game.GetMoney("ticket")==400 && third["buffs"].AsArray().Count==3,"同类替换和异类共存");
        game=new GameState(path,cfg);
        var buffs=Enter()["buffs"].AsArray();
        Check(buffs.Count==3 && buffs.All(b=>(long)b["endTime"]-DateTimeOffset.UtcNow.ToUnixTimeMilliseconds()
            is > 1700000 and <= 1800000),"祝福重登与时长");
        var boosted=Start(1)["drops"].AsArray();
        int Total(JsonArray drops,string kind) => drops.Where(x=>x["subType"].ToString()==kind).Sum(x=>(int)x["count"]);
        foreach(string kind in new[]{"exp","spirit"})
            Check(Total(baseline,kind)>0 && Total(boosted,kind)==2*Total(baseline,kind),"祝福加成 "+kind);
        var row=new DropDefinition(1,0,0,1,1,[1],[0.25],[2],[0.25]);
        var bonus=BlessingRewards.ForDrops(game);
        Check(row.SelectItem(300000)==0 && bonus.Item(row,300000)==1 &&
            bonus.Equipment(row,300000)==2 && bonus.Item(row,500000)==0,"福星概率");
        var before=game.Wallet.Spirit;
        var settled=Finish();
        Check(game.Wallet.Spirit-before==Total(boosted,"spirit") && (int)settled["exp"]==Total(boosted,"exp"),
            "灵魂到账与经验结算");
        var boostedSweep=EliteSweep();
        foreach(string kind in new[]{"exp","spirit"})
            Check(Total(normalSweep,kind)>0 && Total(boostedSweep,kind)==2*Total(normalSweep,kind),"速通加成 "+kind);

        game.user["totalRechargeMoney"]=100;
        game.user["rechargeMoney"]=100;
        VipProgress.Apply(game,100);
        Check((int)Group(1)["remaining"]==1,"VIP3 第二次免费机会");
        int energy=(int)game.info["sweepEnergy"];
        Call(sweep,Request(100011),false);
        Call(sweep,new(){["mid"]=fu},false);
        var oldDay=Request(fu);
        oldDay["day"]="20000101";
        Call(sweep,oldDay,false);
        Start(1);
        Call(sweep,Request(fu),false);
        Finish();
        var free=Request(fu);
        var award=Call(sweep,free);
        Check((int)award["buffId"]==101010 && award["buffs"].AsArray().Count==3 &&
            (int)award["dungeon"]["dailyCount"]==2 && award["consume"].AsArray().Count==0,"免费速通");
        Call(sweep,free,false);
        Call(sweep,Request(fu),false);
        var paid=Request(fu,200);
        var again=Call(sweep,paid);
        Check((int)again["consume"][0]["count"]==200 && (int)again["dungeon"]["dailyCount"]==2 &&
            (int)game.info["sweepEnergy"]==energy && game.GetMoney("ticket")==200,"付费速通");
        Call(sweep,paid,false);
        game.SetMoney("ticket",199);
        Call(sweep,Request(fu,200),false);
        Check(game.GetMoney("ticket")==199,"速通余额不足扣券");
        game.SetMoney("ticket",200);
        game.info["__localDailyV1"]["groups"]["1"]["week"]="20000103";
        Call(sweep,Request(fu,200),false);
        Check(game.GetMoney("ticket")==200 && (int)Group(8)["remaining"]==1,"周重置不扣款");
        Call(sweep,Request(lu));
        game.info["__localDailyV1"]["groups"]["8"]["day"]="20000101";
        Check((int)Group(8)["remaining"]==2,"跨日免费次数");
        Call(sweep,Request(lu));
        foreach(var pair in game.info["__localFlsBlessingsV1"]["entries"].AsObject()) pair.Value["endTime"]=1;
        Daily();
        Check(game.info["buffs"].AsArray().Count==0 && JsonNode.DeepEquals(baseline,game.Stages.BuildCopyDrops(1,123)),
            "祝福过期后恢复原始掉落");
        Console.WriteLine("福禄寿挑战、点券、速通与祝福 OK");
    }
}
