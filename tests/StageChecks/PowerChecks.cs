using System.Text.Json.Nodes;

internal sealed partial class StageChecks
{
    private static void CheckPower(GameState game)
    {
        JsonObject Query() => game.Handle("scene.characterHandler.getPower", new());
        var role = game.info["p1"].AsObject();
        var gear = role["equipments"].AsObject();
        int[] expected = [10766, 10776, 10787, 10786, 10786, 10807, 10787, 10772];
        for (int id = 2001; id <= 2008; id++)
        {
            role["charId"] = id;
            role["roleBaseId"] = id;
            role["level"] = 50;
            var response = Query();
            Check(JsonNode.DeepEquals(response, game.Handle("scene.playerHandler.getAtkPoint", new())), "power aliases");
            Check((int)response["p1"] == (int)response["power"] && (int)response["p2"] == 0, "solo scores");
            Check((int)response["p1"] == expected[id-2001], $"role {id} growth");
            Console.WriteLine($"role {id} {response["power"]}");
        }

        game.info["p2"] = new JsonObject { ["charId"] = 2002, ["atk"] = 2.5, ["level"] = 1,
            ["equipments"] = new JsonObject { ["title"] = new JsonObject { ["type"]="title", ["atk"]=9000, ["status"]=0 } } };
        int original = (int)Query()["p1"];
        var pet = new JsonObject { ["hpMax"]=100, ["hp"]=100, ["atk"]=10, ["level"]=1, ["mpMax"]=999999, ["bone"]=1,
            ["skill"]=new JsonObject { ["passivity"]=new JsonObject { ["8200110"]=1 } },
            ["equipments"]=new JsonObject { ["petElf"]=new JsonObject { ["atk"]=2,
                ["petElfAtt"]=new JsonObject { ["special"]=new JsonObject { ["atk"]=3 } } } } };
        gear["pet"] = pet;
        game.Power.RefreshPet(pet);
        var snapshot = pet.DeepClone();
        game.Power.RefreshPet(pet);
        Check(JsonNode.DeepEquals(snapshot, pet) && (int)pet["fightPower"] == 784, "perk, elf and MP exclusion");
        Check((int)Query()["p1"] == original && (int)Query()["p2"] == 36, "pet isolation and panel rounding");
        gear["weapon"] = new JsonObject { ["type"]="equipment", ["inlay"]=new JsonObject(),
            ["recast"]=new JsonObject { ["atk"]=new JsonObject { ["add"]=2.5 } } };
        Check((int)Query()["p1"] == original+36 && game.Power.PetScore(pet)==784, "equipment isolation");
        pet["skill"]["passivity"].AsObject().Clear();
        game.Power.RefreshPet(pet);
        Check((int)pet["fightPower"]==280 && (int)Query()["p1"]==original+36, "forget perk");

        var active = StoryPrototype.ActiveRecord(game);
        game.info["__localMaxBuildV1"] = new JsonObject { ["version"]=1, ["record"]=active["_id"]?.DeepClone(),
            ["dataId"]=active["__dataId"]?.DeepClone(), ["charId"]=2008 };
        gear["wing"]=new JsonObject { ["type"]="wing", ["atk"]=10, ["featherInfo"]=new JsonArray(new JsonObject { ["atk"]=5 }) };
        var legacy = Query();
        Check((int)legacy["p1"] == 10988 && (int)legacy["p2"] == 36, "legacy wing and feather");
        Console.WriteLine($"legacy {legacy["p1"]} {legacy["p2"]} pet {pet["fightPower"]}");
        game.info.Remove("__localMaxBuildV1");
        gear.Remove("wing");
        gear["weapon"].AsObject().Remove("inlay");
        Check((int)Query()["p1"] == original+36, "recast without sockets");

        // 旧时装可能没有 inlay，二号角色的宝珠等级独立于一号角色及背包中的旧展示值。
        role["baoZhu"] = new JsonObject { ["lv"]=25 };
        var second = game.info["p2"].AsObject();
        second["baoZhu"] = new JsonObject { ["lv"]=2 };
        var fashion = new JsonObject { ["type"]="fashion", ["id"]=120701118, ["level"]=1, ["atk"]=100, ["baoZhuLv"]=25 };
        second["equipments"]["fashionWeapon"] = fashion;
        var stats = game.Power.RoleAttributes(second);
        Check(stats["atk"]==143.5 && stats["phyDef"]==7, "fashion level and player two orb");
        var scores = game.Power.Refresh();
        Check(scores.P1==original+36 && scores.P2==2008 && scores.Maximum==scores.P1, "independent roles");
        var result = scores.Attach(new JsonObject(), 2);
        Check((int)result["fightPower"]==scores.P2 && (int)result["power"]==scores.P1, "indexed reply");
        game.RefreshEquippedFashionBaoZhu();
        Check((int)fashion["baoZhuLv"]==2 && game.Power.Refresh()==scores, "orb display and score");

        var companion = pet.DeepClone().AsObject();
        companion["level"] = 10;
        companion["hpQualification"] = 500;
        second["equipments"]["pet"] = companion;
        var entry = game.info.DeepClone().AsObject();
        game.Pets.SyncPetBonuses(entry);
        var preview = entry["p2"]["equipments"]["pet"];
        Check((int)preview["hpMax"]>100 && (int)preview["hpMax"]==(int)companion["hpMax"] &&
            (int)preview["fightPower"]==game.Power.PetScore(companion), "p2 pet entry attributes");
        Check(game.Power.Refresh()==scores, "p2 pet must not change role scores");

        var fraction = new JsonObject { ["atk"]="0.25", ["mpMax"]=12345, ["reMP"]=999 };
        Check(game.Power.PetScore(fraction)==3, "pet fractional score");
        fraction["atk"] = int.MaxValue;
        Check(game.Power.PetScore(fraction)==int.MaxValue, "power cap");
        fraction["atk"] = -1;
        Check(game.Power.PetScore(fraction)==0, "negative score");
        fraction["atk"] = "NaN";
        Check(game.Power.PetScore(fraction)==0, "invalid score");
        Check(game.Power.FeatherScore(new JsonObject { ["atk"]=10, ["hpMax"]=-1 }, role)==120, "feather weights");
        Console.WriteLine("PASS power");
    }

    // 固定八职业的配置基准，同时检查双角色互不覆盖，宠物战力不叠加到主人。
    private void TestPower()
    {
        Call("connector.roleHandler.createRecord", new() { ["index"]=0, ["roleId1"]=2001 });
        Enter();
        CheckPower(game);
    }

    // 入档面板与重复登录
    private void TestAudit()
    {
        if (!hasSave) PrepareRecord("audit");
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
    }
}
