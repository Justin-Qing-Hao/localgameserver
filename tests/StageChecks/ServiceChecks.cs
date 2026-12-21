using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 公共服务、切档与写入失败回滚
    private void TestServices()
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
        // 区分主档缺失、JSON 截断和必填对象缺失。后两种情况不能退回空账户。
        foreach (var broken in new[] { "{", "{}", """{"user":{},"info":[]}""" })
        {
            File.WriteAllText(invalid, broken);
            try { new SaveService(game, invalid).Load(); throw new Exception("损坏主档被接受"); }
            catch (InvalidDataException) { Check(File.ReadAllText(invalid)==broken, "损坏主档被覆盖"); }
        }
        string key = "slot-" + Guid.NewGuid().ToString("N");
        Check(game.Storage.ReadSlot(key, initialized:false)==null, "新档不应预置快照");
        try { game.Storage.ReadSlot(key, initialized:true); throw new Exception("旧档缺失快照时未中止"); }
        catch (InvalidDataException) { }
        game.Storage.WriteSlot(key, new() { ["__snapshotVersion"]=1, ["info"]=new JsonObject(), ["account"]=new JsonObject() });
        try { game.Storage.ReadSlot(key, initialized:true); throw new Exception("未校验快照版本"); }
        catch (InvalidDataException) { }

        // 模拟中途写入失败，原文件的每个字节都应保持不变。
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
    }
}
