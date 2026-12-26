using System;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>统一余额读写。切档和回滚会替换 user、info，因此每次操作都从当前状态取值。</summary>
internal sealed class CurrencyService(GameState state)
{
    private JsonObject Info => state.info;
    private JsonObject User => state.user;

    internal const long MaxSpirit = 9007199254740991L;
    internal long Spirit => long.TryParse(Info["p1"]?["spirit"]?.ToString(), out var value)
        ? value : SavedSpirit(User);

    // Flash 可精确表示到 2^53-1。旧玩法用 int 做差额扣款，超出 int 时只暴露计算基数。
    internal int SpiritForCosts => Spirit > int.MaxValue ? 1_000_000_000 : (int)Spirit;

    internal void SetSpirit(long value)
    {
        if (value < 0 || value > MaxSpirit) throw new ArgumentOutOfRangeException(nameof(value));
        JsonNode amount = value <= int.MaxValue ? JsonValue.Create((int)value) : JsonValue.Create(value);
        User["jingshu"] = amount;
        Info["jingshu"] = amount.DeepClone();
        Info["spirit"] = amount.DeepClone();
        if (Info["p1"] is JsonObject role) role["spirit"] = amount.DeepClone();
    }

    internal int Get(string kind) => kind switch
    {
        "ticket" or "yuanbao" => ReadInt(User, kind, 0),
        "baoquan" => ReadInt(User, kind, ReadInt(Info, kind, 0)),
        "spirit" => SpiritForCosts,
        "haloMoney" => ReadInt(Info["halo"] as JsonObject, kind, 0),
        "fairyMoney" => FairyBalance(Info),
        "gutou" => Math.Max(0, Integer(Info[kind]) ?? Integer(Info["p1"]?[kind]) ?? 0),
        "trialStone" or "lingyu" => TrialBalance(kind),
        _ => 0
    };

    private static int? Integer(JsonNode node) =>
        decimal.TryParse(node?.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out var value)
        && value >= int.MinValue && value <= int.MaxValue && value == decimal.Truncate(value) ? (int)value : null;

    internal static int FairyBalance(JsonObject info)
    {
        int? balance = Integer(info["fairyMoney"]);
        return balance is >= 0 ? balance.Value : Math.Max(0, Integer(info["p1"]?["fairyMoney"]) ?? 0);
    }

    private int TrialBalance(string kind)
    {
        var node = Info[kind] ?? Info["petDungeonSetting"]?[kind] ?? Info["p1"]?[kind];
        if (node == null) return 0;
        int? balance = Integer(node);
        return balance is >= 0 ? balance.Value : throw new InvalidDataException("试炼货币数据无效");
    }

    internal void Set(string kind, int value)
    {
        var role = Info["p1"] as JsonObject;
        if (value < 0 && kind is ("trialStone" or "lingyu" or "gutou"))
            throw new ArgumentOutOfRangeException(nameof(value));
        value = Math.Max(0, value);
        switch (kind)
        {
            case "ticket":
                User[kind] = value;
                Info[kind] = value;
                Info["pointTicket"] = value;
                if (role != null) role["pointTicket"] = value;
                break;
            case "yuanbao":
            case "baoquan":
                User[kind] = value;
                Info[kind] = value;
                if (role != null) role[kind] = value;
                break;
            case "spirit":
                SetSpirit(Spirit - SpiritForCosts + value);
                break;
            case "haloMoney":
                (Info["halo"] ??= new JsonObject())[kind] = value;
                if (role != null) (role["halo"] ??= new JsonObject())[kind] = value;
                break;
            case "fairyMoney":
            case "gutou":
                Info[kind] = value;
                break;
            case "trialStone":
            case "lingyu":
                Info[kind] = value;
                if (role != null) role[kind] = value;
                if (Info["p2"] is JsonObject partner) partner[kind] = value;
                if (Info["petDungeonSetting"] is JsonObject trial) trial[kind] = value;
                break;
            default:
                throw new InvalidDataException($"不支持的货币 {kind}");
        }
    }

    internal bool TrySpend(string kind, int cost)
    {
        if (cost < 0) throw new ArgumentOutOfRangeException(nameof(cost));
        if (kind == "spirit")
        {
            if (Spirit < cost) return false;
            SetSpirit(Spirit - cost);
            return true;
        }
        int balance = Get(kind);
        if (balance < cost) return false;
        Set(kind, balance - cost);
        return true;
    }

    internal void Credit(string kind, int amount)
    {
        if (amount < 0) throw new ArgumentOutOfRangeException(nameof(amount));
        if (kind == "spirit") SetSpirit(checked(Spirit + amount));
        else Set(kind, checked(Get(kind) + amount));
    }
}
