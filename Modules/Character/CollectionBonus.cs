using System;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class CollectionBonus
{

	private static string S(JsonNode n)
	{
		return n?.ToString() ?? "";
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
	}

	private static JsonObject Obj(JsonNode n)
	{
		return n as JsonObject;
	}

	private static bool Marked(GameState s, JsonObject info)
	{
		JsonObject jsonObject = Obj(info?["__localMaxBuildV1"]);
		if (N(jsonObject?["version"]) != 1 || N(jsonObject?["charId"]) != N(info?["p1"]?["charId"]))
		{
			return false;
		}
		return StoryPrototype.ActiveRecord(s) is JsonObject jsonObject2 && S(jsonObject2["_id"]) == S(jsonObject["record"]) && S(jsonObject2["__dataId"]) == S(jsonObject["dataId"]);
	}

	internal static bool PurchaseRole(GameState s, int role, JsonObject row)
	{
		string text = S(row?["sell_type"]);
		if ((text == "equipment" || text == "fashion") && role >= 0 && role <= 8)
		{
			return true;
		}
		return (bool)FullMallContract.HasRole(s, role);
	}

	internal static void NormalizeBag(GameState s, JsonObject input)
	{
		RecordHandlerContract.NormalizeBeforeLocalMaxCollection(s, input);
		if (Marked(s, input) && input["bag"] is JsonObject jsonObject)
		{
			jsonObject["petBagMax"] = Math.Max(500, Obj(jsonObject["pet"])?.Count ?? 0);
		}
	}

	internal static JsonObject Entry(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.BuildClientEntryInfoBeforeLocalMaxCollection();
		JsonObject jsonObject2 = s.info;
		if (!Marked(s, jsonObject2))
		{
			return jsonObject;
		}
		if (jsonObject2["formation"] is JsonObject jsonObject3)
		{
			jsonObject["formation"] = jsonObject3.DeepClone();
		}
		if (jsonObject2["halo"] is JsonObject jsonObject4)
		{
			jsonObject["halo"] = jsonObject4.DeepClone();
		}
		JsonObject jsonObject5 = Obj(jsonObject["p1"]);
		if (jsonObject5 != null)
		{
			jsonObject5.Remove("formation");
			if (jsonObject5["halo"] is JsonObject jsonObject6)
			{
				jsonObject6["bag"] = new JsonObject();
			}
		}
		return jsonObject;
	}

	internal static bool IsLegacyRole(GameState game, JsonObject role) =>
		Marked(game, game.info) && N(role?["charId"]) == N(game.info["__localMaxBuildV1"]?["charId"]);
}
