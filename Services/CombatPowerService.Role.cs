using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class CombatPowerService
{
    private static void Add(Dictionary<string, double> stats, string key, double value)
    {
        if (!string.IsNullOrEmpty(key) && value != 0) stats[key] = stats.GetValueOrDefault(key) + value;
    }

    private Dictionary<string, double> WingBonuses()
    {
        var result = new Dictionary<string, double>();
        var seen = new HashSet<int>();
        foreach (var wing in game.OwnedWings())
        {
            int id = ReadInt(wing, "originalWingId", ReadInt(wing, "id", 0));
            if (!seen.Add(id)) continue;
            int level = ReadInt(wing, "level", 1);
            for (int i = 1; i <= level; i++)
            {
                if (!game.wingCatalog.TryGetWing(id, i, out var row)) break;
                Add(result, ReadString(row, "attributeT", ""), Number(row, "attributeV"));
            }
        }
        return result;
    }

    private Dictionary<string, double> FairyBonuses(JsonObject role)
    {
        int index = ReferenceEquals(role, game.info["p2"]) ? 1 : ReadInt(role, "ps", 1) - 1;
        var result = new Dictionary<string, double>();
        var seen = new HashSet<string>();
        void Include(JsonObject fairy)
        {
            if (fairy == null || ReadInt(fairy, "index", index) != index) return;
            int id = ReadInt(fairy, "id", 0);
            int level = ReadInt(fairy, "haloLevel", 0);
            if (level <= 0 || !seen.Add(ReadString(fairy, "entityId", id.ToString()))) return;
            for (int i = 1; i <= level; i++)
            {
                var halo = game.fairyCatalog.GetHalo(id, i);
                if (halo == null) break;
                Add(result, halo.AttributeT, halo.AttributeV);
            }
        }
        Include(role["equipments"]?["fairy"] as JsonObject);
        if (game.info["bag"]?["fairy"] is JsonObject bag)
            foreach (var pair in bag) Include(pair.Value as JsonObject);
        return result;
    }

    // 一次汇总面板及成长任务需要的属性。magRes 供成长任务读取，不参与加权。
    internal Dictionary<string, double> RoleAttributes(JsonObject role) =>
        RoleAttributes(role, WingBonuses(), FairyBonuses(role));

    private Dictionary<string, double> RoleAttributes(JsonObject role, Dictionary<string, double> wings,
        Dictionary<string, double> fairies)
    {
        var stats = new Dictionary<string, double>(PanelKeys.Length);
        int id = GameConfigService.Integer(role["charId"], 0);
        int levels = Math.Max(0, ReadInt(role, "level", 1) - 1);
        bool legacy = CollectionBonus.IsLegacyRole(game, role);
        var config = legacy ? game.Config.Game("Role")[id.ToString()] as JsonObject : game.FeatureRow("Role", id);
        foreach (string key in PanelKeys)
        {
            double value = Math.Max(0, Number(role, key));
            if (legacy || key is "hpMax" or "mpMax" or "atk" or "phyDef")
                value += levels * Number(config, key + "Add");
            // 旧收藏存档的穿戴翅膀已经带有基础属性，不能再叠加激活值。
            stats[key] = value + (legacy ? 0 : wings.GetValueOrDefault(key));
        }

        if (role["secretSkill"] is JsonObject secrets)
            foreach (var group in secrets)
                if (group.Value is JsonObject books)
                    foreach (var book in books)
                        if (book.Value is JsonObject data && ReadInt(data, "equip", 0) == 1)
                            foreach (string key in PanelKeys)
                                stats[key] += Math.Floor(Number(data, key) + (legacy ? 0.50000001 : 0.5));

        if (game.info["halo"]?["bag"] is JsonObject halos)
            foreach (var pair in halos)
                if (pair.Value is JsonObject halo)
                    foreach (string key in PanelKeys) stats[key] += Number(halo, key);

        if (game.info["formation"] is JsonObject formation)
            foreach (var pair in formation)
                if (pair.Value is JsonObject flag && (legacy || flag["id"] != null))
                    foreach (string key in PanelKeys)
                    {
                        double value = Number(flag, key);
                        stats[key] += legacy ? value : Math.Max(0, value);
                    }

        if (role["equipments"] is JsonObject gear)
        {
            foreach (var (slot, node) in gear)
            {
                if (node is not JsonObject item || slot is "pet" or "fairy" or "strengthPart") continue;
                if (slot == "wing")
                {
                    if (legacy)
                        foreach (string key in PanelKeys) stats[key] += Number(item, key);
                    var feathers = legacy ? item["featherInfo"] ?? item["inlayInfo"] : item["inlayInfo"] ?? item["featherInfo"];
                    if (feathers is JsonArray array)
                        foreach (var feather in array)
                            if (feather is JsonObject part)
                                foreach (string key in PanelKeys) stats[key] += Number(part, key);
                    continue;
                }

                if (!legacy && !IsRoleGear(slot, item)) continue;
                var values = EquipmentAttributes(item, role, legacy);
                foreach (string key in PanelKeys)
                    stats[key] += legacy ? values[key] : Math.Max(0, values[key]);
            }
            foreach (var (key, amount) in FashionSuit(role)) Add(stats, key, amount);
        }
        foreach (string key in PanelKeys)
            stats[key] = (legacy ? Math.Max(0, stats[key]) : stats[key]) + fairies.GetValueOrDefault(key);
        return stats;
    }

    private static bool IsRoleGear(string slot, JsonObject item)
    {
        if (slot.Equals("pet", StringComparison.OrdinalIgnoreCase)) return false;
        string part = ReadString(item, "part", "");
        return ReadString(item, "type", "").ToLowerInvariant() switch
        {
            "wing" or "halo" or "formationflag" or "fairy" or "pet" => false,
            "weaponspirit" or "fashion" or "equipment" or "amulet" => true,
            "title" => ReadInt(item, "status", 1) > 0,
            _ when part.Equals("title", StringComparison.OrdinalIgnoreCase) => ReadInt(item, "status", 1) > 0,
            _ => part is "amulet" or "helmet" or "weapon" or "armor" or "necklace" or "ornament"
                or "ring" or "amulet2" or "fashionWeapon" or "fashionArmor" or "fashionHelmet"
        };
    }
}
