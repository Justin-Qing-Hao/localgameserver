using System.Text.Json.Nodes;

internal static class MallShelfContract
{
    internal static JsonObject Handle(object s, JsonObject q)
    {
        JsonObject table = null;
        try { table = MarketplaceSpecialGrant.Table(s, "MallShelf"); } catch { }

        JsonArray rows = table?["rows"] as JsonArray;
        if (rows == null)
        {
            rows = new JsonArray();
            if (table?["rows"] is JsonObject map)
            {
                foreach (var kv in map) { rows.Add(kv.Value?.DeepClone()); }
            }
        }
        return new JsonObject
        {
            ["code"] = 200,
            ["version"] = table?["version"]?.DeepClone() ?? JsonValue.Create(1),
            ["rows"] = rows.DeepClone()
        };
    }
}