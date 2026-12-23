using System;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>只覆盖当前物品、当前品阶的范围。进阶或升星换 ID 后自动使用新配置。</summary>
internal readonly record struct WashLimits(int Min, int Max)
{
    private const string Property = "__washLimits";
    internal static int Ceiling(string field) => field switch
    {
        "growthRate" => 10000,
        "physical" or "bone" or "capacity" => 100,
        _ when field.EndsWith("Qualification", StringComparison.Ordinal) => 100000,
        _ => 1000000
    };

    internal static WashLimits Get(JsonObject item, string field, int min, int max)
    {
        if (item?[Property] is JsonObject ranges && ranges["id"]?.ToString() == item["id"]?.ToString()
            && ranges[field] is JsonObject limit)
        {
            int lo = ReadInt(limit, "min", -1), hi = ReadInt(limit, "max", -1);
            if (lo >= 0 && lo <= hi && hi <= Ceiling(field)) return new(lo, hi);
        }
        return new(min, max);
    }

    internal static int Roll(JsonObject item, string key, int min, int max)
    {
        var range = Get(item, key, min, max);
        return Random.Shared.Next(range.Min, range.Max + 1);
    }

    internal void Store(JsonObject item, string key, bool reset)
    {
        if (item[Property] is not JsonObject obj || obj["id"]?.ToString() != item["id"]?.ToString())
            item[Property] = obj = new JsonObject { ["id"] = item["id"].DeepClone() };
        if (reset) obj.Remove(key);
        else obj[key] = new JsonObject { ["min"] = Min, ["max"] = Max };
        if (obj.Count == 1) item.Remove(Property);
    }
}
