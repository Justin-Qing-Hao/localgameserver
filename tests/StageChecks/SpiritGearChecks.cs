using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private void TestSpiritGear()
    {
        PrepareRecord("forge");
        Enter();
        const string role = "scene.characterHandler.", make = "scene.itemHandler.compose";
        const string wash = "scene.equipHandler.", part = "armor_1";
        JsonObject Gear() => game.info["p1"]["equipments"].AsObject();
        int Power() => (int)Call(role+"getPower")["p1"];
        void CheckPower(JsonObject reply, int expected, string action)
        {
            Check((int)reply["power"]==expected && (int)reply["fightPower"]==expected &&
                (int)game.info["power"]==expected && Power()==expected, action+"战力同步");
        }
        for (int recipe = 6001; recipe <= 6024; recipe++)
        {
            var row = game.Config.Game("Compose")[recipe.ToString()];
            string id = row["targetId"].ToString();
            Check(game.Config.Server("Equipment")[id]["quality"].ToString()=="10" &&
                game.Config.Server("EquReset")[id]!=null, "配方关联 " + recipe);
        }
        // 玄铸台缺料弹窗走普通商店，先复现缺 57 个樵青枝的订单，再验证全部材料能用于打造。
        void Buy(int shop, int item, int count, int price)
        {
            int before = game.Inventory.Count(item), tickets = game.GetMoney("ticket");
            var result = Call("scene.shopHandler.buy", new() { ["shopId"]=shop, ["count"]=count });
            var cost = result["consume"][0];
            var give = result["give"][0];
            Check(cost["subType"].ToString()=="ticket" && (int)cost["count"]==price*count &&
                game.GetMoney("ticket")==tickets-price*count, "材料扣券 " + shop);
            Check(give["type"].ToString()=="item" && (int)give["subType"]==item && (int)give["count"]==count &&
                game.Inventory.Count(item)==before+count, "材料到账 " + shop);
        }
        game.SetMoney("ticket",170);
        Call("scene.shopHandler.buy", new(){["shopId"]=99782, ["count"]=57}, false);
        Check(game.GetMoney("ticket")==170 && game.Inventory.Count(101002028)==0, "点券不足不扣券不发货");
        game.SetMoney("ticket",171);
        Buy(99782,101002028,57,3);
        game = new GameState(path,cfg);
        Enter();
        Check(game.GetMoney("ticket")==0 && game.Inventory.Count(101002028)==57, "玄虚材料重登入账");
        game.SetMoney("ticket",3000);
        Buy(99782,101002028,177,3);
        Buy(99783,101003028,1,3);
        Buy(99784,101004028,351,3);
        Call(make, new() { ["composeId"]=6001 }, false);
        Check(game.Inventory.Count(101002028)==234,"缺第三种材料不扣费");
        Buy(99682,101006082,33,16);
        Buy(99683,101006083,1,16);
        Buy(99684,101006084,1,16);
        Call(make, new() { ["composeId"]=6004 }, false);
        var crafted = Call(make, new() { ["composeId"]=6001 });
        string entity = crafted["give"][0]["entityId"].ToString();
        var data = crafted["give"][0]["data"];
        Check((int)data["hpMax"] is >=576 and <=1007 && (int)data["phyDef"] is >=11 and <=17 &&
            JsonNode.DeepEquals(data,game.info["bag"]["equip"][entity]),"打造属性和背包实体同步");
        Check(game.Inventory.Count(101002028)==26 && game.Inventory.Count(101004028)==39 &&
            game.Inventory.Count(101006082)==5 && crafted["consume"].AsArray().Count==3,"三种打造材料");
        var put = new JsonObject { ["entityId"]=entity, ["index"]=0, ["type"]="equipment" };
        int baseline = Power();
        int gearPower = (int)data["hpMax"] + 40*(int)data["phyDef"] + 4*(int)data["hit"] +
            6*(int)data["critical"] + 4*(int)data["toughness"];
        CheckPower(Call(role+"putOnEquip",put),baseline+gearPower,"玄虚穿戴");
        Check(Gear()[part]["id"].ToString()=="113001001","灵装属性");
        Call(role+"setShowNewEquip",new(){["index"]=0,["show"]=1});
        int baseGear = Power();
        game.Inventory.AddItem(101005301, 200);
        var strength = new JsonObject { ["index"]=0, ["part"]=part, ["itemId"]=101005301, ["count"]=31 };
        game.Wallet.SetSpirit(0);
        Call(role+"strengthPart",strength,false);
        game.Wallet.SetSpirit(6000000000L);
        Call(role+"strengthPart",new(){["part"]=part,["count"]=1,["itemId"]=101005302},false);
        Call(wash+"refine",put,false);
        Check(game.Inventory.Count(101005301)==200,"强化失败不扣料");
        var result = Call(role+"strengthPart",strength);
        CheckPower(result,baseGear+503+8*40+42*(4+6+4),"部位强化");
        Check((int)result["strengthPart"][part]["lv"]==1 && (int)result["strengthPart"][part]["exp"]==10 &&
            game.Wallet.Spirit==6000000000L-30*1187401-1256193 && Power()>baseGear,"跨级价格与属性");
        int enhanced = Power();
        game.Inventory.AddItem(101213001,10);
        var orb = new JsonObject { ["index"]=0, ["part"]=part, ["itemId"]=101213001, ["isDown"]=0 };
        CheckPower(Call(role+"equOrvPart",orb),enhanced+350+7*40+70*(6+4),"红灵玉");
        Call(role+"equOrvPart",orb,false);
        int inlaid = Power();
        Check(inlaid>enhanced && game.Inventory.Count(101213001)==9,"灵玉镶嵌");
        var gem = orb.DeepClone().AsObject();
        gem["count"]=9; gem["orvPart"]="orvRed";
        CheckPower(Call(role+"strengthPart",gem),enhanced+525+11*40+105*(6+4),"灵玉强化");
        int upgraded = Power();
        Check(upgraded>inlaid && game.Inventory.Count(101213001)==0,"灵玉强化");
        orb["isDown"]=1;
        Call(role+"equOrvPart",orb);
        Call(role+"equOrvPart",orb,false);
        Check(Power()==enhanced && game.Inventory.Count(101213001)==1,"卸玉返还");
        orb["isDown"]=0;
        Call(role+"equOrvPart",orb);
        Check(Power()==upgraded,"卸玉保留等级");
        CheckPower(Call(role+"takeOffEquip",new(){["part"]=part,["index"]=0}),baseline,"空槽不计属性");
        CheckPower(Call(role+"putOnEquip",put),upgraded,"重新穿戴");
        game = new GameState(path,cfg);
        var entry = Enter()["p1"]["equipments"];
        Check(Power()==upgraded && (int)entry["showNewEquip"]==1 &&
            (int)entry["strengthPart"][part]["orvRed"]["lv"]==1,"重进存档");
        var preview = Call(wash+"reset",put);
        Check(preview["consume"].AsArray().Count==3 && game.Inventory.Count(101006082)==0,"材料洗练");
        CheckPower(Call(wash+"confirmReset",new(){["entityId"]=entity,["sure"]=0}),upgraded,"放弃洗练");
        game.Inventory.AddItem(101026008,10);
        var old = Gear()[part]["hpMax"].ToString();
        var single = Call(wash+"resetAttr",new(){["entityId"]=entity,["attr"]="hpMax"});
        Check(Gear()[part]["hpMax"].ToString()==old && Power()==upgraded,"单条预览");
        int washed = upgraded + (int)single["attr"]["hpMax"] - int.Parse(old);
        CheckPower(Call(wash+"confirmReset",new(){["entityId"]=entity,["sure"]=1}),washed,"确认洗练");
        Check(Gear()[part]["hpMax"].ToString()==single["attr"]["hpMax"].ToString(),"替换洗练");
        game.Inventory.AddItem(101214001,1);
        game.Inventory.AddItem(101215001,1);
        orb["itemId"]=101214001;
        int twoOrbs = washed+35*12+70*6+70*6+2*180;
        CheckPower(Call(role+"equOrvPart",orb),twoOrbs,"黄灵玉");
        orb["itemId"]=101215001;
        int threeOrbs = twoOrbs+175*2+70*4+70*4+360;
        CheckPower(Call(role+"equOrvPart",orb),threeOrbs,"蓝灵玉");
        game = new GameState(path,cfg);
        Check((int)Enter()["p1"]["fightPower"]==threeOrbs && Power()==threeOrbs,"三玉和洗练重登");
        strength["count"]=150;
        Call(role+"strengthPart",strength,false);
        strength["count"]=149;
        Call(role+"strengthPart",strength);
        Check((int)Gear()["strengthPart"][part]["lv"]==6 && game.Inventory.Count(101005301)==20,"满级上限");

        // 同一件装备换给第二角色时，主角的部位等级与灵玉不能一起搬过去。
        CheckPower(Call(role+"takeOffEquip",new(){["part"]=part,["index"]=0}),baseline,"卸下满级灵装");
        game.info["p2"]=new JsonObject { ["charId"]=2001, ["level"]=1, ["equipments"]=new JsonObject() };
        int second=(int)Call(role+"getPower")["p2"];
        put["index"]=1;
        var equipped=Call(role+"putOnEquip",put);
        int secondWorn=second+gearPower+washed-upgraded;
        Check((int)equipped["power"]==baseline && (int)equipped["fightPower"]==secondWorn,"第二角色独立穿戴");
        game.Inventory.AddItem(101213001,1);
        orb["itemId"]=101213001;
        orb["index"]=1;
        var socketed=Call(role+"equOrvPart",orb);
        Check((int)socketed["power"]==baseline && (int)socketed["fightPower"]==secondWorn+1330 &&
            (int)Call(role+"getPower")["p2"]==secondWorn+1330,"第二角色独立蕴玉");
    }
}
