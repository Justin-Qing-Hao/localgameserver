using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    // 旧测试依赖特定玩家的进度。现在用配置和正常入档流程构造最小前置条件，
    // 再写入临时角色并重新加载，确保用例覆盖存档迁移和客户端回包。
    private void PrepareRecord(string name)
    {
        Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=name=="secret" ? 2007 : 2001 });
        Enter();
        if (name == "trial")
        {
            if (Status(1)==1) { Start(1001); Finish(1); }
            if (Status(1)==2) Commit(1);
            // 神兽森林要求天墉城已通关，试炼还要求本次测试完成火舌峡谷。
            for (int mid = 1; mid <= 6; mid++) { Start(mid); Finish(); }
        }
        var role = game.info["p1"].AsObject();
        var gear = role["equipments"].AsObject();
        role["level"] = 168;
        if (name == "tower")
            gear["amulet"] = RelicLifecycle.Create(game, 130010003, "test-relic", 0);

        if (name is "petbonus" or "forget" or "trial" or "audit")
        {
            var pet = game.CreateLocalPet(game.petDefinitions[171231301], "test-pet", 0);
            gear["pet"] = pet;
            foreach (string key in new[] { "physical", "bone", "capacity" })
                pet[key+"Progress"]["level"] = 2;
            if (name == "petbonus")
            {
                // 旧版把奥义放在 skill.aoyi 中，入档后应迁到对应形态。
                pet["skill"]["aoyi"] = new JsonObject { ["4111410"]=1 };
                // 基础攻击 120，强化 180，攻击石 640，注灵 32。
                pet["equipments"]["glove"] = new JsonObject
                {
                    ["id"]=111103005, ["entityId"]="test-glove", ["type"]="equipment", ["part"]="glove",
                    ["level"]=10, ["atk"]=120, ["injectLevel"]=1, ["forgeSchemaVersion"]=3,
                    ["inlay"]=new JsonObject { ["0"]=101203007 }
                };
            }
            if (name == "forget")
            {
                pet["skill"]["passivity"] = new JsonObject { ["8200110"]=1, ["8200210"]=1 };
                game.Inventory.AddItem(101704002, 2);
            }
            if (name == "trial")
            {
                role["atk"] = 500000;
            }
        }
        game.SaveActiveRoleLoadout(role);
        game.Save();
        game = new GameState(path, cfg);
    }
}
