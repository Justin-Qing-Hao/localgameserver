using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 普通仓库点击整组存取。模拟客户端先取当前档的序号，再使用同一凭据重试。
    private void TestWarehouse()
    {
        const string prefix = "scene.recordHandler.";
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        var entry = Enter();
        var record = entry["bag"]["_localCapacity"]["record"].ToString();
        foreach (int id in new[] { 101002000, 101012001 })
        {
            game.AddGiveToBag(new() { ["type"]="item", ["subType"]=id, ["count"]=7 });
            int total = game.GetBagItemCount(id);
            int Stored(JsonNode bag) => (int?)bag["warehouseItem"]?[id.ToString()]?["count"] ?? 0;
            foreach (bool deposit in new[] { true, false })
            {
                var snapshot = Call(prefix+"getLocalBag", new() { ["localRecord"]=record });
                var capacity = snapshot["localBagCapacity"];
                string route = prefix + (deposit ? "bagToWarehouse" : "warehouseToBag");
                var request = new JsonObject
                {
                    ["localRecord"]=record, ["localOwner"]=capacity["owner"].ToString(),
                    ["localRequest"]=Guid.NewGuid().ToString("N"), ["localSequence"]=(int)capacity["sequence"]+1,
                    ["index"]=0, ["itemId"]=id, ["count"]=total
                };
                int expected = deposit ? total : 0;
                var reply = Call(route, request);
                Check(Stored(reply["bag"])==expected && game.GetBagItemCount(id)==total-expected, route+" 数量错误");
                var retry = Call(route, request);
                Check(Stored(retry["bag"])==expected && (int)retry["localBagCapacity"]["sequence"]==(int)request["localSequence"], route+" 重试重复执行");
                request["localRequest"]=Guid.NewGuid().ToString("N");
                Call(route, request, false);
                game = new GameState(path,cfg);
                Check(Stored(Enter()["bag"])==expected && game.GetBagItemCount(id)==total-expected, route+" 重登数量错误");
            }
        }
    }

    // 在同一角色上连续验证扣料、入包、装备和重载，防止后续操作覆盖前一步的数据。
    private void TestBag()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        void Seed(int id,int n)=>game.AddGiveToBag(new(){["type"]="item",["subType"]=id,["count"]=n});
        const string use="scene.itemHandler.useItem",sell="scene.itemHandler.sellObject";
        {
            const string activate="scene.equipHandler.activeWardRobe";
            var outfit=new JsonObject { ["type"]="wardrobe", ["index"]=0, ["part"]="wardRobeWeapon",
                ["id"]=110301023, ["entityId"]=110301023 };
            const int token=101026005;
            Seed(token,7);
            Call(activate,outfit,false);
            Call("scene.characterHandler.putOnEquip",outfit,false);
            Check(game.GetBagItemCount(token)==7,"failed activation charged");
            Seed(token,9);
            var unlocked=Call(activate,outfit);
            Check((int)unlocked["consume"][0]["count"]==8 && (bool)unlocked["wardRobe"]["110301023"],"activation response");
            Call(activate,outfit,false);
            Check(game.GetBagItemCount(token)==8,"duplicate wardrobe debit");
            Call("scene.characterHandler.putOnEquip",outfit);
            game=new GameState(path,cfg);
            var restored=Enter();
            Check((bool)restored["wardRobe"]["110301023"] && (int)restored["p1"]["equipments"]["wardRobeWeapon"]==110301023,"wardrobe persistence");
            Call("scene.characterHandler.takeOffEquip",outfit);
            outfit["part"]="wardRobeHelmet";
            outfit["id"]=120103001;
            outfit["entityId"]=120103001;
            Call(activate,outfit,false);
            var clothes=game.info["bag"]["fashion"].AsObject();
            clothes["wrtest"]=new JsonObject{["id"]=120103002,["expiredTime"]=1234567890000L};
            Call(activate,outfit,false);
            clothes["wrtest"]["expiredTime"]=-1;
            var free=Call(activate,outfit);
            Check(free["consume"].AsArray().Count==0 && free["wardRobe"].AsObject().Count==2 && clothes.ContainsKey("wrtest"),"permanent fashion");
            clothes.Remove("wrtest");
            TestEntranceEffects();
            Console.WriteLine("Wardrobe OK");
        }
        var props = game.FeatureTable("Prop").Select(x=>x.Value)
            .Where(x=>x["attributeT1"]?.ToString()=="buffSceneId").ToArray();
        Check(props.Length>=34,"missing buff props");
        foreach(var prop in props)
        {
            int itemId=int.Parse(prop["id"].ToString());
            int buffId=int.Parse(prop["attributeV1"].ToString());
            Seed(itemId,1);
            var resultBuff=Call(use,new(){["id"]=itemId,["count"]=1})["give"][0];
            Check(resultBuff["type"].ToString()=="buff" && (int)resultBuff["subType"]==buffId &&
                resultBuff["data"].AsArray().Count(x=>(int)x["buffId"]==buffId)==1 &&
                game.GetBagItemCount(itemId)==0,"buff grant "+itemId);
        }
        game=new GameState(path,cfg);
        var savedBuffs=Enter()["buffs"].AsArray();
        Check(savedBuffs.Count==props.Length && BlessingRewards.Bonus(game,101)==1 &&
            BlessingRewards.Bonus(game,102)==1 && BlessingRewards.Bonus(game,103)==1 &&
            BlessingRewards.ItemBonus(game,103,true)==1,"buff reload and targets");
        long oldEnd=(long)savedBuffs.Single(x=>(int)x["buffId"]==30001)["endTime"];
        Seed(101031001,1);
        var more=Call(use,new(){["id"]=101031001,["count"]=1})["give"][0]["data"].AsArray();
        Check((long)more.Single(x=>(int)x["buffId"]==30001)["endTime"]==oldEnd+1800000,"buff duration");
        foreach(var pair in game.info["__localFlsBlessingsV1"]["entries"].AsObject())
            pair.Value["endTime"]=1L;
        game.Save();
        game=new GameState(path,cfg);
        Check(Enter()["buffs"].AsArray().Count==0 && BlessingRewards.Bonus(game,103)==0,"expired buffs");
        Console.WriteLine("Scene buffs OK "+props.Length);
        foreach(int potionId in new[]{101009001,101009002,101009003,101009004,101009005,
            101009006,101009009,101009010,101009013,101009014})
        {
            Seed(potionId,2);
            var drink=new JsonObject{["index"]=0,["id"]=potionId.ToString(),["count"]=2};
            Call(use,drink,false);
            drink["count"]=1;
            var resultDrink=Call(use,drink);
            Check((int)resultDrink["consume"][0]["subType"]==potionId &&
                (int)resultDrink["consume"][0]["count"]==1 && game.GetBagItemCount(potionId)==1,"potion debit");
            Call(use,drink);
            Call(use,drink,false);
        }
        game=new GameState(path,cfg);
        Enter();
        Check(game.GetBagItemCount(101009014)==0,"potion reload");
        Console.WriteLine("Battle potions OK");
        {
            const string toggle="scene.characterHandler.setShowFashion";
            Call(toggle,new(){["show"]=1,["index"]=0});
            game=new GameState(path,cfg);
            var loadedWild=Enter();
            Check(loadedWild["localMall"]?["3"]?["sell_subType"]?.ToString()=="101001001","local mall");
            Check((int)loadedWild["p1"]["showFashion"]==1,"fashion reload");
            Call(toggle,new(){["show"]=0,["index"]=0});
            Check((int)loadedWild["dungeonTreasure"]["1400100"]["remainCnt"]==2,"initial wild");
            ProgressConsistency.RecordWin(game,48,1,1);
            var gateWild=Call("canEnterCopy",new(){["mid"]=1410101});
            Check(gateWild["canEnter"]?.ToString()!="false","wild gate "+gateWild);
            var wildDrops=Start(1410101)["drops"].AsArray();
            var extra=wildDrops.Where(x=>x["type"]?.ToString()=="item" &&
                int.Parse(x["subType"].ToString()) is >=101045001 and <=101045006).ToArray();
            Check(extra.Length>0 && extra.All(x=>(int)x["count"]==100),"wild monster materials");
            var chestWild=Call("getDungeonTreasureDrop");
            var six=chestWild["drop"].AsArray();
            Check(six.Count==6 && six.All(x=>(int)x["count"]==100) &&
                six.Select(x=>int.Parse(x["subType"].ToString())).SequenceEqual(Enumerable.Range(101045001,6)),"wild six materials");
            Check((int)Call("getDungeonTreasureDrop")["dungeonTreasure"]["1400100"]["remainCnt"]==1,"repeat chest");
            int wildItem=int.Parse(chestWild["drop"][0]["subType"].ToString());
            var priorWild=Enumerable.Range(101045001,6).ToDictionary(id=>id,id=>game.GetBagItemCount(id));
            Call("getDungeonTreasureReward",new(){["i"]=chestWild["drop"][0]["dropIndex"].DeepClone()});
            Call("getDungeonTreasureReward",new(){["i"]=chestWild["drop"][0]["dropIndex"].DeepClone()});
            Check(game.GetBagItemCount(wildItem)==priorWild[wildItem]+100,"wild 100x pickup");
            Finish();
            foreach (var (id,before) in priorWild)
                Check(game.GetBagItemCount(id)==before+100+100*extra.Count(x=>x["subType"].ToString()==id.ToString()),
                    $"wild six 100x settlement {id}");
            Start(1410102);
            Finish(0);
            game.SetMoney("ticket",300);
            Check((int)Call("buyDungeonTreasureCnt",new(){["id"]=1400100,["num"]=1})["dungeonTreasure"]["1400100"]["remainCnt"]==2 && game.GetMoney("ticket")==0,"wild purchase");
            var weaponWild=new JsonObject{["id"]=110701063,["entityId"]="wildTest",["type"]="equipment",["part"]="weapon"};
            var equipsWild=game.info["p1"]["equipments"].AsObject();
            var savedWeapon=equipsWild["weapon"]?.DeepClone();
            equipsWild["weapon"]=weaponWild;
            int initialStock=game.GetBagItemCount(101045001);
            Seed(101045001,1);
            var forgeWild=new JsonObject{["entityId"]="wildTest",["attr"]="atk"};
            var rolledWild=Call("scene.equipHandler.recast",forgeWild);
            Check((int)rolledWild["addValue"]>0 && game.GetBagItemCount(101045001)==initialStock,"recast debit");
            Check((double)rolledWild["equip"]["recast"]["atk"]["add"]>=2,"first recast attack");
            var skillWild=new JsonObject{["entityId"]="wildTest",["index"]=0};
            Call("scene.equipHandler.recastSkill",skillWild,false);
            game.info["p1"]["equipments"]["weapon"]["recast"]["atk"]["level"]=3;
            Check((int)Call("scene.equipHandler.recastSkill",skillWild)["skillId"]==7100100,"skill one");
            game.info["p1"]["equipments"]["weapon"]["recast"]["atk"]["level"]=6;
            Check((int)Call("scene.equipHandler.recastSkill",skillWild)["skillId"]==7100101,"skill two");
            game.info["p1"]["equipments"]["weapon"]=savedWeapon;
            // 北冥入口映射到单人关卡，宝箱只扣一次共享次数，材料按北冥表结算。
            Check(Call("canEnterCopy",new(){["mid"]=1410113})["canEnter"]?.ToString()=="false","北冥前置");
            ProgressConsistency.RecordWin(game,1400111,1,1);
            Start(1410112);
            Finish();
            Check(Call("canEnterCopy",new(){["mid"]=1410113})["canEnter"]?.ToString()!="false","北冥入口");
            Start(1410113);
            var kunItems=Enumerable.Range(101045121,6).ToDictionary(id=>id,id=>game.GetBagItemCount(id));
            var kunChest=Call("getDungeonTreasureDrop")["drop"].AsArray();
            Check(kunChest.Select(x=>(int.Parse(x["subType"].ToString()),(int)x["count"]))
                .SequenceEqual(kunItems.Keys.Select(id=>(id,100))),"北冥宝箱材料");
            Check((int)Call("getDungeonTreasureDrop")["dungeonTreasure"]["1400100"]["remainCnt"]==1,"北冥重复开箱");
            Finish();
            foreach(var (id,before) in kunItems)
                Check(game.GetBagItemCount(id)>=before+100,$"北冥结算 {id}");
            Console.WriteLine("Wild challenge OK");
        }
        const int premium=101012004;
        Seed(premium,5);
        game.StoreSpirit(3000000);
        var bulk=new JsonObject{["type"]="item",["id"]=premium.ToString(),["count"]=2};
        var payout=Call(sell,bulk);
        Check(long.Parse(payout["give"][0]["count"].ToString())==3000000000L && game.SpiritBalance==3003000000L,"bulk payout");
        Call(sell,bulk);
        Call(sell,bulk,false);
        Check(game.GetBagItemCount(premium)==1 && game.SpiritBalance==6003000000L,"bulk retry");
        game.SetMoney("spirit",game.GetMoney("spirit")-123);
        game.Save();
        game=new GameState(path,cfg);
        var rich=Enter();
        Check(game.SpiritBalance==6002999877L && rich["spirit"].ToString()=="6002999877","bulk reload "+game.SpiritBalance+" "+rich["spirit"]);
        game.StoreSpirit(0);
        Console.WriteLine("Bulk spirit OK");
        Seed(101016001,1);
        var petBag=game.info["bag"].AsObject();
        var fullPets=petBag["pet"].AsObject();
        for(int slot=0;slot<500;slot++)
            fullPets["test"+slot]=new JsonObject {["id"]=170211101,["entityId"]="test"+slot};
        Call(use,new(){["id"]=101016001,["count"]=1},false);
        Check(game.GetBagItemCount(101016001)==1,"full bag consumed egg");
        game.info["bag"]["pet"]=new JsonObject();
        var hatch=Call(use,new(){["id"]=101016001,["count"]=1});
        var rabbit=hatch["give"][0]["data"];
        Check((int)rabbit["id"]==170211101 && (int)rabbit["sex"]==1 &&
            hatch["texts"][0].ToString().Contains("玉兔"),"egg result");
        Call(use,new(){["id"]=101016001,["count"]=1},false);
        game=new GameState(path,cfg);
        Enter();
        Check(game.GetBagItemCount(101016001)==0 &&
            game.info["bag"]["pet"][rabbit["entityId"].ToString()]!=null,"egg reload");
        Console.WriteLine("Egg OK");
        string petKey=rabbit["entityId"].ToString();
        JsonObject Pet()=>game.info["bag"]["pet"][petKey].AsObject();
        {
            const string forgePet="scene.equipHandler.";
            string Gear(int id){
                var grant=new JsonObject{["type"]="equipment",["subType"]=id,["count"]=1};
                game.AddGiveToBag(grant);
                return grant["entityId"].ToString();
            }
            string helmet=Gear(111101001);
            var wearPet=new JsonObject{["petEntityId"]=petKey,["type"]="equipment",["entityId"]=helmet,["part"]="armet"};
            int nakedPetPower=(int)Pet()["fightPower"];
            Call("scene.petHandler.putOnEquip",wearPet);
            JsonNode Helm()=>Pet()["equipments"]["armet"];
            int PowerPet()=>(int)Pet()["fightPower"];
            int initialPet=PowerPet();
            game.SetMoney("spirit",1000000);
            Seed(101005101,100);
            Seed(101005001,100);
            var refinePet=new JsonObject{["entityId"]=helmet,["index"]=0};
            int stones=game.GetBagItemCount(101005101)+game.GetBagItemCount(101005001);
            var firstPet=Call(forgePet+"refine",refinePet);
            Check((int)firstPet["equip"]["level"]==1 && PowerPet()>initialPet &&
                game.GetMoney("spirit")==999996 && game.GetBagItemCount(101005101)+game.GetBagItemCount(101005001)==stones-1,"pet refine");
            for(int step=2;step<=12;step++)
                Check((int)Call(forgePet+"refine",refinePet)["level"]==step,"repeat refine "+step);
            int spiritLeft=game.GetMoney("spirit");
            Call(forgePet+"refine",refinePet,false);
            Check(game.GetMoney("spirit")==spiritLeft,"refine cap");
            Seed(101006101,3);
            Call(forgePet+"advance",refinePet);
            Check((int)Helm()["id"]==111101002 && (int)Helm()["level"]==12,"pet advance");
            Seed(101203001,1);
            int withoutGem=PowerPet();
            var socketPet=new JsonObject{["entityId"]=helmet,["i"]=0,["itemId"]=101203001};
            Call(forgePet+"inlay",socketPet);
            Check(PowerPet()>withoutGem,"pet gem");
            var injectPet=new JsonObject{["entityId"]=helmet};
            int gemPower=PowerPet();
            Seed(101006202,1);
            var infused=Call(forgePet+"inject",injectPet);
            Check((int)infused["equip"]["injectLevel"]==1 && game.GetBagItemCount(101006202)==0 &&
                  (int)infused["consume"][0]["count"]==1,"pet injection cost and response");
            Check(PowerPet()>gemPower && PowerPet()==game.Power.PetScore(Pet()),"pet injection power");
            Call(forgePet+"inject",injectPet,false);
            Check((int)Helm()["injectLevel"]==1 && game.GetBagItemCount(101006202)==0,"pet injection shortfall");
            Call(forgePet+"uninlay",socketPet);
            Check(PowerPet()==withoutGem && game.GetBagItemCount(101203001)==1,"pet gem return");
            string soulKey=Gear(111191001);
            var sealPet=new JsonObject{["action"]="seal",["target"]=helmet,["soul"]=soulKey};
            int baseHit=(int)Helm()["hit"];
            Call("scene.petHandler.soul",sealPet);
            int bonusHit=(int)Helm()["hit"]-baseHit;
            Check(bonusHit>0,"pet seal");
            Seed(101026009,3);
            var singlePet=new JsonObject{["entityId"]=helmet,["attr"]="hit"};
            Call(forgePet+"resetAttr",singlePet);
            Call(forgePet+"confirmReset",new(){["entityId"]=helmet,["sure"]=0});
            Check((int)Helm()["hit"]==baseHit+bonusHit && game.GetBagItemCount(101026009)==1,"pet keep");
            var washedPet=Call(forgePet+"reset",new(){["entityId"]=helmet,["type"]=1})["attr"];
            Call(forgePet+"confirmReset",new(){["entityId"]=helmet,["sure"]=1});
            Check((int)Helm()["hit"]==(int)washedPet["hit"] && game.GetBagItemCount(101026009)==0,"pet wash");
            sealPet["action"]="remove";
            Call("scene.petHandler.soul",sealPet);
            Check((int)Helm()["hit"]==(int)washedPet["hit"]-bonusHit,"pet soul removed once");
            game=new GameState(path,cfg);
            Enter();
            Check((int)Helm()["level"]==12 && (int)Helm()["injectLevel"]==1 && PowerPet()==game.Power.PetScore(Pet()),"pet gear reload");
            Call("scene.petHandler.takeOffEquip",wearPet);
            Check(game.info["bag"]["equip"][helmet]!=null && PowerPet()==nakedPetPower,"pet gear return");
            // An advanced helmet retains its original entity id.
            var advancedPet=game.info["bag"]["equip"][helmet].AsObject();
            advancedPet["id"]=111101006;
            advancedPet["level"]=0;
            advancedPet["hit"]=868;
            advancedPet["lucky"]=804;
            advancedPet["reHP"]=26;
            Call("scene.petHandler.putOnEquip",wearPet);
            Call(forgePet+"refine",refinePet);
            var helmStats = game.Power.EquipmentAttributes(Helm().AsObject());
            Check(helmStats["hit"]==910 && helmStats["lucky"]==846 && helmStats["reHP"]==27,"advanced helmet bonuses");
            Seed(101028003,1);
            Call(forgePet+"upgradeHoleQuality",new(){["entityId"]=helmet,["i"]=0});
            Check((int)Helm()["gemHole"]["0"]==6,"pet gem hole upgrade");
            game.SetMoney("ticket",1500);
            Call(forgePet+"advanceWithTicket",refinePet);
            Check((int)Helm()["id"]==111101007 && game.GetMoney("ticket")==0,"pet ticket advance");
            Call("scene.petHandler.takeOffEquip",wearPet);
            Console.WriteLine("Pet equipment OK");
        }
        JsonObject Feed(int item)=>Call(use,new(){["id"]=item,["entityId"]=petKey,["targetType"]="pet"});
        Check((int)rabbit["physicalProgress"]["level"]==0 && (int)rabbit["physical"]>0,"new pet talents");
        Pet()["physicalProgress"]=new JsonObject();
        game.info["p1"]["level"]=60;
        foreach(int food in new[]{101707001,101707002,101707003,101707004,101707005,101707006})
        {
            Seed(food,1);
            Pet()["level"]=1;
            Pet()["petEXP"]=0;
            Feed(food);
            Check((int)Pet()["level"]>1 && game.GetBagItemCount(food)==0,"feed "+food);
            Check((int)Pet()["fightPower"]>(int)rabbit["fightPower"] &&
                (int)Pet()["hpMax"]>(int)rabbit["hpMax"],"feed growth");
        }
        game=new GameState(path,cfg);
        Enter();
        Check((int)Pet()["physicalProgress"]["level"]==0,"old pet repair");
        Seed(101711002,6);
        while((int)Pet()["physicalProgress"]["level"]==0 && game.GetBagItemCount(101711002)>0)Feed(101711002);
        Check((int)Pet()["physicalProgress"]["level"]==1,"train level");
        foreach(int item in new[]{101711001,101711003,101711004,101708001,101709001,101709002,101709003,101709004})
        {
            Seed(item,1);
            Feed(item);
            Check(game.GetBagItemCount(item)==0 && (int)Pet()["physical"]>1,"train/reset "+item);
        }
        const string handler="scene.petHandler.";
        for(int fruitId=101710001;fruitId<=101710005;fruitId++)
        {
            Seed(fruitId,1);
            var preview=Call(handler+"tryResetPetAttr",new(){["id"]=fruitId,["entityId"]=petKey});
            Call(handler+"confirmResetPetAttr");
            foreach(var change in preview["newAttrs"].AsArray())
                Check((int)Pet()[change["attr"].ToString()]==(int)change["val"],"confirm");
            Call(handler+"confirmResetPetAttr",null,false);
        }
        Seed(101704001,1);
        Seed(101704002,1);
        Call(handler+"studyPassivitySkill",new(){["entityId"]=petKey,["skillId"]=0});
        string learned=Pet()["skill"]["passivity"].AsObject().Single().Key;
        Call(handler+"removePassivitySkill",new(){["entityId"]=petKey,["skillId"]=int.Parse(learned)});
        Check(Pet()["skill"]["passivity"].AsObject().Count==0 && game.GetBagItemCount(101704001)==0 &&
            game.GetBagItemCount(101704002)==0,"potential");
        Seed(101707003,3);
        Pet()["level"]=1;
        Pet()["petEXP"]=0;
        game.info["p1"]["level"]=2;
        var batch=Call(use,new(){["id"]=101707003,["entityId"]=petKey,["count"]=3});
        Check((int)batch["consume"][0]["count"]==1 && game.GetBagItemCount(101707003)==2 &&
            (int)Pet()["level"]==2,"stop feeding at cap");
        Call(use,new(){["id"]=101707003,["entityId"]=petKey},false);
        Check(game.GetBagItemCount(101707003)==2,"max level debit");
        Console.WriteLine("Pet care OK");
        var testPet=Pet().DeepClone().AsObject();
        testPet["level"]=1;
        testPet["petEXP"]=0;
        foreach(var field in new[]{"hpQualification","atkQualification","defQualification","reHpQualification"})
            testPet[field]=960;
        var owner=game.info["p1"].AsObject();
        owner["equipments"]["pet"]=testPet;
        var stageGive=new JsonArray(new JsonObject{["type"]="coin",["subType"]="exp",["count"]=110});
        game.Pets.ShareStageExperience(stageGive);
        var updated=stageGive[1]["pet"];
        Check((int)updated["level"]==2 && (int)updated["hpMax"]==(int)rabbit["hpMax"]+540 &&
            (int)updated["atk"]==(int)rabbit["atk"]+18 && (int)updated["phyDef"]==(int)rabbit["phyDef"]+3 &&
            (int)updated["reHP"]==(int)rabbit["reHP"]+1 &&
            (int)updated["fightPower"]==(int)rabbit["fightPower"]+1056,"stage growth");
        owner["equipments"].AsObject().Remove("pet");
        var beast=Pet();
        beast["id"]=171031201;
        beast["level"]=60;
        beast["physicalProgress"]["level"]=3;
        beast["skill"]["pet"]=new JsonObject{["4109120"]=4};
        beast["skill"]["passivity"]=new JsonObject{["8200110"]=1};
        JsonObject ActionPet(string action,bool ok=true)=>Call(handler+action,new(){
            ["entityId"]=petKey,["petId"]=171031201,["skillId"]=8200110,["id"]=64},ok);
        var firstPower=ActionPet("getPetFightPower");
        Seed(101704003,1);
        var upgradedPet=ActionPet("upgradePassivitySkill")["pet"];
        Check((int)upgradedPet["atk"]>(int)firstPower["pet"]["atk"] &&
            (int)upgradedPet["fightPower"]>(int)firstPower["fightPower"] &&
            (int)ActionPet("getPetFightPower")["fightPower"]==(int)upgradedPet["fightPower"],"passive power");
        ActionPet("enableSwitch",false);
        Seed(101702001,2);
        ActionPet("enableSwitch");
        ActionPet("enableSwitch",false);
        Check(game.GetBagItemCount(101702001)==1,"mount charge");
        ActionPet("evolve",false);
        Seed(101712012,1);
        ActionPet("evolve");
        game=new GameState(path,cfg);
        Enter();
        Check((int)Pet()["id"]==171031301 && (int)Pet()["switchAble"]==1 &&
            (int)Pet()["skill"]["pet"]["4109130"]==4 && game.GetBagItemCount(101712012)==0,"evolve reload");
        Console.WriteLine("Passive, mount and evolution OK");
        var tiger=Pet();
        tiger["id"]=170631301;
        tiger["quality"]=3;
        tiger["sex"]=2;
        tiger["level"]=100;
        var elfBag=game.info["bag"]["pet"].Parent["petElf"].AsObject();
        elfBag["butterfly"]=new JsonObject{["type"]="petElf",["part"]="petElf",["entityId"]="butterfly",
            ["id"]=240010801,["level"]=0,["exp"]=0,["quality"]=1};
        JsonObject Wear(string action,bool ok=true)=>Call(handler+action,new(){["type"]="petElf",
            ["petEntityId"]=petKey,["entityId"]="butterfly",["part"]="petElf"},ok);
        Wear("putOnEquip",false);
        JsonObject Pair(bool ok=true)=>Call(handler+"rebirthWithSystem",new(){["petEntityId"]=petKey,
            ["recommendId"]=Pet()["id"]+"_2_"+((int)Pet()["quality"]==4?3:(int)Pet()["quality"])+"_1_0"},ok);
        Pair(false);
        Seed(101705003,999);
        foreach(int materialId in new[]{101705004,101705007,101705009})Seed(materialId,1);
        Pair();
        Check((int)Pet()["quality"]==4 && game.GetBagItemCount(101705004)==0,"four star");
        var panel = new JsonObject {
            ["hpMax"]=4331, ["reHP"]=7, ["atk"]=139, ["phyDef"]=26, ["mpMax"]=1000,
            ["lucky"]=2950, ["guardian"]=2950,
            ["equipments"]=new JsonObject { ["petElf"]=new JsonObject { ["toughness"]=213 } }
        };
        Check(game.Power.PetScore(panel)==38651,"pet panel weighted power");
        int fourBase=(int)Pet()["fightPower"];
        Wear("putOnEquip");
        Check((int)Pet()["fightPower"]==fourBase+852,"four star butterfly power");
        string[] talents={"physical","bone","capacity"};
        foreach(string attr in talents)
            Pet()[attr+"Progress"]=new JsonObject{["level"]=3,["exp"]=0};
        void ExpectTrainingCap(int item)
        {
            int stock=game.GetBagItemCount(item);
            Call(use,new(){["id"]=item,["entityId"]=petKey,["targetType"]="pet"},false);
            Check(stock>0 && game.GetBagItemCount(item)==stock,"training cap debit");
        }
        Seed(101711002,4);
        ExpectTrainingCap(101711002);
        Pair();
        Feed(101711002);
        int fiveExp=(int)Pet()["physicalProgress"]["exp"];
        Check((int)Pet()["quality"]==5 && fiveExp is 10 or 20,"five star training unlocked");
        Pair();
        Pair(false);
        Check((int)Pet()["quality"]==6 && (int)Pet()["physicalProgress"]["exp"]==fiveExp,"six star keeps training");
        var sixConfig=game.ClientTable("Pet")[Pet()["id"].ToString()];
        for(int fruitId=101710001;fruitId<=101710005;fruitId++)
        {
            Seed(fruitId,1);
            var roll=Call(handler+"tryResetPetAttr",new(){["id"]=fruitId,["entityId"]=petKey});
            Call(handler+"confirmResetPetAttr");
            foreach(var change in roll["newAttrs"].AsArray())
            {
                var key=change["attr"].ToString();
                if(!key.EndsWith("Qualification")) continue;
                var range=sixConfig[key].ToString().Split(';').Select(int.Parse).ToArray();
                int value=(int)change["val"];
                Check(value>=range[0] && value<=range[1] && value==(int)Pet()[key],"six star roll "+key);
            }
        }
        foreach(var (attr,item) in talents.Zip(new[]{101711002,101711003,101711004}))
        {
            Seed(item,3);
            int initial=(int)Pet()[attr];
            Pet()[attr+"Progress"]["exp"]=290;
            Feed(item);
            Check((int)Pet()[attr+"Progress"]["level"]==4 && (int)Pet()[attr]==initial+1,"train +4");
            Pet()[attr+"Progress"]["exp"]=440;
            Seed(101711001,2);
            Feed(attr=="capacity"?101711001:item);
            Check((int)Pet()[attr+"Progress"]["level"]==5 && (int)Pet()[attr]==initial+2,"train +5");
            ExpectTrainingCap(item);
        }
        ExpectTrainingCap(101711001);
        game=new GameState(path,cfg);
        Enter();
        Check(talents.All(attr=>(int)Pet()[attr+"Progress"]["level"]==5),"training reload");
        Console.WriteLine("Pet star training OK");
        Seed(101722001,2);
        Call(handler+"refinePetElf",new(){["petEntityId"]=petKey,["petElfEntityId"]="butterfly",["itemId"]=101722001});
        int beforeStone=(int)Pet()["fightPower"];
        Seed(101722003,1);
        var grown=Call(handler+"refinePetElf",new(){["petEntityId"]=petKey,["petElfEntityId"]="butterfly",["itemId"]=101722003});
        int elfLevel=(int)grown["petElf"]["level"];
        int afterStone=(int)grown["pet"]["fightPower"];
        Check(game.GetBagItemCount(101722003)==0 && elfLevel>0 && afterStone==beforeStone+16*74*elfLevel,"stone growth power");
        game=new GameState(path,cfg);
        Enter();
        Check((int)Pet()["fightPower"]==afterStone,"equipped power reload");
        Wear("takeOffEquip");
        Check((int)Pet()["fightPower"]==beforeStone-3408,"unequip power");
        var butterfly=game.info["bag"]["petElf"]["butterfly"];
        Check((int)butterfly["exp"]>0,"elf exp");
        butterfly["level"]=5;
        Seed(101720002,2);
        var elfReq=new JsonObject{["petElfEntityId"]="butterfly"};
        Call(handler+"advancePetElf",elfReq);
        Check((int)butterfly["id"]==240010802,"advance");
        Seed(101723001,10);
        Call(handler+"rebirthPetElf",elfReq);
        Check((int)butterfly["id"]==240010801,"rebirth");
        Call(handler+"freePetElf",elfReq);
        game=new GameState(path,cfg);
        Enter();
        Check((int)Pet()["quality"]==6 && game.info["bag"]["petElf"]["butterfly"]==null,"pet reload");
        Console.WriteLine("Pet stars and elf OK");
        Seed(101098001,6);
        Seed(101015004,2);
        var potionRole=game.info["p1"].AsObject();
        potionRole["level"]=40;
        potionRole["exp"]=0;
        int potionXp=int.Parse(game.FeatureTable("EXP")["40"]["item_101015004"].ToString());
        var potion=Call(use,new(){["id"]="101015004",["count"]=1,["index"]=0});
        Check((int)potion["give"][0]["count"]==potionXp && game.GetBagItemCount(101015004)==1,"potion grant");
        int potionLevel=(int)potionRole["level"], remainingXp=(int)potionRole["exp"];
        Check(potionLevel>40 || remainingXp==potionXp,"potion xp");
        game=new GameState(path,cfg);
        Enter();
        Check((int)game.info["p1"]["level"]==potionLevel && (int)game.info["p1"]["exp"]==remainingXp,"potion reload");
        game.info["p1"]["exp"]=(int)game.info["p1"]["expMax"]-1;
        Call(use,new(){["id"]=101015004,["count"]=1});
        Check((int)game.info["p1"]["level"]>potionLevel && game.GetBagItemCount(101015004)==0,"potion level up");
        Seed(101037001,5);
        game.info["sweepEnergy"]=0;
        var crystal=Call(use,new(){["id"]=101037001,["count"]=0,["index"]=0});
        Check((int)crystal["give"][0]["count"]==10 && (int)game.info["sweepEnergy"]==10 && game.GetBagItemCount(101037001)==4,"panel crystal");
        Call(use,new(){["id"]=101037001,["count"]=3});
        Call(use,new(){["id"]=101037001,["count"]=2},false);
        game=new GameState(path,cfg);
        Enter();
        Check((int)game.info["sweepEnergy"]==40 && game.GetBagItemCount(101037001)==1,"crystal reload");
        var box=Call(use,new(){["id"]="101098001",["count"]=5});
        Check(box["give"].AsArray().Sum(x=>(int)x["count"])==5&&game.GetBagItemCount(101098001)==1,"weight");
        Call(use,new(){["id"]=101098001,["count"]=2},false);
        Seed(101101001,3);
        Call(use,new(){["id"]=101101001,["userChoose"]=-1},false);
        int old=game.GetBagItemCount(101201003);
        Call(use,new(){["id"]=101101001,["count"]=2,["userChoose"]=0});
        Check(game.GetBagItemCount(101201003)==old+2&&game.GetBagItemCount(101101001)==1,"choice");
        Seed(101012001,4);
        int money=game.GetMoney("spirit");
        int price=(int)game.FeatureTable("Prop")["101012001"]["price"];
        Call(sell,new(){["type"]="item",["id"]="101012001",["count"]=2});
        Check(game.GetMoney("spirit")==money+2*price&&game.GetBagItemCount(101012001)==2,"sale");
        Call(sell,new(){["type"]="item",["id"]="101012001",["count"]=3},false);
        Call(use,new(){["id"]=101012001,["count"]=2});
        Check(game.GetMoney("spirit")==money+2*price+4000,"potion");
        Enter();
        Check(game.GetBagItemCount(101101001)==1&&game.GetBagItemCount(101201003)==old+2,"reload");
        Console.WriteLine("Bag checks passed");
    }
}
