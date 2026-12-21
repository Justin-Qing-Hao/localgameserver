using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class CombatPowerService
{
    // 存档里的宠物本体已经包含上次等级和潜能加成。只补差额，保留培养、进化及当前损血。
    private static void ApplyDelta(JsonObject pet, string key, int delta)
    {
        if (delta == 0) return;
        int previous = ReadInt(pet, key, 0);
        int next = (int)Math.Clamp((long)previous + delta, 0, int.MaxValue);
        pet[key] = next;
        if (key == "hpMax")
            pet["hp"] = (int)Math.Clamp((long)ReadInt(pet, "hp", previous) + delta, 0, next);
    }

    private void UpdateGrowth(JsonObject pet)
    {
        int levels = Math.Clamp(ReadInt(pet, "level", 1), 1, game.MaxRoleLevel) - 1;
        var common = game.FeatureRow("Common", 1);
        var previous = pet["localLevelBonus"] as JsonObject;
        var growth = new JsonObject();
        void Apply(string key, string qualification)
        {
            double factor = Number(common, qualification + "Index");
            int points = Math.Max(0, ReadInt(pet, qualification, 0));
            int amount = (int)Math.Floor(levels * points * factor + 1e-8);
            growth[key] = amount;
            ApplyDelta(pet, key, amount - ReadInt(previous, key, 0));
        }
        Apply("hpMax", "hpQualification");
        Apply("reHP", "reHpQualification");
        Apply("atk", "atkQualification");
        Apply("phyDef", "defQualification");
        pet["localLevelBonus"] = growth;
    }

    private void UpdatePerks(JsonObject pet)
    {
        var previous = pet["localPerkBonus"] as JsonObject;
        var bonus = new JsonObject();
        if (pet["skill"]?["passivity"] is JsonObject learned)
        {
            var table = game.Config.Server("PetPerks");
            foreach (var pair in learned)
            {
                if (table[pair.Key + "_" + pair.Value] is not JsonObject row) continue;
                string key = ReadString(row, "attributeT1", "");
                if (key.Length == 0) continue;
                bonus[key] = (int)Math.Floor(Number(row, "attributeV1") + Number(row, "boneValue") * ReadInt(pet, "bone", 0));
            }
        }
        foreach (string key in PetKeys)
            ApplyDelta(pet, key, ReadInt(bonus, key, 0) - ReadInt(previous, key, 0));
        pet["localPerkBonus"] = bonus;
        pet["petPerks"] = bonus.DeepClone();
    }

    internal void RefreshPet(JsonObject pet)
    {
        UpdateGrowth(pet);
        UpdatePerks(pet);
        pet["fightPower"] = PetScore(pet);
    }

    // 试炼只读取战力。装备和真灵在计算时合并，不能再写回宠物基础属性。
    internal int PetScore(JsonObject pet)
    {
        var stats = PetKeys.ToDictionary(key => key, key => Number(pet, key));
        if (pet["equipments"] is JsonObject slots)
            foreach (var (slot, node) in slots)
            {
                if (node is not JsonObject gear) continue;
                if (slot == "petElf")
                {
                    var special = gear["petElfAtt"]?["special"] as JsonObject;
                    foreach (string key in PetKeys) stats[key] += Number(gear, key) + Number(special, key);
                    continue;
                }
                var equipment = EquipmentAttributes(gear);
                foreach (string key in PetKeys) stats[key] += equipment[key];
            }
        return Score(PetKeys, key => stats[key]);
    }

    internal int SoulBonus(JsonObject soul, string key)
    {
        if (soul == null || !PetKeys.Contains(key)) return 0;
        var rule = game.Config.Client("Equipment")[ReadInt(soul, "id", 0).ToString()] as JsonObject;
        return ReadInt(soul, key, 0) + ReadInt(soul, "level", 0) * ReadInt(rule, key + "Add", 0);
    }

    internal int SoulScore(JsonObject soul) => Score(PetKeys, key => SoulBonus(soul, key));
}
