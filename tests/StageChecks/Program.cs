using System.Text.Json.Nodes;

internal static partial class StageChecks
{
    static void Check(bool ok, string text)
    {
        if (!ok) throw new Exception(text);
    }

    static void Main(string[] args)
    {
        var root = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, ".."));
        var dir = Directory.CreateDirectory(Path.Combine(AppContext.BaseDirectory, Guid.NewGuid().ToString("N")));
        var path = Path.Combine(dir.FullName, "savegame.json");
        var cfg = Path.Combine(root,"config");
        bool soulFixture = args is ["--soul"];
        bool fresh = soulFixture || args.Any(arg => arg is "--power" or "--modules" or "--services" or "--routing" or "--mall" or "--fairy" or "--titles" or "--spirit" or "--wing" or "--bag" or "--formation");
        if (args.Length > 0 && !fresh) SaveFixture.Copy(args[0], path);
        var game = new GameState(path, cfg);
        JsonObject Call(string route, JsonObject data = null, bool success = true)
        {
            var reply = game.Handle(route.Contains('.') ? route : "scene.copyHandler." + route, data ?? new());
            Check(((int)reply["code"] == 200) == success, route + " " + reply["code"] + " " + reply["error"] + reply["msg"]);
            return reply;
        }
        JsonObject Enter() => Call("connector.entryHandler.entry",new(){["index"]=0})["info"].AsObject();
        JsonObject Start(int mid) => Call("createSinglePlayerCopy",new(){["mid"]=mid,["rnd"]=123});
        JsonObject Finish(int bits=7) => Call("finishSingleCopy",new(){["win"]=bits>0,["starInfo"]=bits,["star"]=System.Numerics.BitOperations.PopCount((uint)bits),["rnd"]=0});
        JsonObject Commit(int id, bool ok=true) => Call("scene.questHandler.commitQuest",new(){["qId"]=id},ok);
        int Status(int id) => (int?)game.info["task"]["quest"].AsArray().FirstOrDefault(q=>(int)q["id"]==id)?["status"] ?? -1;
        void Draw()
        {
            var items=Call("getCard")["items"].AsArray().Select(i=>(int)i).ToArray();
            Check(items.Length>0,"no card preview");
            var before=items.Distinct().ToDictionary(x=>x,game.GetBagItemCount);
            var reward=Call("turnCard");
            int item=int.Parse(reward["give"][0]["subType"].ToString());
            Check(before.ContainsKey(item) && game.GetBagItemCount(item)==before[item]+1,"draw not delivered");
            Call("turnCard",null,false);
        }


        if (args.Contains("--power"))
        {
            Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=2001 });
            Enter();
            CheckPower(game);
            return;
        }
        if (args.Contains("--modules"))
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
            return;
        }
        if (args.Contains("--services"))
        {
            Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=2001 });
            Enter();
            var config = game.Config;
            var mall = config.Game("Mall");
            Check(ReferenceEquals(mall, config.Game("Mall")), "table cache");
            Check(!ReferenceEquals(mall, config.Mall) && !ReferenceEquals(config.Mall["3"], mall["3"]), "catalog alias");
            config.Mall["3"]["name"] = "temporary";
            Check(mall["3"]["name"].ToString() != "temporary" &&
                new GameConfigService(cfg).Mall["3"]["name"].ToString() != "temporary", "catalog leaked");

            string configTest = Directory.CreateDirectory(Path.Combine(dir.FullName, "tables")).FullName;
            void WriteTable(string subdir, int number)
            {
                var folder = Directory.CreateDirectory(Path.Combine(configTest, subdir));
                File.WriteAllText(Path.Combine(folder.FullName, "Test.json"), new JsonObject{["v"]=number}.ToJsonString());
            }
            WriteTable("", 1);
            WriteTable("game-config", 2);
            WriteTable(ConfigFiles.ClientFolder, 3);
            var test = new GameConfigService(configTest);
            Check((int)test.Server("Test")["v"] == 1 && (int)test.Game("Test")["v"] == 2 &&
                (int)test.Client("Test")["v"] == 3, "table priority");

            const int id = 101012001;
            var inventory = game.Inventory;
            var items = game.info["bag"]["item"].AsObject();
            items["old"] = new JsonObject { ["id"]=id, ["count"]=3 };
            inventory.AddItem(id, 4);
            var snapshot = items.DeepClone();
            try { inventory.Consume(id, 8); throw new Exception("insufficient items accepted"); }
            catch (InvalidOperationException) { Check(JsonNode.DeepEquals(items, snapshot), "partial debit"); }
            inventory.Consume(id, 5);
            Check(inventory.Count(id)==2 && !items.ContainsKey("old"), "multiple stacks");
            var product = new JsonObject
            {
                ["sell_type"]="item", ["sell_subType"]=id, ["sell_count"]="2.0",
                ["song_type"]="item", ["song_subType"]=id, ["song_count"]=1
            };
            var give = game.Rewards.GrantPurchase(product, 3, fullMall: true);
            Check(inventory.Count(id)==11 && (int)give[0]["count"]==6 && (int)give[1]["count"]==3
                && give[0]["isConsume"] != null && give[0]["entityId"] == null, "purchase and bonus");
            product["song_count"]=int.MaxValue;
            Check(inventory.CheckPurchase(new JsonArray(product), new JsonArray(1), true) != null, "bonus overflow");

            var wallet = game.Wallet;
            wallet.Set("ticket", 50);
            Check(!wallet.TrySpend("ticket", 51) && wallet.TrySpend("ticket", 30), "ticket debit");
            game.Rewards.GrantDrop(new() { ["type"]="coin", ["subType"]="ticket", ["count"]=2 });
            Check((int)game.user["ticket"]==22 && (int)game.info["pointTicket"]==22 &&
                (int)game.info["p1"]["pointTicket"]==22, "ticket mirrors");
            const long spirit = 4000000000L;
            wallet.SetSpirit(spirit);
            game.Rewards.GrantDrop(new() { ["type"]="coin", ["subType"]="spirit", ["count"]=9 });
            Check(wallet.TrySpend("spirit", 6) && wallet.Spirit == spirit+3 && (long)game.user["jingshu"] == spirit+3, "long spirit");
            wallet.Set("trialStone", 17);
            wallet.Set("yuanbao", 18);
            wallet.Set("baoquan", 19);
            wallet.Set("haloMoney", 20);
            game.Save();

            Call("connector.roleHandler.createRecord", new() { ["index"]=1, ["roleId1"]=2002 });
            Call("connector.entryHandler.entry", new() { ["index"]=1 });
            Check(wallet.Get("ticket")==22 && wallet.Spirit==spirit+3 && wallet.Get("yuanbao")==18 &&
                wallet.Get("baoquan")==19 && wallet.Get("haloMoney")==20, "shared wallet on new slot");
            Check(wallet.Get("trialStone")==0 && inventory.Count(id)==0, "slot isolation");
            wallet.Credit("ticket", 10);
            wallet.Set("trialStone", 8);
            game.Save();
            Enter();
            Check(inventory.Count(id)==11 && wallet.Get("trialStone")==17 && wallet.Get("ticket")==32, "switch back");
            game = new GameState(path, cfg);
            Enter();
            Check(game.Inventory.Count(id)==11 && game.Wallet.Get("ticket")==32 && game.Wallet.Spirit==spirit+3, "reload");

            string invalid = Path.Combine(dir.FullName, "invalid.json");
            File.WriteAllText(invalid, "{}");
            try { new SaveService(game, invalid).Load(); throw new Exception("invalid save accepted"); }
            catch (InvalidDataException) { Check(File.ReadAllText(invalid)=="{}", "invalid save overwritten"); }
            var bytes = File.ReadAllBytes(path);
            try
            {
                SnapshotWriter.WriteAtomic(path, stream => { stream.WriteByte(0); throw new IOException("test"); });
                throw new Exception("write failure ignored");
            }
            catch (IOException)
            {
                Check(bytes.SequenceEqual(File.ReadAllBytes(path)) &&
                    !Directory.EnumerateFiles(dir.FullName, "*.new-*").Any(), "atomic save");
            }
            if (OperatingSystem.IsWindows())
            {
                var userBefore = game.user.DeepClone();
                var infoBefore = game.info.DeepClone();
                using var held = File.Open(path, FileMode.Open, FileAccess.Read, FileShare.Read);
                var failed = RechargeService.Pay(game, 1);
                Check(!(bool)failed["ok"] && JsonNode.DeepEquals(userBefore, game.user) &&
                    JsonNode.DeepEquals(infoBefore, game.info), "payment rollback");
            }
            Console.WriteLine("PASS services, config, inventory, rewards, wallet, switch, reload and write failure");
            return;
        }
        if (args.Contains("--routing"))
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
            return;
        }
        if(args.Contains("--secret"))
        {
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
            return;
        }
        if(args.Contains("--tower"))
        {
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
            return;
        }
        if(args.Contains("--halo"))
        {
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
            HaloCall("changeFacade","facadeId",231010001);
            Check(Score()==finalScore,"skin switch");
            game=new GameState(path,cfg);
            var reloaded=Enter();
            Check((int)reloaded["p1"]["fightPower"]==finalScore && (int)reloaded["halo"]["bag"]["230010001"]["hit"]==95,"halo reload");
            Console.WriteLine($"Halo OK {baselineHalo} {activated} {nodeScore} {finalScore}");
            return;
        }
        if(args.Contains("--audit"))
        {
            var auditEntry=Enter();
            int ScoreRole() => game.Power.Refresh().P1;
            int score=ScoreRole();
            var player=game.info["p1"].AsObject();
            var gear=player["equipments"].AsObject();
            Check((int)auditEntry["p1"]["fightPower"]==score,"auditEntry score");
            var panel = game.Power.RoleAttributes(player);
            foreach(var key in CombatPowerService.RoleKeys)
                Console.WriteLine($"{key} {Math.Round(panel[key],MidpointRounding.AwayFromZero)} auditEntry base {auditEntry["p1"][key]}");
            Console.WriteLine($"power {score} pet {gear["pet"]?["fightPower"]}");
            if (gear["pet"] is JsonObject activePet)
            {
                var snapshot=activePet.DeepClone();
                var again=Enter()["p1"]["equipments"]["pet"];
                foreach(var key in new[]{"hpMax","atk","phyDef","reHP","fightPower","localLevelBonus"})
                    Check(JsonNode.DeepEquals(snapshot[key],again[key]),"pet reload "+key);
                gear=game.info["p1"]["equipments"].AsObject();
            }
            gear["pet"]=new JsonObject { ["fightPower"]=999999, ["atk"]=9999 };
            Check(ScoreRole()==score,"active pet affects role");
            gear.Remove("pet");
            Check(ScoreRole()==score,"resting pet affects role");
            var second=Enter();
            Check(ScoreRole()==score && CombatPowerService.RoleKeys.All(k=>auditEntry["p1"][k]?.ToString()==second["p1"][k]?.ToString()),"passive reload");
            return;
        }
        if (args.Contains("--forget"))
        {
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
            return;
        }
        if (args.Length==0)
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
        if (args.Length==0)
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
        if(args.Contains("--petbonus"))
        {
            var read=Enter()["p1"]["equipments"]["pet"];
            Check((int)read["aoyiSkill"]["pet"]["4111410"]>=1,"legacy skill");
            var beast=game.info["p1"]["equipments"]["pet"].AsObject();
            var claw=beast["equipments"]["glove"].AsObject();
            Check(game.Power.EquipmentAttributes(claw)["atk"]==972,"gem and injection");
            int withGems=game.Power.PetScore(beast);
            var gems=claw["inlay"].DeepClone();
            claw["inlay"]=new JsonObject();
            Check(game.Power.PetScore(beast)<withGems,"gem power");
            claw["inlay"]=gems;
            beast["aoyiSkill"]["pet"]=new JsonObject();
            game.AddGiveToBag(new(){["type"]="item",["subType"]=101712014,["count"]=2});
            int stock=game.GetBagItemCount(101712014);
            var req=new JsonObject{["entityId"]=beast["entityId"].DeepClone(),["skillId"]=4111410};
            Call("scene.petHandler.studyAoyi",req);
            Call("scene.petHandler.studyAoyi",req,false);
            Check(game.GetBagItemCount(101712014)==stock-1,"cost");
            game=new GameState(path,cfg);
            Check((int)Enter()["p1"]["equipments"]["pet"]["aoyiSkill"]["pet"]["4111410"]==1,"reload");
            Console.WriteLine("Pet bonuses OK");
            return;
        }
        if(args.Contains("--soul"))
        {
            // 可独立运行，原有传入存档副本的用法也保留。
            if (soulFixture)
            {
                Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=2001 });
                Enter();
                string subject = Add(170211101, "pet");
                string helmet = Add(111101002);
                Call("scene.animalHandler.fightPet", new() { ["entityId"]=subject });
                Call("scene.petHandler.putOnEquip", new() { ["petEntityId"]=subject, ["entityId"]=helmet, ["type"]="equipment" });
            }
            var loaded=Enter();
            var pet=loaded["p1"]["equipments"]["pet"];
            var helm=pet["equipments"]["armet"];
            var gearId=helm["entityId"].ToString();
            int hit=(int)helm["hit"];
            foreach(var elf in loaded["bag"]["petElf"].AsObject())
                if((int)elf.Value["id"]==240200101) Check((int)elf.Value["level"]<=5,"old dragon");
            string Add(int id,string type="equipment",int count=1){
                var reward=new JsonObject{["type"]=type,["subType"]=id,["count"]=count};
                game.AddGiveToBag(reward);
                return reward["entityId"]?.ToString();
            }
            string dragon=Add(240200101,"petElf");
            Check((int)game.info["bag"]["petElf"][dragon]["level"]==0,"dragon grant");
            var key=Add(111191001);
            Add(101005201,"item",20);
            Add(101006151,"item",8);
            game.SetMoney("spirit",5000000);
            JsonObject Act(string op,string target="",bool ok=true,string source="")=>Call("scene.petHandler.soul",
                new(){["action"]=op,["target"]=target,["soul"]=key,["source"]=source},ok);
            Act("list");
            Act("up");
            Check((int)game.info["bag"]["equip"][key]["level"]==1,"up");
            Act("wash");
            Act("accept");
            var from=key;
            key=Add(111191001);
            Act("inherit",source:from);
            Check(game.info["bag"]["equip"][from]==null,"inherit");
            int initialPower = (int)pet["fightPower"];
            var sealedItem=Act("seal",gearId);
            Check((int)sealedItem["equip"]["hit"]>hit && game.info["bag"]["equip"][key]==null,"seal");
            Act("seal",gearId,false);
            var listing=Act("list");
            JsonNode Row(JsonObject response)=>response["rows"].AsArray().Single(x=>x["key"].ToString()==key);
            Check((int)sealedItem["pet"]["fightPower"]==initialPower+(int)Row(listing)["power"],"soul counted once");
            Check((bool)Row(listing)["worn"] && (int)Row(listing)["washNeed"]==8 && (int)Row(listing)["need"]==20,"worn list");
            Check(listing["pets"].AsArray().Any(x=>x["slots"].AsArray().Any(k=>k.ToString()==key)),"owner");
            Add(101005201,"item",40);
            game.StoreSpirit(3000000);
            var enhanced=Act("all");
            Check(game.GetMoney("spirit")==114496,"soul spend");
            Check((int)Row(enhanced)["level"]==3 && (int)enhanced["equip"]["hit"]==(int)sealedItem["equip"]["hit"]+296,"worn upgrade");
            Add(101026009,"item",3);
            Act("single",ok:false,source:"bad");
            var rolled=Act("single",source:"hit");
            Check(Row(rolled)["item"]["pendingResetAttr"].AsObject().Count==1,"single");
            Act("keep");
            Act("advanced");
            var accepted=Act("accept");
            Check((int)accepted["equip"]["hit"]==hit+(int)Row(accepted)["item"]["hit"]+444,"wash delta");
            Act("inherit",ok:false,source:key);
            var other=Add(111193001);
            var oldKey=key;
            key=other;
            Act("seal",gearId,false);
            key=oldKey;
            Check((int)Row(Act("list"))["level"]==3,"invalid seal kept soul");
            game=new GameState(path,cfg);
            Enter();
            var removed=Act("remove",gearId);
            Check((int)removed["equip"]["hit"]==hit && (int)removed["returned"]["level"]==3,"remove");
            Check((int)removed["pet"]["fightPower"]==initialPower,"unseal restores score");
            var activePet=game.info["p1"]["equipments"]["pet"].AsObject();
            var activeGear=activePet["equipments"]["armet"].AsObject();
            activeGear["injectLevel"]=0;
            activeGear["inlay"]=new JsonObject{["0"]=101201001};
            double beforeHp=game.Power.EquipmentAttributes(activeGear)["hpMax"];
            Add(101006202,"item",1);
            Call("scene.equipHandler.inject",new(){["entityId"]=gearId});
            Check(game.Power.EquipmentAttributes(activeGear)["hpMax"]==beforeHp+430 &&
                  (int)activePet["fightPower"]==game.Power.PetScore(activePet),"active pet life gem injection");
            Console.WriteLine("Soul OK");
            return;
        }
        if (args.Contains("--trial"))
        {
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
            game.FeatureTable("Sweep")["300113"]["powerMin"]=0;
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
            var replayTrial=Call(trial+"endChallengeDugeon",endTrial);
            Check(JsonNode.DeepEquals(snap["give"],replayTrial["give"]) && game.GetMoney("trialStone")==beans+60,"reward replay");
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
            return;
        }
        if (args.Contains("--mall"))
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
            return;
        }
        if (args.Contains("--fairy"))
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
            return;
        }
        if (args.Contains("--titles"))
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
            return;
        }
        if (args.Contains("--spirit"))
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
            return;
        }

        if (args.Contains("--wing"))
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
            return;
        }

        if (args.Contains("--formation"))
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
            return;
        }
        if(args.Contains("--bag"))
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
                Start(1410101);
                var chestWild=Call("getDungeonTreasureDrop");
                var six=chestWild["drop"].AsArray();
                Check(six.Count==6 && six.All(x=>(int)x["count"]==20) &&
                    six.Select(x=>int.Parse(x["subType"].ToString())).SequenceEqual(Enumerable.Range(101045001,6)),"wild six materials");
                Check((int)Call("getDungeonTreasureDrop")["dungeonTreasure"]["1400100"]["remainCnt"]==1,"repeat chest");
                int wildItem=int.Parse(chestWild["drop"][0]["subType"].ToString());
                int priorWild=game.GetBagItemCount(wildItem);
                Call("getDungeonTreasureReward",new(){["i"]=chestWild["drop"][0]["dropIndex"].DeepClone()});
                Check(game.GetBagItemCount(wildItem)==priorWild+20,"wild 20x pickup");
                Finish();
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
            return;
        }

        var entry=Enter();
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
        if (args.Length>0)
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
        Call(magic+"tryResetAttr",new(){["entityId"]=eid});
        Call(magic+"confirmResetAttr",new(){["confirm"]=0});
        Call(magic+"confirmResetAttr",new(){["confirm"]=1},false);
        var reset=Call(magic+"tryResetAttrFree",new(){["entityId"]=eid})["newMagicWeapon"];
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
    }
}
