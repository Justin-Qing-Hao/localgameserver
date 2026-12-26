using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 先确认入档返回的商品时间，再在内存副本中模拟上下架和限购周期。
    private void TestMall()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        ProgressConsistency.RecordWin(game,100011,1,1);
        game.SetMoney("yuanbao",1200);
        var visibleMall=Enter()["localMall"].AsObject();
        var datedMall=game.FeatureTable("Mall");
        int timedRows=0;
        foreach(var pair in datedMall)
        {
            var row=pair.Value.AsObject();
            if(row.ContainsKey("localOriginalLevel") || (row["shelfTime"].ToString()=="-1" && row["underTime"].ToString()=="-1")) continue;
            var listed=visibleMall[pair.Key];
            bool scheduled=(bool?)row["localSchedule"]==true;
            foreach(var field in new[]{"shelfTime","underTime"})
                Check(listed[field].ToString()==(scheduled?row[field].ToString():"-1"),"timed listing "+pair.Key);
            timedRows++;
        }
        Console.WriteLine("Timed listings "+timedRows);
        int priorTickets=game.GetMoney("ticket");
        game.SetMoney("ticket",960);
        var craneOrder=new JsonObject{["shopId"]=91990,["count"]=1,["money"]=480};
        Call("scene.shopHandler.buyMall",craneOrder);
        game=new GameState(path,cfg);
        Enter();
        Call("scene.shopHandler.buyMall",craneOrder,false);
        Check(game.GetBagItemCount(101030005)==1 && game.GetMoney("ticket")==480,"crane once");
        game.SetMoney("ticket",100);
        int beforePotion=game.GetBagItemCount(101012001);
        Call("scene.shopHandler.buyMall",new(){["shopId"]=1,["count"]=1,["money"]=20});
        Check(game.GetBagItemCount(101012001)==beforePotion+1 && game.GetMoney("ticket")==80,"timed purchase");
        var edited=FullMallContract.Table(game,"Mall")["3"].AsObject();
        edited["consume_count"]="17";
        edited["shelfTime"]="2098/1/1-00:00:00";
        edited["underTime"]="2099/1/1-00:00:00";
        void BuyEdited(bool ok)=>Call("scene.shopHandler.buyMall",new(){["shopId"]=3,["count"]=1,["money"]=17},ok);
        BuyEdited(false);
        edited["shelfTime"]="2000/1/1-00:00:00";
        edited["underTime"]="2001/1/1-00:00:00";
        BuyEdited(false);
        edited["underTime"]="2099/1/1-00:00:00";
        edited["weekPurchaseMaxNum"]=1;
        BuyEdited(true);
        BuyEdited(false);
        edited["weekPurchaseMaxNum"]=-1;
        edited["dayPurchaseMaxNum"]=2;
        BuyEdited(true);
        var changed=Enter();
        Check(changed["everyWeekSetting"]["mallBuyCount"]["3"]==null && (int)changed["everyDaySetting"]["mallBuyCount"]["3"]["buyCount"]==1,"changed period");
        Check(game.GetMoney("ticket")==46,"edited price and schedule");
        game.SetMoney("ticket",priorTickets);
        JsonObject BuyWood(int count,bool ok=true)=>Call("scene.shopHandler.buyMall",new(){["shopId"]=100122,["count"]=count,["money"]=120},ok);
        BuyWood(2);
        game=new GameState(path,cfg);
        Check((int)Enter()["everyDaySetting"]["mallBuyCount"]["100122"]["buyCount"]==2,"purchase reload");
        BuyWood(4,false);
        Check(game.GetMoney("yuanbao")==960 && game.GetBagItemCount(101301004)==2,"rejected order");
        BuyWood(3);
        BuyWood(1,false);
        Check(game.GetMoney("yuanbao")==600 && game.GetBagItemCount(101301004)==5,"limit");
        game.info["localMallLimits"]["day"]="20000101";
        BuyWood(1);
        Check(game.GetBagItemCount(101301004)==6,"reset");
        game.SetMoney("ticket",8000);
        JsonObject TimeBuy(int id,int count,bool ok=true)=>Call("scene.shopHandler.buy",new(){["shopId"]=id,["count"]=count},ok);
        TimeBuy(63360,1,false);
        TimeBuy(63484,2,false);
        var ring=TimeBuy(63484,1);
        string ringKey=ring["give"][0]["entityId"].ToString();
        Check(game.GetMoney("ticket")==800 && (int)ring["shop"]["63484"]["buyCount"]==1,"ring price and limit");
        TimeBuy(63487,1,false);
        TimeBuy(63492,3);
        game=new GameState(path,cfg);
        var loadedShop=Enter();
        Check(loadedShop["bag"]["equip"][ringKey]!=null && game.GetBagItemCount(101031012)==3 && game.GetMoney("ticket")==200,"shop reload");
        game.SetMoney("ticket",8000);
        TimeBuy(63484,1,false);
        Check(game.GetMoney("ticket")==8000,"repeat debit");
        var relicTest=RelicLifecycle.Create(game,130010001,"check",0);
        relicTest["fiveElements"]="2";
        RelicLifecycle.Refresh(game,relicTest);
        double baseAttack=(double)relicTest["atk"];
        relicTest["fiveElements"]="1";
        RelicLifecycle.Refresh(game,relicTest);
        Check((double)relicTest["atk"]==baseAttack*1.5,"relic blessing");
        Console.WriteLine("PASS mall");
    }
}
