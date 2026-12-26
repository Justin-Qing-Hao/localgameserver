using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 52 条模块响应与兑换
    private void TestModules()
    {
        Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=2001 });
        Enter();
        // 同时覆盖正式路由、旧版别名和失败分支。输出稳定字段，便于迁移前后逐行对照。
        using var baseline = new StreamReader(typeof(StageChecks).Assembly.GetManifestResourceStream("ModuleResponses"));
        string Probe(string action, JsonObject data = null)
        {
            var reply = game.Handle("scene." + action, data ?? new());
            string signature = reply["code"] + " " + (reply["error"] ?? reply["msg"]) + " " +
                string.Join(",", reply.Select(p => p.Key).OrderBy(x => x, StringComparer.Ordinal));
            Check(!signature.Contains("请求失败，未完成本次操作"), "exception " + action);
            string actual = action + " " + signature;
            string expected = baseline.ReadLine();
            Check(expected == actual, $"Expected [{expected}], got [{actual}]");
            Console.WriteLine(actual);
            return signature;
        }
        foreach (string action in new[] {
            "shopHandler.getMall", "shopHandler.getMysteryShop", "shopHandler.buyMysteryShop",
            "shopHandler.buyMall", "shopHandler.batchBuyMall", "shopHandler.buy",
            "characterHandler.getPower", "playerHandler.getAtkPoint", "characterHandler.heartUpgrade",
            "characterHandler.setShowTitle", "characterHandler.setShowFashion", "characterHandler.changeJob",
            "skillHandler.skillUpgrade", "skillHandler.equipSecretSill", "petHandler.soul",
            "petHandler.getPetFightPower", "petHandler.rebirthWithSystem", "petHandler.evolve",
            "petHandler.refinePetElf", "petHandler.studyAoyi", "petHandler.enableSwitch", "animalHandler.restPet",
            "fairyHandler.upgrade", "petHandler.unknown", "characterHandler.putOnEquip",
            "equipHandler.refine", "equipHandler.intensify", "equipHandler.inlayEquip",
            "magicWeaponHandler.inlayRune", "formationHandler.equip", "wingHandler.feathterAdvance",
            "itemHandler.sellObject", "itemHandler.useItem", "questHandler.commitQuest",
            "copyHandler.copyBuyCount", "copyHandler.buyDungeonTreasureCnt", "copyHandler.tutorialComplete",
            "copyHandler.abandonSingleCopy", "copyHandler.getCard", "copyHandler.turnCard",
            "copyHandler.finishSingleCopy", "copyHandler.canEnterCopy", "copyHandler.createSinglePlayerCopy"
        }) Probe(action);
        Check(Probe("equipHandler.equipRecast")==Probe("equipHandler.recast"), "recast alias");
        Check(Probe("titleHandler.activeTitle")==Probe("equipHandler.activateTitle"), "title alias");
        Check(Probe("animalHandler.freePet")==Probe("animalHandler.freeHorse"), "pet alias");
        Probe("shopHandler.buy", new() { ["shopId"]=44001, ["count"]=1 });
        Probe("petHandler.takeOffEquip", new() { ["type"]="petElf", ["petEntityId"]="missing" });
        Probe("copyHandler.sweep", new() { ["mid"]=30010 });
        Check(baseline.ReadLine() == null, "missing module checks");
        Check(game.activeCopy==null, "rejected dungeon started");
        // 卡片兑换按扣除和发放之后的背包计算。模拟某一分类已满，失败应保留仙魄。
        var bag = game.info["bag"].AsObject();
        var shop = game.Config.Server("Shop");
        int Product(int sku) => GameConfigService.Integer(shop[sku.ToString()]["sell_subType"]);
        JsonObject Order(int id) => new() { ["shopId"]=id, ["count"]=1 };
        game.Wallet.Set("fairyMoney", 80);
        int product = Product(8001);
        string capacityKey = GameConfigService.Integer(game.Config.Server("Prop")[product.ToString()]["isConsume"]) == 1
            ? "consumablesBagMax" : "itemBagMax";
        var limit = bag[capacityKey].DeepClone();
        bag[capacityKey] = 0;
        var rejected = game.Shop.TrySpecialPurchase("scene.shopHandler.buy", Order(8001));
        Check(rejected["msg"]?.ToString().Contains("背包空间不足")==true &&
            game.Wallet.Get("fairyMoney")==80 && game.Inventory.Count(product)==0, "card capacity rollback");
        bag[capacityKey] = limit;
        Call("scene.shopHandler.buy", Order(8001));
        Check(game.Wallet.Get("fairyMoney")==40 && game.Inventory.Count(product)==1, "fairy currency exchange");
        game.Inventory.AddItem(101029001, 10);
        Call("scene.shopHandler.buy", Order(8007));
        Call("scene.shopHandler.buy", Order(8007), false);
        Check(game.Inventory.Count(101029001)==0 && game.Inventory.Count(Product(8007))==1, "item exchange");
        game = new GameState(path,cfg);
        Enter();
        Check(game.Wallet.Get("fairyMoney")==40 && game.Inventory.Count(Product(8007))==1, "exchange reload");
        Console.WriteLine("PASS modules");
    }

    // 入档、共享路由与关闭入口
    private void TestRouting()
    {
        Call("connector.roleHandler.createRecord",new(){["index"]=0,["roleId1"]=2001});
        var entered = Enter();
        Console.WriteLine("entry " + string.Join(",", entered.Select(p=>p.Key).OrderBy(x=>x,StringComparer.Ordinal)));
        foreach (var field in new[]{"wardRobe","shop","landform","formation","localSigninMonth","localActivityChallenge",
            "monthCard","petElfLottery","localJump","eliminateAct","localAchievement","petDungeonSetting","localMall"})
            Check(entered[field] != null, "missing entry field " + field);
        void Probe(string route, JsonObject payload = null, int expected = 400, string reason = null)
        {
            var result = game.Handle(route, payload ?? new());
            Console.WriteLine($"{route} {payload} {result["code"]} {result["error"]} {result["msg"]} " +
                string.Join(",",result.Select(p=>p.Key).OrderBy(x=>x,StringComparer.Ordinal)));
            Check((int)result["code"] == expected, route);
            if (reason != null) Check((result["msg"] ?? result["error"])?.ToString().Contains(reason) == true, route + " priority");
        }
        Probe("scene.recordHandler.getLocalBag");
        Probe("scene.activityHandler.calendarSignIn");
        Probe("scene.mailHandler.changeMailStatus");
        Probe("scene.giftHandler.getGift",new(){["giftId"]=-1});
        Probe("scene.characterHandler.putOnEquip",new(){["type"]="wardrobe",["index"]=9});
        Probe("scene.petHandler.putOnEquip",new(){["type"]="petElf",["petEntityId"]="missing"});
        Probe("scene.formationHandler.equip",new(){["entityId"]="missing"});
        Probe("scene.questHandler.commitQuest",new(){["qId"]=990001},reason:"成长之路");
        Probe("scene.questHandler.commitQuest",new(){["qId"]=8800001},reason:"成就");
        Probe("scene.shopHandler.buy",new(){["shopId"]=980999999,["count"]=1},reason:"兑换");
        Probe("scene.shopHandler.buyMall",new(){["shopId"]=24001,["count"]=1});
        Probe("scene.shopHandler.buy",new(){["shopId"]=44001,["count"]=1},reason:"三打白骨精");
        Probe("scene.copyHandler.canEnterCopy",new(){["mid"]=900101},200,"已关闭");
        Probe("scene.demonTowerHandler.endChallenge");
        Probe("scene.arenaHandler.rank");
        Probe("scene.activityHandler.unknown",expected:200);
        Probe("scene.unknownHandler.unknown",expected:200);
        Probe("scene.dailyHandler.getLocalDaily",expected:200);
        Probe("scene.petHandler.getLocalPetTrial");
        game = new GameState(path,cfg);
        Check(Enter()["localMall"] != null, "routing reload");
        Console.WriteLine("PASS routing");
    }
}
