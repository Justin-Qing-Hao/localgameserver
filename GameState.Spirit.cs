using System;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    internal const long MaxExactSpirit = 9007199254740991L;
    internal long SpiritBalance => long.TryParse(info["p1"]?["spirit"]?.ToString(),out var value)
        ? value : SavedSpirit(user);

    internal static long SavedSpirit(JsonObject account) =>
        long.TryParse(account["jingshu"]?.ToString(),out var value) ? value : 0;

    internal void StoreSpirit(long value)
    {
        if (value < 0 || value > MaxExactSpirit) throw new ArgumentOutOfRangeException(nameof(value));
        JsonNode amount = value <= int.MaxValue ? JsonValue.Create((int)value) : JsonValue.Create(value);
        user["jingshu"] = amount;
        info["jingshu"] = amount.DeepClone();
        info["spirit"] = amount.DeepClone();
        if (info["p1"] is JsonObject role) role["spirit"] = amount.DeepClone();
    }

    // Legacy cost handlers read an int and write back that value plus or minus a delta.
    internal int SpiritForCosts => SpiritBalance > int.MaxValue ? 1000000000 : (int)SpiritBalance;
}
