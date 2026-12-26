using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>只缓存配置。每次计算从当前存档读取角色和装备，切档、回滚和预览不会复用旧属性。</summary>
internal sealed partial class CombatPowerService
{
    private readonly GameState game;
    private readonly Dictionary<string, double> weights;
    private readonly double[] roleFactors;

    private static readonly Dictionary<string, double> Defaults = new(StringComparer.Ordinal)
    {
        ["hpMax"]=1, ["mpMax"]=2, ["atk"]=12, ["phyDef"]=40, ["hit"]=4, ["dodge"]=6,
        ["critical"]=6, ["toughness"]=4, ["lucky"]=6, ["guardian"]=4, ["reHP"]=180, ["reMP"]=360
    };

    internal static readonly string[] RoleKeys = Defaults.Keys.ToArray();
    // 宠物的法力是客户端占位值。真灵和魂魄沿用同一组宠物属性。
    internal static readonly string[] PetKeys = RoleKeys.Where(k => k is not ("mpMax" or "reMP")).ToArray();
    private static readonly string[] PanelKeys = [.. RoleKeys, "magRes"];

    internal CombatPowerService(GameState state)
    {
        game = state;
        JsonObject rule = null;
        try
        {
            if (state.Config.Exists("PowerAttribute"))
                rule = state.Config.Server("PowerAttribute")["1"] as JsonObject;
        }
        catch (Exception error) when (error is System.Text.Json.JsonException or System.IO.IOException
            or System.IO.InvalidDataException or UnauthorizedAccessException)
        {
            DiagnosticLog.Write("[power] 使用默认战力权重 " + error.Message);
        }

        weights = Defaults.ToDictionary(p => p.Key, p => Math.Max(0, Number(rule, p.Key, p.Value)));
        var factors = (rule?["newPowerIndex"]?.ToString() ?? "").Split(';',
            StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
        roleFactors = factors.Length == 0 ? [1] : factors.Select(v =>
            double.TryParse(v, NumberStyles.Float, CultureInfo.InvariantCulture, out var factor)
                && double.IsFinite(factor) && factor >= 0 ? factor : 1).ToArray();
    }

    // 存档中混有整数、浮点数和数字字符串。避免在高频属性循环中依靠异常转换类型。
    private static double Number(JsonObject source, string key, double fallback = 0)
    {
        if (source?[key] is not JsonValue node) return fallback;
        if (node.TryGetValue<int>(out var integer)) return integer;
        if (node.TryGetValue<double>(out var value)) return double.IsFinite(value) ? value : fallback;
        return double.TryParse(node.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out value)
            && double.IsFinite(value) ? value : fallback;
    }

    private double RoleFactor(JsonObject role)
    {
        int id = GameConfigService.Integer(role?["charId"], 2001);
        int roleId = GameConfigService.Integer(role?["roleBaseId"], GetBaseRoleId(id));
        return roleFactors[Math.Clamp(roleId - 2001, 0, Math.Min(RoleSkills.Length, roleFactors.Length) - 1)];
    }

    // 人物面板按 UserVO 先逐项四舍五入。宠物保留真灵小数，合计时再取整。
    private int Score(string[] keys, Func<string, double> attribute, double factor = 1, bool roundPanel = false)
    {
        double total = 0;
        foreach (string key in keys)
        {
            double value = attribute(key);
            if (roundPanel) value = Math.Floor(value + 0.5);
            total += value * weights[key];
        }
        total *= factor;
        if (double.IsNaN(total) || total <= 0) return 0;
        return total >= int.MaxValue ? int.MaxValue : (int)Math.Round(total, MidpointRounding.AwayFromZero);
    }

    internal int FeatherScore(JsonObject feather, JsonObject role) =>
        Score(RoleKeys, key => Math.Max(0, ReadInt(feather, key, 0)), RoleFactor(role));

    internal readonly record struct Scores(int P1, int P2)
    {
        internal int Maximum => Math.Max(P1, P2);
        internal int Player(int number) => number switch { 1 => P1, 2 => P2, _ => 0 };

        internal JsonObject Attach(JsonObject reply, int player = 1)
        {
            reply["power"] = P1;
            reply["fightPower"] = Player(player);
            return reply;
        }
    }

    // 只有完整的查询协议需要复制阵法和光环。副本校验、礼包条件和局部刷新只取分数。
    internal Scores Refresh(JsonObject entry = null)
    {
        var wings = WingBonuses();
        int Calculate(string slot)
        {
            if (game.info[slot] is not JsonObject role) return 0;
            if (GameConfigService.Integer(role["charId"]) <= 0)
            {
                if (entry?[slot] is JsonObject empty) empty["fightPower"] = 0;
                return 0;
            }
            var passives = FairyBonuses(role);
            var stats = RoleAttributes(role, wings, passives);
            int score = Score(RoleKeys, key => stats[key], RoleFactor(role), roundPanel: true);
            if (entry?[slot] is JsonObject player)
            {
                player["fightPower"] = score;
                // 客户端会自行叠加装备、阵法等，只把翅膀激活和幻兽光环补入入档副本。
                foreach (string key in RoleKeys)
                {
                    double extra = wings.GetValueOrDefault(key) + passives.GetValueOrDefault(key);
                    if (extra != 0) player[key] = Number(role, key) + extra;
                }
            }
            return score;
        }

        var scores = new Scores(Calculate("p1"), Calculate("p2"));
        game.info["power"] = scores.P1;
        if (entry != null) entry["power"] = scores.P1;
        return scores;
    }

    internal JsonObject Response()
    {
        var scores = Refresh();
        var record = StoryPrototype.ActiveRecord(game);
        return scores.Attach(new JsonObject
        {
            ["code"]=200, ["p1"]=scores.P1, ["p2"]=scores.P2,
            ["normalAtkpoint"]=scores.P1, ["atkpoint"]=scores.P1,
            ["localStrong"]=new JsonObject
            {
                ["owner"] = $"{record?["_id"]}|{record?["__dataId"]}",
                ["formation"] = (game.info["formation"] as JsonObject)?.DeepClone() ?? new JsonObject(),
                ["halo"] = (game.info["halo"]?["bag"] as JsonObject)?.DeepClone() ?? new JsonObject()
            }
        });
    }
}
