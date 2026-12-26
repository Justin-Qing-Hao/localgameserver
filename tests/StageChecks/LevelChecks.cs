using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private void TestLevels()
    {
        PrepareRecord("audit");
        Enter();
        Check(game.MaxRoleLevel == 170, "版本上限");
        for (int level = 1; level <= game.MaxRoleLevel; level++)
            Check((int)game.FeatureRow("PetEXP", level)["upgradeEXP"] == game.expCatalog.GetUpgradeExp(level),
                $"宠物经验条与客户端不一致 {level}");

        JsonObject Role() => game.info["p1"].AsObject();
        JsonObject Pet() => Role()["equipments"]["pet"].AsObject();
        void Reload()
        {
            game.SaveActiveRoleLoadout(Role());
            game.Save();
            game = new GameState(path, cfg);
            var entry = Enter()["p1"];
            foreach (var key in new[] { "level", "exp", "expMax", "skill" })
                Check(JsonNode.DeepEquals(entry[key], Role()[key]), "入档回包 " + key);
        }

        const string use = "scene.itemHandler.useItem";
        const string upgrade = "scene.skillHandler.skillUpgrade";
        Role()["level"] = 168;
        Role()["exp"] = 32079999;
        Role()["skill"]["1101040"] = 33;
        game.Wallet.SetSpirit(5_000_000_000L);
        var request = new JsonObject { ["index"]=0, ["skillId"]=1101040 };
        Call(upgrade, request, false);
        Check(game.Wallet.Spirit == 5_000_000_000L, "等级不足扣费");
        game.AddRoleExperience(Role(), 1);
        Check((int)Role()["level"] == 169 && (int)Role()["exp"] == 0, "169 级边界");
        Call(upgrade, request);
        Check(game.Wallet.Spirit == 4_720_000_000L && (int)Role()["skill"]["1101040"] == 34, "169 级技能与灵魂");

        // 模拟旧版本满级存档，恰好升两级后还剩数个满级经验条。
        Role()["level"] = 168;
        Role()["exp"] = 308867873;
        Reload();
        game.AddRoleExperience(Role(), int.MaxValue);
        Reload();
        Check((int)Role()["level"] == 170 && (int)Role()["exp"] == 244317873 &&
            (int)Role()["expMax"] == 32860000, "跨版本结算或重登重复扣经验");
        Check((int)Role()["skill"]["1101040"] == 34, "升级技能未保存");
        var balance = game.Wallet.Spirit;
        Call(upgrade, request, false);
        Check(game.Wallet.Spirit == balance, "版本外技能扣费");
        game.Inventory.AddItem(101015004, 1);
        Call(use, new() { ["id"]=101015004, ["count"]=1 }, false);
        Check(game.Inventory.Count(101015004) == 1, "满级消耗经验药水");

        Pet()["level"] = 168;
        Pet()["petEXP"] = 32079999;
        game.Pets.ShareStageExperience(new JsonArray(new JsonObject { ["type"]="coin", ["subType"]="exp", ["count"]=1 }));
        Check((int)Pet()["level"] == 169 && (int)Pet()["petEXP"] == 0, "通关宠物经验");
        game.Inventory.AddItem(101707006, 4);
        var feed = new JsonObject { ["id"]=101707006, ["entityId"]="test-pet", ["count"]=1 };
        Call(use, feed);
        Check((int)Pet()["petEXP"] == 22850000, "170 级经验草");
        feed["count"] = 3;
        Call(use, feed);
        Check((int)Pet()["level"] == 170 && game.Inventory.Count(101707006) == 2, "到达宠物上限时停止喂养");
        feed["count"] = 1;
        Call(use, feed, false);
        Reload();
        Check((int)Pet()["level"] == 170 && game.Inventory.Count(101707006) == 2, "宠物重登或满级扣草");
    }
}
