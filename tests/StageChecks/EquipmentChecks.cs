using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 镇妖塔入口保持关闭，灵符仍应能按品质购买、镶嵌和洗练。
    private void TestTower()
    {
        if (!hasSave) PrepareRecord("tower");
        var catalog=Enter()["localMall"].AsObject();
        foreach(string route in new[]{"switchToLayer","startLocalRun","beginChallenge","buyChallengeNum","getReward"})
            Call("scene.demonTowerHandler."+route,null,false);
        Check(!(bool)Call("canEnterCopy",new(){["mid"]=1000801})["canEnter"],"tower blocked");
        Call("createSinglePlayerCopy",new(){["mid"]=1000801},false);
        var runes=game.ClientTable("Rune");
        var listings=catalog.Where(p=>p.Value["sell_type"]?.ToString()=="rune")
            .ToDictionary(p=>p.Value["sell_subType"].ToString(),p=>p.Value);
        Check(listings.Count==runes.Count && runes.Count==51,"all rune listings");
        const string buyRune="scene.shopHandler.buyMall";
        game.SetMoney("ticket",0);
        Call(buyRune,new(){["shopId"]=int.Parse(listings["210010001"]["id"].ToString()),["count"]=1,["money"]=100},false);
        game.SetMoney("ticket",100000);
        string towerRuneId=null;
        foreach(var pair in runes)
        {
            var listing=listings[pair.Key];
            int price=(int)pair.Value["ticket"], before=game.GetMoney("ticket");
            Check(int.Parse(listing["consume_count"].ToString())==price && listing["consume_subType"].ToString()=="ticket","rune price");
            var reply=Call(buyRune,new(){["shopId"]=int.Parse(listing["id"].ToString()),["count"]=1,["money"]=price});
            string runeEntity=reply["give"][0]["entityId"].ToString();
            var stored=game.info["bag"]["rune"][runeEntity];
            Check(stored["id"].ToString()==pair.Key && game.GetMoney("ticket")==before-price,"rune delivery "+pair.Key);
            if(pair.Key=="210010001") towerRuneId=runeEntity;
        }
        game=new GameState(path,cfg);
        Enter();
        Check(game.info["bag"]["rune"][towerRuneId]!=null,"rune persisted");
        Console.WriteLine("Tower closed, 51 rune purchases OK");
        game.AddGiveToBag(new(){["type"]="item",["subType"]=101026006,["count"]=5});
        const string mw="scene.magicWeaponHandler.";
        var preview=Call(mw+"tryResetRuneAttr",new(){["entityId"]=towerRuneId,["type"]=0})["newAttr"];
        Check(JsonNode.DeepEquals(preview,Call(mw+"confirmResetRuneAttr")["rune"]),"wash");
        var weapon=game.info["p1"]["equipments"]["amulet"];
        var socket=new JsonObject{["entityId"]=weapon["entityId"].DeepClone(),["i"]=0,["runeEntityId"]=towerRuneId};
        int RunePower() => game.Power.Refresh().P1;
        int unmounted=RunePower();
        Call(mw+"inlayRune",socket);
        Check(RunePower()>unmounted,"rune power");
        Call(mw+"uninlayRune",socket);
        Check(game.info["bag"]["rune"][towerRuneId]!=null,"return rune");
        Check(RunePower()==unmounted,"rune power removed");
        var low=ExtraEquipmentGrants.Grant(game,"rune",210010016)["entityId"].ToString();
        var high=ExtraEquipmentGrants.Grant(game,"rune",210010017)["entityId"].ToString();
        game.SetMoney("ticket",3000);
        var inherited=Call(mw+"inheritRune",new(){["entityId"]=low,["targetId"]=high})["rune"];
        Check(game.GetMoney("ticket")==1000 && game.info["bag"]["rune"][low]==null &&
            (int)inherited["hit"]+(int)inherited["dodge"] is >=3001 and <=3735,"inherit");
        socket["runeEntityId"]=high;
        Call(mw+"inlayRune",socket);
        JsonNode EquippedRune()=>game.info["p1"]["equipments"]["amulet"]["inlay"]["0"];
        var originalRune=EquippedRune().DeepClone();
        game.AddGiveToBag(new(){["type"]="item",["subType"]=101026012,["count"]=10});
        int marks=game.GetBagItemCount(101026012), tickets=game.GetMoney("ticket");
        var rolled=Call(mw+"tryResetRuneAttr",new(){["entityId"]=high,["type"]=1})["newAttr"];
        Check(JsonNode.DeepEquals(originalRune,EquippedRune()) && game.GetBagItemCount(101026012)==marks-10,"preview and cost");
        Check((int)rolled["hit"]+(int)rolled["dodge"] is >=3001 and <=3735,"advanced range");
        var accepted=Call(mw+"confirmResetRuneAttr");
        Check(JsonNode.DeepEquals(rolled,accepted["rune"]) && JsonNode.DeepEquals(rolled,EquippedRune())
            && game.info["bag"]["rune"][high]==null && game.GetMoney("ticket")==tickets,"confirm in place");
        Call(mw+"confirmResetRuneAttr",null,false);
        int afterWash=RunePower();
        game=new GameState(path,cfg);
        Enter();
        Check(JsonNode.DeepEquals(rolled,EquippedRune()) && RunePower()==afterWash,"equipped wash persisted");
        game.info["vip"]["level"]=8;
        game.info["everyDaySetting"]["runeResetNum"]=0;
        tickets=game.GetMoney("ticket");
        var freeWash=new JsonObject{["entityId"]=high,["type"]=2};
        Check((int)Call(mw+"tryResetRuneAttr",freeWash)["everyDaySetting"]["runeResetNum"]==1,"free wash");
        Call(mw+"tryResetRuneAttr",freeWash,false);
        Check(game.GetMoney("ticket")==tickets && JsonNode.DeepEquals(rolled,EquippedRune()),"keep old without ticket cost");
        Call(mw+"uninlayRune",socket);
        Check(JsonNode.DeepEquals(rolled,game.info["bag"]["rune"][high]),"washed rune returned");
        Console.WriteLine("Tower and rune OK");
    }

    // 器灵进阶
    private void TestSpirit()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        int ScoreSpirit() => (int)Call("scene.characterHandler.getPower")["power"];
        int initial=ScoreSpirit();
        const string prefix="scene.characterHandler.";
        int verifiedStages=0;
        var spirits=game.FeatureTable("WeaponSpirit");
        Check(spirits.ContainsKey("280002007"),"missing red lotus Lv7");
        foreach(int first in new[]{280002001,280001001,280003001})
        {
            string entity="";
            int maxLevel=spirits.Count(x=>x.Value["series"].ToString()==spirits[first.ToString()]["series"].ToString());
            for(int step=0;step<maxLevel;step++)
            {
                int id=first+step;
                var cfgRow=game.FeatureTable("WeaponSpirit")[id.ToString()];
                var req=new JsonObject{["index"]=0,["id"]=step==0?id:id-1};
                int mat=(int)cfgRow["openSubType"], amount=(int)cfgRow["openCount"];
                Call(prefix+"advanceWeaponSpirit",req,false);
                game.AddGiveToBag(new(){["type"]="item",["subType"]=mat,["count"]=amount});
                var response=Call(prefix+"advanceWeaponSpirit",req);
                Check(game.GetBagItemCount(mat)==0 && (int)response["weaponSpirit"]["id"]==id,"stage");
                if(step==0)
                {
                    entity=response["give"][0]["entityId"].ToString();
                    Call(prefix+"putOnEquip",new(){["type"]="weaponSpirit",["entityId"]=entity,["equipEntityId"]=entity,["index"]=0});
                }
                Check(ScoreSpirit()>initial,"spirit power");
                verifiedStages++;
                if(id==280002007)
                    Check(mat==101056010 && (int)response["weaponSpirit"]["skillId"]==9200026 && (int)response["weaponSpirit"]["atk"]==732,"red lotus Lv7");
            }
            Call(prefix+"advanceWeaponSpirit",new(){["id"]=first+maxLevel-1},false);
            Call(prefix+"setShowWeaponSpirit",new(){["index"]=0,["show"]=1});
            var loaded=Enter()["p1"];
            Check((int)loaded["showWeaponSpirit"]==1 && (int)loaded["equipments"]["weaponSpirit"]["id"]==first+maxLevel-1,"reload");
            Call(prefix+"takeOffEquip",new(){["type"]="weaponSpirit",["part"]="weaponSpirit",["entityId"]=entity,["index"]=0});
            Check(ScoreSpirit()==initial,"unequip power");
        }
        Console.WriteLine($"PASS {verifiedStages} stages");
    }

    // 翅膀、羽毛与时装套装
    private void TestWing()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        int PowerWing() => (int)Call("scene.characterHandler.getPower")["power"];
        var testRole=game.info["p1"].AsObject();
        var gear=testRole["equipments"].AsObject();
        int startPower=PowerWing();
        gear["pet"]=new JsonObject { ["fightPower"]=999999, ["atk"]=9999 };
        Check(PowerWing()==startPower,"pet must not affect role");
        gear.Remove("pet");
        var sample=new JsonObject { ["equipments"]=new JsonObject(), ["baoZhu"]=new JsonObject { ["lv"]=25 } };
        int SuitPower() => game.Power.FashionSuit(sample).Sum(p => (int)p.Value * GameConfigService.Integer(game.Config.Server("PowerAttribute")["1"][p.Key], 0));
        sample["equipments"]["fashionWeapon"]=new JsonObject { ["id"]=120701118 };
        Check(SuitPower()==0,"one piece");
        sample["equipments"]["fashionArmor"]=new JsonObject { ["id"]=120702118 };
        int two=SuitPower();
        sample["equipments"]["fashionHelmet"]=new JsonObject { ["id"]=120703118 };
        Check(two>0 && two<189870 && SuitPower()==189870,"suit tiers");
        game.AddGiveToBag(new(){["type"]="item",["subType"]=101030001,["count"]=1});
        var activated=Call("scene.equipSecondHandler.activeWing",new(){["wingId"]=150010001});
        int basePower=PowerWing();
        Check(basePower>startPower,"wing activation");
        string wingEntity=activated["wing1"]["entityId"].ToString();
        Call("scene.equipSecondHandler.equipWing",new(){["entityId"]=wingEntity});
        Check(PowerWing()==basePower,"duplicate wing");
        game.info["bag"]["wing"].AsObject().Remove(wingEntity);
        var feather=new JsonObject{["type"]="feather",["subType"]=160000004,["count"]=1};
        game.AddGiveToBag(feather);
        var featherKey=game.info["bag"]["feather"].AsObject().First().Key;
        var request=new JsonObject{["entityId"]=wingEntity,["i"]=0,["featherEntityId"]=featherKey};
        const string attach="scene.wingHandler.inlay";
        Call(attach,new(){["entityId"]="invalid",["i"]=0,["featherEntityId"]=featherKey},false);
        var result=Call(attach,request);
        int mounted=PowerWing();
        int displayed=(int)result["wing"]["inlay"]["0"]["power"];
        Check(displayed>0 && Math.Abs(displayed-(mounted-basePower))<=1,"feather tooltip");
        Check(result["wing"]["inlay"]["0"]["entityId"].ToString()==featherKey && mounted>basePower,"feather equip");
        Call(attach,request,false);
        var wingEntry=Enter();
        Check(wingEntry["p1"]["equipments"]["wing"]["hit"]==null &&
            int.Parse(wingEntry["p1"]["hit"].ToString())==105,"activation shown once");
        Check((int)wingEntry["p1"]["equipments"]["wing"]["inlay"]["0"]["power"]==displayed,"reload display");
        Check(PowerWing()==mounted,"reload wing");
        var removed=Call("scene.wingHandler.uninlay",new(){["entityId"]=wingEntity,["i"]=0});
        Check((int)removed["feather"]["power"]==displayed,"bag display");
        Check(removed["feather"]["entityId"].ToString()==featherKey && PowerWing()==basePower,"feather removal");
        Console.WriteLine($"wing {startPower} -> {basePower} -> {mounted} -> {PowerWing()}");
        TestWingSkill(wingEntity);
    }

    private void TestWingSkill(string swallow)
    {
        const string select = "scene.characterHandler.setWingSkillInWar";
        const string upgrade = "scene.wingHandler.upgradeWingSkill";
        const int flagId = 150040001, swallowId = 150010001;
        void Seed(int id,int count) => game.AddGiveToBag(new(){["type"]="item",["subType"]=id,["count"]=count});
        void Select(int wingId,int expected)
        {
            var reply = Call(select,new(){["index"]=0,["wingId"]=wingId});
            Check((int)reply["index"]==0 && (int)reply["skillId"]==expected &&
                  (int)game.info["p1"]["wingSkill"]==expected,"wing skill selection");
        }
        void Wear(string entity) => Call("scene.characterHandler.putOnEquip",
            new(){["index"]=0,["type"]="wing",["part"]="wing",["entityId"]=entity});
        void Reload(int wingId,int selected)
        {
            game = new GameState(path,cfg);
            var player = Enter()["p1"];
            Check((int)player["equipments"]["wing"]["id"]==wingId &&
                  (int)player["wingSkill"]==selected,"wing skill reload");
        }

        // 燕之翼只在装备栏。旗之翼留在背包，升至满级技能后换装。
        Select(swallowId,9000101);
        Call(select,new(){["index"]=0,["skillId"]=9000101});
        Seed(101030007,1);
        var flag = Call("scene.equipSecondHandler.activeWing",new(){["wingId"]=flagId})["wing1"]["entityId"].ToString();
        game.info["bag"]["wing"][flag]["level"]=7;
        Seed(101047011,100);
        Seed(101047001,500);
        Select(flagId,9000401);
        for(int level=2;level<=5;level++)
        {
            var updated = Call(upgrade,new(){["wingId"]=flagId});
            Check((int)updated["p1SkillId"]==9000400+level && (int)updated["p2SkillId"]==0,"selected skill upgrade");
        }
        Call(select,new(){["index"]=0,["wingId"]=150070001},false);
        Call(select,new(){["index"]=0,["skillId"]=9000401},false);
        Call(select,new(){["index"]=2,["wingId"]=0},false);
        Call(select,new(){["index"]=0},false);
        Reload(swallowId,9000405);
        Wear(flag);
        Select(flagId,9000405);
        Wear(swallow);
        Reload(swallowId,9000405);
        Select(0,0);
        Reload(swallowId,0);
        Check((int)game.info["p1"]["equipments"]["wing"]["wingSkillId"]==9000101,"default wing skill");
        Console.WriteLine("Wing skill selection, upgrade, swap and fallback OK");
    }

    // 阵旗、阵眼与洗练
    private void TestFormation()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        Enter();
        int Score() => (int)Call("scene.characterHandler.getPower")["power"];
        int baseline=Score();
        var flag=ExtraEquipmentGrants.Create(game,"formationFlag",220010101,"formation-test");
        flag["hpMax"]=200;
        game.info["bag"]["formationFlag"]["formation-test"]=flag;
        Check(Score()==baseline,"bag should not add power");
        var equipped=Call("scene.formationHandler.equip",new(){["entityId"]="formation-test",["pos"]=101});
        int after=Score();
        Check(after>baseline && (int)equipped["power"]==after,"equip power");
        Enter();
        Check(Score()==after,"formation reload");
        Call("scene.formationHandler.unequip",new(){["fid"]=1,["pos"]=101});
        Check(Score()==baseline && game.info["bag"]["formationFlag"]["formation-test"]!=null,"unequip");
        var flags=game.info["bag"]["formationFlag"].AsObject();
        foreach(int id in new[]{220031005,220031006})
            flags[id.ToString()]=new JsonObject{["id"]=id,["entityId"]=id.ToString(),["part"]="formationFlag",["type"]="formationFlag",["count"]=1};
        game.Save();
        var repaired=Enter()["bag"]["formationFlag"];
        Check(repaired["220031005"]["part"].ToString()=="510" && repaired["220031006"]["part"].ToString()=="610","eye migration");
        void Mount(string entity,int slot) => Call("scene.formationHandler.equip",new(){["fid"]=10,["entityId"]=entity,["pos"]=slot});
        Mount("220031005",510);
        Mount("220031006",610);
        int both=Score();
        Enter();
        Check(Score()==both && both>baseline,"eye reload");
        const string wash="scene.formationHandler.formationFlagRest", sure="scene.formationHandler.formationFlagSureRest";
        void CheckWash(string entity,int slot,string key,int material,int cost,int mode)
        {
            var before=game.info["formation"][slot.ToString()].DeepClone();
            var request=new JsonObject{["entityId"]=entity,["index"]=mode,["lock"]=new JsonArray(key)};
            game.AddGiveToBag(new(){["type"]="item",["subType"]=material,["count"]=cost*2});
            int stock=game.GetBagItemCount(material);
            foreach(bool replace in new[]{false,true})
            {
                var proposed=Call(wash,request)["formationFlag"];
                stock-=cost;
                Check(game.GetBagItemCount(material)==stock && JsonNode.DeepEquals(proposed[key],before[key]),"lock/cost");
                Check(JsonNode.DeepEquals(before,game.info["formation"][slot.ToString()]),"premature change");
                var accept=new JsonObject{["entityId"]=entity,["replace"]=replace};
                Call(sure,accept);
                Call(sure,accept,false);
                Check(JsonNode.DeepEquals(replace?proposed:before,game.info["formation"][slot.ToString()]),"wash confirm");
            }
        }
        CheckWash("220031005",510,"atk",101026014,4,1);
        CheckWash("220031006",610,"hpMax",101026004,360,0);
        var soul=ExtraEquipmentGrants.Grant(game,"formationFlag",220030101);
        string soulEntity=soul["entityId"].ToString();
        Call("scene.formationHandler.equip",new(){["fid"]=1,["entityId"]=soulEntity,["pos"]=101});
        CheckWash(soulEntity,101,"hpMax",101026011,10,1);
        Call("scene.formationHandler.unequip",new(){["fid"]=1,["pos"]=101});
        both=Score();
        Enter();
        Check(Score()==both,"wash reload");

        var gift=new JsonObject{["type"]="formationFlag",["subType"]=220021005,["count"]=1};
        game.AddGiveToBag(gift);
        Check(gift["data"]["part"].ToString()=="510","new eye");
        Mount(gift["entityId"].ToString(),510);
        Check(game.info["bag"]["formationFlag"]["220031005"]!=null,"return old eye");
        foreach(int pos in new[]{510,610})Call("scene.formationHandler.unequip",new(){["fid"]=10,["pos"]=pos});
        Check(Score()==baseline,"eye removal");
        Console.WriteLine($"Formation {baseline} -> {after} -> {Score()}");
    }
}
