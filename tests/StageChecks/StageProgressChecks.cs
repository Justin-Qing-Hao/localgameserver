using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 先验证新档没有额外发放，再连续通关并延后领奖，检查任务链能追上已完成的进度。
    private void TestStage()
    {
        if (!hasSave)
        {
            Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
            for(int login=0;login<2;login++)
            {
                Enter();
                Check(game.info["wardRobe"] is not JsonObject closet || closet.Count==0,"free wardrobe");
                foreach(string slot in new[]{"item","pet","equip","magicWeapon","title","formationFlag","fairy"})
                    Check(game.info["bag"][slot].AsObject().Count==0,"free "+slot);
                Check(game.info["p1"]["equipments"].AsObject().Count==0,"starter equipment");
                Check(game.GetMoney("ticket")==0 && game.GetMoney("spirit")==0,"starter funds");
                Check((int)game.info["sweepEnergy"]>0,"daily energy");
                if(login==0) game=new GameState(path,cfg);
            }
        }
        if (!hasSave)
        {
            const string toggle="scene.activityHandler.setActivityClose";
            foreach(int hidden in new[]{1,0})
            {
                Call(toggle,new(){["id"]=7,["state"]=hidden});
                Call(toggle,new(){["id"]=7,["state"]=2},false);
                game=new GameState(path,cfg);
                Enter();
                Check((int)game.user["records"][0]["actOpen"]["7"]==hidden &&
                      game.user["records"][1]["actOpen"]?["7"]==null,"daily reminder isolation and reload");
            }
            Console.WriteLine("Daily reminder OK");
            const string upgrade="scene.itemHandler.updateComposeByTicket", make="scene.itemHandler.compose";
            game.SetMoney("ticket",399);
            Call(upgrade,null,false);
            Check(game.GetMoney("ticket")==399,"failed upgrade debit");
            game.SetMoney("ticket",410);
            var upgraded=Call(upgrade);
            Check((int)upgraded["compose"]["level"]==2 && game.GetMoney("ticket")==10,"stove upgrade");
            void Material(int id,int count)=>game.AddGiveToBag(new(){["type"]="item",["subType"]=id,["count"]=count});
            Material(101002002,7);
            Material(101002003,4);
            var all=Call(make,new(){["composeId"]=3,["oneClick"]=1});
            Check((int)all["attempts"]==4 && game.GetBagItemCount(101002002)==3 && game.GetBagItemCount(101002003)==0,"stove costs");
            Check(all["give"].AsArray().Count<=2 && game.GetBagItemCount(101009003)==(int)all["successCount"],"stove results");
            Call(make,new(){["composeId"]=3,["oneClick"]=1},false);
            game=new GameState(path,cfg);
            Check((int)Enter()["compose"]["level"]==2 && game.GetMoney("ticket")==10,"stove reload");
            game.SetMoney("ticket",0);
            Console.WriteLine("Stove OK");
        }
        Enter();
        Console.WriteLine("entered");
        int original=(int)game.info["p1"]["charId"];
        for(int role=1;role<=8;role++)
        {
            game.info["p1"]["charId"]=2020+role;
            foreach(int mid in new[]{1,2,3,30010,30020,30030})
            {
                var stageDrops=game.Stages.BuildCopyDrops(mid,123);
                var equipment=stageDrops.Where(x=>x["type"].ToString()=="equipment").Select(x=>int.Parse(x["subType"].ToString())).ToArray();
                Check(equipment.All(x=>x/1000%10==role || x==110100001),"other role "+mid);
                var gear=stageDrops.Single(x=>x["type"].ToString()=="equipment" && int.Parse(x["subType"].ToString())>110100001);
                Check(int.Parse(gear["subType"].ToString())==110100000+role*1000+(mid<4?mid:(mid-30000)/10),"gear "+mid);
            }
        }
        game.info["p1"]["charId"]=original;
        Console.WriteLine("48 role/stage combinations OK");
        if (hasSave)
        {
            Console.WriteLine("save copy: elite "+Status(1001)+" nightmare "+Status(1201));
            Check(Status(10)>=2 && Status(1009)>=1,"restore parent");
            if(Status(10)==2) Commit(10);
            Check((bool)Call("canEnterCopy",new(){["mid"]=10})["canEnter"],"stage 10 locked");
            Console.WriteLine("recovered 9, quest 10 and elite 1009");
            return;
        }
        if(Status(1)==1){Start(1001); Finish(1);}
        if(Status(1)==2) Commit(1);
        for(int i=1;i<=9;i++)
        {
            if(i==5)
            {
                Check(game.Stages.StageParent(1002)==1002 && game.Stages.StageParent(1009)==1009 &&
                      game.Stages.StageParent(1010)==1010 && game.Stages.StageParent(1011)==1011,"hidden room is not a clear");
                Check(game.Stages.StageParent(1008)==14 && game.Stages.StageParent(1015)==17 &&
                      game.Stages.StageParent(1057)==1057 && game.Stages.StageParent(1058)==48,"branch bosses");
                Start(1002);
                Finish(1);
                Check(!(bool)Call("canEnterCopy",new(){["mid"]=6})["canEnter"],"hidden room skipped stage 5");
            }
            Start(i switch {5=>1003,9=>1006,_=>i});
            var end=Finish();
            Check((bool)Call("canEnterCopy",new(){["mid"]=i+1})["canEnter"],"next stage locked after "+i);
            if(i==5)
            {
                var saved=game.info["dungeon"].AsArray().Single(x=>(int)x["id"]==5);
                saved["id"]=1003;
                game.Save();
                game=new GameState(path,cfg);
                Enter();
                Check((bool)Call("canEnterCopy",new(){["mid"]=6})["canEnter"],"legacy hidden clear");
            }
            if(i<=3)
            {
                var gear=end["items"].AsArray().Single(x=>x["type"].ToString()=="equipment" && int.Parse(x["subType"].ToString())==110101000+i);
                Check(gear["entityId"]!=null || gear["data"]!=null || game.info["bag"].ToString().Contains((110101000+i).ToString()),"missing boss gear");
            }
            Check(Status(i+1)==2,"main "+i);
            if(i==3) Check(end["__storyEvents"].ToString().Contains("1001"),"elite unlock push");
        }
        for(int id=2;id<=10;id++) Check(Commit(id)["give"].AsArray().Count>0,"main claim");
        Commit(2,false);
        Check(Status(1001)==1 && Status(1201)<0,"unlock rules");
        Console.WriteLine("main streak OK");
        game.info["p1"]["level"]=20;
        var daily=Call("scene.dailyHandler.getLocalDaily");
        Check(Status(1101)==1,"tower quest missing");
        string session="";
        foreach(int room in new[]{100011,100012,100014})
        {
            var begin=Call("createSinglePlayerCopy",new(){["mid"]=room,["rnd"]=123,
                ["localDailyToken"]=daily["token"].DeepClone(),["localDailyDay"]=daily["day"].DeepClone(),
                ["localDailySession"]=session});
            session=begin["localDailySession"].ToString();
            var win=Call("finishSingleCopy",new(){["win"]=true,["rnd"]=0,["star"]=0,["starInfo"]=0,
                ["localDailySession"]=session,["localDailyNext"]=room==100011?100012:room==100012?100014:0});
            Check(Status(1101)==(room==100014?2:1),"tower room "+room);
        }
        Check(game.GetBagItemCount(101301004)>0,"tower drop");
        Commit(1101);
        Commit(1101,false);
        foreach(int mat in new[]{101002001,101003001,101004001})game.EnsureBagItemCountAtLeast(mat,6);
        string magic="scene.magicWeaponHandler.";
        var relic=Call(magic+"compose",new(){["magicWeaponId"]=130010001,["index"]=0})["give"][0]["data"];
        string eid=relic["entityId"].ToString();
        Call(magic+"upgrade",new(){["entityId"]=eid,["type"]=0});
        game.EnsureBagItemCountAtLeast(101301002,1);
        Call(magic+"tryResetAttr",new(){["entityId"]=eid,["attr"]=2,["type"]=1,["itemId"]=101301002});
        Call(magic+"confirmResetAttr",new(){["confirm"]=0});
        Call(magic+"confirmResetAttr",new(){["confirm"]=1},false);
        foreach(int mat in new[]{101002001,101003001,101004001}) game.EnsureBagItemCountAtLeast(mat,6);
        game.EnsureBagItemCountAtLeast(101301004,1);
        var reset=Call(magic+"tryResetAttrFree",new(){["entityId"]=eid,["attr"]=3})["newMagicWeapon"];
        game=new GameState(path,cfg);
        Enter();
        Check(Status(1101)==3 && game.Equipment.FindMagicWeapon(eid)["growthRate"].ToString()==reset["growthRate"].ToString(),"relic persistence");
        Console.WriteLine("tower and relic OK");
        Call("sweep",new(){["mid"]=100011},false);
        for(int i=1;i<=9;i++)
        {
            Start(i==9?30091:30000+10*i);
            Finish(i==1?1:7);
            if(i<=2) Draw();
            Check(Status(1000+i)==2,"elite "+i);
        }
        Check(Status(1201)==1,"nightmare unlock");
        var originalAttack=game.info["p1"]["atk"].DeepClone();
        game.info["p1"]["atk"]=500000;
        game.info["sweepEnergy"]=100;
        var towerSweep=Call("sweep",new(){["mid"]=100011});
        Check((int)towerSweep["dungeon"]["dailyCount"]==2 && towerSweep["give"].AsArray().Count>0,"tower sweep settlement");
        Call("sweep",new(){["mid"]=100101},false);
        ProgressConsistency.RecordWin(game,100101,0,0);
        game.Equipment.FindMagicWeapon(eid)["level"]=6;
        Call("sweep",new(){["mid"]=100101},false);
        game.Equipment.FindMagicWeapon(eid)["level"]=7;
        var eliteTower=Call("sweep",new(){["mid"]=100101});
        Check((int)eliteTower["dungeon"]["dailyCount"]==3 && eliteTower["give"].AsArray().Count>0,"elite tower shared attempts");
        Call("sweep",new(){["mid"]=100011},false);
        game.SetMoney("ticket",100);
        game.info["sweepEnergy"]=0;
        Call("sweep",new(){["mid"]=100011,["type"]=1},false);
        Check(game.GetMoney("ticket")==100,"tower failed charge");
        game.info["sweepEnergy"]=100;
        Call("sweep",new(){["mid"]=100011,["type"]=1});
        Check(game.GetMoney("ticket")==0,"tower paid repeat");
        game.info["p1"]["atk"]=originalAttack;
        Console.WriteLine("tower sweep OK");
        game.info["p1"]["level"]=36;
        var yamaDaily=Call("scene.dailyHandler.getLocalDaily");
        Check(Status(1111)==1,"yama quest missing");
        Call("sweep",new(){["mid"]=400101},false);
        var yamaStart=StartYama();
        JsonObject StartYama()=>Call("createSinglePlayerCopy",new(){["mid"]=400101,["rnd"]=123,
            ["localDailyToken"]=yamaDaily["token"].DeepClone(),["localDailyDay"]=yamaDaily["day"].DeepClone()});
        Call("finishSingleCopy",new(){["win"]=true,["rnd"]=0,["star"]=0,["starInfo"]=0,
            ["localDailySession"]=yamaStart["localDailySession"].DeepClone(),["localDailyNext"]=0});
        Check(Status(1111)==2,"yama clear");
        Commit(1111);
        Commit(1111,false);
        Check(Status(1112)==1,"yama next quest");
        game.info["p1"]["atk"]=500000;
        game.info["sweepEnergy"]=100;
        var yama=Call("sweep",new(){["mid"]=400101});
        Check((int)yama["dungeon"]["dailyCount"]==2 && (int)yama["sweepEnergy"]==90 && yama["give"].AsArray().Count>0,"yama sweep");
        Call("sweep",new(){["mid"]=400101});
        game.SetMoney("ticket",200);
        Call("sweep",new(){["mid"]=400101},false);
        Call("sweep",new(){["mid"]=400101,["type"]=1});
        Check(game.GetMoney("ticket")==0,"yama paid sweep");
        game.info["p1"]["atk"]=originalAttack.DeepClone();
        Console.WriteLine("Yama quests and sweep OK");
        ProgressConsistency.RecordWin(game,20,3,7);
        game.info["p1"]["level"]=66;
        Call("scene.dailyHandler.getLocalDaily");
        Check(Status(1306)==2,"wing prerequisite");
        Commit(1306);
        game.SetMoney("ticket",9000);
        game.info["p1"]["atk"]=500000;
        game.info["sweepEnergy"]=100;
        foreach(var (rootId,taskId) in new[]{(700101,1307),(700201,1309),(700301,1314)})
        {
            const int requiredWins=5;
            for(int run=1;run<=requiredWins;run++)
            {
            var treeDaily=Call("scene.dailyHandler.getLocalDaily");
            Check(Status(taskId)==1,"tree task "+taskId);
            string treeSession="";
            foreach(int room in new[]{rootId,rootId+1})
            {
                var beginTree=StartTree();
                JsonObject StartTree()=>Call("createSinglePlayerCopy",new(){["mid"]=room,["rnd"]=123,
                    ["localDailyToken"]=treeDaily["token"].DeepClone(),["localDailyDay"]=treeDaily["day"].DeepClone(),
                    ["localDailySession"]=treeSession,["localDailyCost"]=300});
                treeSession=beginTree["localDailySession"].ToString();
                var settlement=Call("finishSingleCopy",new(){["win"]=true,["rnd"]=0,["star"]=0,["starInfo"]=0,
                    ["localDailySession"]=treeSession,["localDailyNext"]=room==rootId?rootId+1:0});
                var updates=(settlement["__storyEvents"] as JsonArray ?? new JsonArray())
                    .Where(e=>e["route"].ToString()=="onQuestFinish")
                    .SelectMany(e=>e["data"].AsArray()).Where(q=>(int)q["id"]==taskId).ToArray();
                Check(updates.Length==(room==rootId?0:1),"tree push count "+room+" run "+run);
                if(room!=rootId)
                    Check((int)updates[0]["progress"][rootId.ToString()]==run &&
                          (int)updates[0]["status"]==(run<requiredWins?1:2),"tree progress "+taskId+" run "+run);
                Check(Status(taskId)==(room==rootId || run<requiredWins?1:2),"tree room "+room+" run "+run);
            }
            if(run==1) Commit(taskId,false);
            }
            Commit(taskId);
            Commit(taskId,false);
            var treeResult=Call("sweep",new(){["mid"]=rootId,["type"]=1});
            Check(treeResult["give"].AsArray().Count>0 && (int)treeResult["dungeon"]["dailyCount"]==2,"tree sweep");
        }
        Check(game.GetMoney("ticket")==4200,"tree shared attempts");
        game.info["p1"]["atk"]=originalAttack.DeepClone();
        game.SetMoney("ticket",0);
        Console.WriteLine("Tree King OK");
        Start(40010);
        var drops=Call("getDungeonTreasureDrop")["drop"].AsArray();
        Check(drops.Count>0,"empty treasure");
        var pick=new JsonObject {["i"]=drops[0]["dropIndex"].DeepClone()};
        Check(Call("getDungeonTreasureReward",pick)["give"].AsArray().Count==1,"pickup");
        Check(Call("getDungeonTreasureReward",pick)["give"].AsArray().Count==0,"duplicate");
        Finish();
        Draw();
        Check(Status(1201)==2,"nightmare quest");
        Commit(1201);
        Commit(1201,false);
        var sweep=Call("sweep",new(){["mid"]=40010});
        Check((int)sweep["dungeonTreasure"]["1400200"]["remainCnt"]==0,"shared count");
        Call("createSinglePlayerCopy",new(){["mid"]=40020},false);
        Call("sweep",new(){["mid"]=40010},false);
        Check((int)Call("sweep",new(){["mid"]=30040})["dungeon"]["dailyCount"]==2,"elite count");
        Call("sweep",new(){["mid"]=30040},false);
        Call("sweep",new(){["mid"]=30050});
        game.SetMoney("ticket",1000);
        var eliteBuy=new JsonObject{["dungeonId"]=30040,["money"]=1};
        var nightBuy=new JsonObject{["id"]="1400200",["num"]=2};
        var bought=Call("copyBuyCount",eliteBuy);
        Check((int)bought["ticket"]==900 && (int)bought["dungeon"]["dailyCount"]==1,"elite price");
        Call("copyBuyCount",eliteBuy,false);
        Start(30040);
        Finish();
        Check((int)Call("buyDungeonTreasureCnt",nightBuy)["dungeonTreasure"]["1400200"]["remainCnt"]==2,"night buy");
        Check(game.GetMoney("ticket")==500,"balance after batch");
        game=new GameState(path,cfg);
        Enter();
        Check(game.GetMoney("ticket")==500,"reload ticket");
        Start(40020);
        Finish();
        game.AddGiveToBag(new(){["type"]="item",["subType"]=101016001,["count"]=1});
        var eggReward=Call("scene.itemHandler.useItem",new(){["id"]=101016001,["count"]=1});
        string partner=eggReward["give"][0]["data"]["entityId"].ToString();
        var pets=game.info["bag"]["pet"].AsObject();
        var active=pets[partner].AsObject();
        pets.Remove(partner);
        active["fightStatus"]=1;
        game.info["p1"]["equipments"]["pet"]=active;
        game.info["sweepEnergy"]=20;
        var paid=Call("sweep",new(){["mid"]=40010});
        Check((int)paid["dungeonTreasure"]["1400200"]["remainCnt"]==0,"shared paid runs");
        Check(paid["give"].AsArray().Count(x=>x["subType"].ToString()=="exp")==1,"merged exp");
        int Gain(JsonNode rewards,string key)=>(int)rewards.AsArray().Single(x=>x["subType"].ToString()==key)["count"];
        Check(Gain(paid["give"],"petEXP")==Gain(paid["give"],"exp"),"sweep pet exp");
        var savedPet=game.info["p1"]["equipments"]["pet"].DeepClone();
        game=new GameState(path,cfg);
        Enter();
        var loadedPet=game.info["p1"]["equipments"]["pet"];
        Check((int)loadedPet["level"]==(int)savedPet["level"] && (int)loadedPet["petEXP"]==(int)savedPet["petEXP"],"stage pet reload");
        Start(1);
        var clear=Finish();
        Check((int)clear["exp"]>0 && Gain(clear["items"],"petEXP")== (int)clear["exp"],"stage pet exp");
        Call("buyDungeonTreasureCnt",new(){["id"]=1400200,["num"]=3},false);
        Check(game.GetMoney("ticket")==500,"failed purchase");
        Check((int)Call("buyDungeonTreasureCnt",new(){["id"]=1400200})["ticket"]==300,"replay");
        Console.WriteLine("stage purchase and sweep OK");
        void Repeat(int mid,int energy,int cost,int remaining)
        {
            game.info["sweepEnergy"]=energy;
            var before=game.GetMoney("ticket");
            var reply=Call("sweep",new(){["mid"]=mid,["type"]=1});
            int left=mid==40010 ? (int)reply["dungeonTreasure"]["1400200"]["remainCnt"] : 2-(int)reply["dungeon"]["dailyCount"];
            Check(left==remaining && game.GetMoney("ticket")==before-cost && (int)game.info["sweepEnergy"]==Math.Max(0,energy-10),"repeat "+mid+" cost "+cost);
            Check(reply["give"].AsArray().Count>0 && reply["consume"].AsArray().Where(x=>x["subType"].ToString()=="ticket").Sum(x=>(int)x["count"])==cost,"repeat response");
        }
        game.SetMoney("ticket",2000);
        Repeat(30060,0,20,0);
        Repeat(30060,10,100,0);
        Repeat(30060,0,120,0);
        Repeat(40010,0,20,0);
        Repeat(40010,10,200,0);
        Repeat(40010,0,220,0);
        Repeat(40010,5,210,0);
        game.SetMoney("ticket",100);
        game.info["sweepEnergy"]=5;
        Call("sweep",new(){["mid"]=40010,["type"]=1},false);
        Call("sweep",new(){["mid"]=30050,["type"]=0},false);
        Check(game.GetMoney("ticket")==100 && (int)game.info["sweepEnergy"]==5,"failed repeat changed resources");
        Console.WriteLine("repeat prices and insufficient balance OK");
        game.SetMoney("ticket",500);
        ProgressConsistency.RecordWin(game,30780,3,7);
        game.info["sweepEnergy"]=30;
        int[] materials={101002026,101003026,101004026};
        for(int round=0;round<3;round++)
        {
            var previous=materials.Select(game.GetBagItemCount).ToArray();
            var awards=Call("sweep",new(){["mid"]=30780,["type"]=round==2?1:0})["give"].AsArray();
            int total=0;
            for(int i=0;i<3;i++)
            {
                var qty=(int)awards[i]["count"];
                Check(int.Parse(awards[i]["subType"].ToString())==materials[i] && qty>0 &&
                    game.GetBagItemCount(materials[i])==previous[i]+qty,"elite materials");
                total+=qty;
            }
            Check(total==8,"elite total");
            Console.WriteLine(string.Join("/",awards.Take(3).Select(x=>x["count"].ToString())));
        }
        game.info["stageCountDay"]="20000101";
        Start(40010);
        Finish(3);
        Check(Call("getCard")["items"].AsArray().Count==3,"two star preview");
        Enter();
        Call("turnCard",null,false);
        Start(30010);
        Finish(0);
        Call("turnCard",null,false);
        game=new GameState(path,cfg);
        Enter();
        Check(Status(1201)==3 && Status(10)==3 && Status(1001)==2,"reload");
        Console.WriteLine("elite, nightmare, claims and reload OK");
        foreach (int id in new[]{81,1097})
        {
            Check(!(bool)Call("canEnterCopy",new(){["mid"]=id})["canEnter"],"Qilin Cliff gate "+id);
            Call("createSinglePlayerCopy",new(){["mid"]=id,["rnd"]=123},false);
        }
        // 模拟已打完七星殿、尚未进入麒麟崖的旧存档。
        for(int id=10;id<=80;id++) ProgressConsistency.RecordWin(game,id,3,7);
        QuestRecovery.Normalize(game);
        Check(game.Stages.StageParent(1096)==80 && Status(81)==2 && Status(82)==1,"Qilin Cliff quest chain");
        Check(game.Stages.StageParent(1097)==81 && game.Stages.StageParent(81)==81,"Qilin Cliff parent");
        Check((bool)Call("canEnterCopy",new(){["mid"]=81})["canEnter"],"Qilin Cliff unlock");
        var enemies=game.Stages.BuildCopyDrops(81,123);
        Check(enemies.Count(x=>x["subType"].ToString()=="exp" && (int)x["count"]==9079)==48,
            "Qilin Cliff monster drops");
        var bossDrops=game.Stages.BuildCopyDrops(1097,123);
        Check(bossDrops.Any(x=>x["subType"].ToString()=="spirit" && (int)x["count"]==4182165),
            "Qilin Cliff boss drops");
        Check(game.dropCatalog.TryGet(1151,out var boss) && boss.SelectItem(499999)==101006082 &&
            boss.SelectItem(500000)==0,"Qilin Cliff boss material probability");
        Start(81);
        Finish(0);
        Check(!game.Quests.IsDungeonPassed(81),"Qilin Cliff loss");
        Start(1097);
        Finish(1);
        game=new GameState(path,cfg);
        Enter();
        Check(game.Quests.IsDungeonPassed(81) && Status(82)==2,"Qilin Cliff boss reload");
        int cloth=game.GetBagItemCount(101006082);
        Check(Commit(82)["give"].AsArray().Count==7 && game.GetBagItemCount(101006082)==cloth+18,
            "Qilin Cliff quest rewards");
        Commit(82,false);
        Check(game.GetBagItemCount(101006082)==cloth+18,"duplicate Qilin Cliff rewards");
        Console.WriteLine("Qilin Cliff gate, boss and reload OK");
    }
}
