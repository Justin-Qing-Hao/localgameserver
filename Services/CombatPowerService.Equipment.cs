using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class CombatPowerService
{
    private static double Round(double value) => Math.Round(value, MidpointRounding.AwayFromZero);

    // 装备与宠物共用强化、重铸、宝石、注灵和萃取规则。封魂已经写入装备基础值。
    internal Dictionary<string, double> EquipmentAttributes(JsonObject item, JsonObject role = null, bool legacy = false)
    {
        var stats = new Dictionary<string, double>(PanelKeys.Length);
        var catalog = game.equipmentForgeCatalog;
        string type = ReadString(item, "type", "");
        int id = ReadInt(item, "id", 0);
        int level = Math.Max(0, ReadInt(item, "level", 0));
        bool forged = !legacy || type == "equipment";
        catalog.TryGetEquipment(id, out var config);
        string part = ReadString(config, "part", "");
        JsonObject progress = null;
        if (EquipmentContract.IsSpiritSlot(part))
        {
            // 灵装按角色部位成长。换下装备后保留槽位进度，空槽不计属性。
            progress = role?["equipments"]?["strengthPart"]?[part] as JsonObject;
            level = Math.Clamp(ReadInt(progress, "lv", 0), 0, ReadInt(config, "refineMax", 0));
        }
        foreach (string key in PanelKeys)
        {
            double value = Number(item, key);
            if (forged)
            {
                value += Round(level * Number(config, key + "Add"));
                value += Round(Number(item["recast"]?[key] as JsonObject, "add"));
            }
            stats[key] = value;
        }

        if (progress != null)
        {
            foreach (var (slot, node) in progress)
            {
                if (node is not JsonObject orb || ReadInt(orb, "orvId", 0) <= 0) continue;
                var row = game.Config.Game("SpiritOrbAtt")[orb["orvId"].ToString()] as JsonObject;
                if (ReadString(row, "part", "") != slot) continue;
                int rank = Math.Clamp(ReadInt(orb, "lv", 0), 0, ReadInt(row, "maxLevel", 0));
                foreach (string key in PanelKeys)
                    stats[key] += Number(row, key) + Round(rank * Number(row, key + "Add"));
            }
        }

        // 未开孔的旧装备也可能已经重铸或升级，只有镶嵌加成依赖 inlay。
        if (item["inlay"] is JsonObject slots)
        {
            foreach (var socket in slots)
            {
                if (socket.Value is JsonObject rune && (legacy && type == "amulet" || rune["type"]?.ToString() == "rune"))
                {
                    foreach (string key in PanelKeys) stats[key] += Number(rune, key);
                    continue;
                }
                if (!forged) continue;
                int propId = GetInlaidItemId(socket.Value);
                if (propId <= 0 || !catalog.TryGetProp(propId, out var gem)) continue;
                string keyName = ReadString(gem, "attributeV1", "");
                if (!stats.ContainsKey(keyName)) continue;
                double basis = ReadInt(gem, "attributeV2", 0);
                double amount = basis;
                int inject = ReadInt(item, "injectLevel", 0);
                if (inject > 0 && catalog.TryGetInject(id, inject, out var row))
                    amount += Round(basis * Math.Max(0, Number(row, keyName)));
                int extract = ReadInt(item["extract"] as JsonObject, "level", 0);
                int ruleId = ReadInt(config, "equExtractId", 0);
                if (extract > 0 && ruleId > 0 && catalog.TryGetExtract(ruleId, out var rule))
                    amount += Round(basis * Math.Max(0, ReadIndexedDouble(rule, keyName, extract, 0)));
                stats[keyName] += amount;
            }
        }

        if (type == "fashion")
        {
            var fashion = legacy ? game.Config.Game("Fashion")[id.ToString()] as JsonObject : game.FeatureRow("Fashion", id);
            int orb = ReadInt(item, "baoZhuLv", 0);
            var owner = role ?? game.info["p1"] as JsonObject;
            // 穿戴时以当前角色为准，背包里的宝珠等级仅作为旧档缺省值。
            orb = ReadInt(owner?["baoZhu"] as JsonObject, "lv", orb);
            double ratio = FashionRatio("basicAtt", orb);
            bool expired = legacy && ReadInt(item, "expiredTime", -1) != -1 && Number(item, "expiredTime") <= Number(item, "startTime");
            foreach (string key in PanelKeys)
            {
                double value = legacy ? Math.Floor(stats[key] + 0.50000001) : stats[key];
                value += Round(level % 6 * Number(fashion, key + "Add"));
                stats[key] = expired ? 0 : value + Round(value * ratio);
            }
        }
        if (forged)
            foreach (string key in PanelKeys) stats[key] = Round(stats[key]);
        return stats;
    }

    private double FashionRatio(string field, int level)
    {
        if (level < 0) return 0;
        string[] values = ReadString(game.FeatureRow("FashionExtract", 1), field, "").Split(';');
        return level < values.Length && double.TryParse(values[level], NumberStyles.Float,
            CultureInfo.InvariantCulture, out double ratio) && double.IsFinite(ratio) ? ratio : 0;
    }

    // 三个时装位中至多一套达到两件。各件数档位累计后再应用一次宝珠加成。
    internal Dictionary<string, double> FashionSuit(JsonObject role)
    {
        var bonus = new Dictionary<string, double>();
        if (role["equipments"] is not JsonObject gear) return bonus;
        var counts = new Dictionary<int, int>();
        int suit = 0;
        foreach (string slot in new[] { "fashionWeapon", "fashionHelmet", "fashionArmor" })
        {
            if (gear[slot] is not JsonObject part) continue;
            var fashion = game.FeatureRow("Fashion", ReadInt(part, "id", 0));
            int id = ReadInt(fashion, "fashionSuitId", 0);
            if (id <= 0) continue;
            counts[id] = counts.GetValueOrDefault(id) + 1;
            if (counts[id] >= 2) suit = id;
        }
        if (suit == 0 || game.FeatureRow("FashionSuit", suit) is not JsonObject row) return bonus;
        var names = ReadString(row, "attr", "").Split(';');
        var thresholds = ReadString(row, "fashionNum", "").Split(';');
        var values = ReadString(row, "value", "").Split(';');
        for (int i = 0; i < thresholds.Length && i < names.Length && i < values.Length; i++)
        {
            if (!int.TryParse(thresholds[i], out int pieces) || counts[suit] < pieces) continue;
            var fields = names[i].Split(',');
            var amounts = values[i].Split(',');
            for (int j = 0; j < fields.Length && j < amounts.Length; j++)
                if (double.TryParse(amounts[j], NumberStyles.Float, CultureInfo.InvariantCulture, out double n))
                    Add(bonus, fields[j], n);
        }
        double ratio = FashionRatio("suitAtt", ReadInt(role["baoZhu"] as JsonObject, "lv", 0));
        foreach (var (key, value) in bonus) bonus[key] += Math.Floor(value * ratio + 0.50000001);
        return bonus;
    }
}
