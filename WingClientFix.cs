using System.Collections.Generic;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class WingClientFix
{
	private static void ConvertWing(JsonObject wing)
	{
		if (wing == null)
		{
			return;
		}
		// The client already receives all activation tiers in the role's base stats.
		if (IsWing(wing))
			foreach (string key in GameState.PowerAttributeNames) wing.Remove(key);
		JsonArray jsonArray = (wing["inlayInfo"] as JsonArray) ?? (wing["featherInfo"] as JsonArray);
		if (jsonArray == null && wing["inlay"] is JsonObject)
		{
			return;
		}
		JsonObject jsonObject = new JsonObject();
		if (jsonArray != null)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (item is JsonObject jsonObject2 && int.TryParse(jsonObject2["pos"]?.ToString(), out var result) && result >= 0 && result <= 5)
				{
					jsonObject[result.ToString()] = jsonObject2.DeepClone();
				}
			}
		}
		wing.Remove("inlayInfo");
		wing["inlay"] = jsonObject;
	}

	private static void ConvertEquipment(JsonNode player)
	{
		if (player is JsonObject jsonObject && jsonObject["equipments"] is JsonObject jsonObject2)
		{
			ConvertWing(jsonObject2["wing"] as JsonObject);
		}
	}

	private static bool IsWing(JsonObject item)
	{
		return item != null && (item["type"]?.ToString() == "wing" || item["part"]?.ToString() == "wing");
	}

	internal static JsonObject FindEquippedById(JsonObject current, object state, int id)
	{
		if (current != null || id <= 0)
		{
			return current;
		}
		JsonObject jsonObject = state.GetType().GetField("info", BindingFlags.Instance | BindingFlags.NonPublic)?.GetValue(state) as JsonObject;
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (((jsonObject?[propertyName] as JsonObject)?["equipments"] as JsonObject)?["wing"] is JsonObject jsonObject2)
			{
				if (int.TryParse(jsonObject2["id"]?.ToString(), out var result) && result == id)
				{
					return jsonObject2;
				}
				if (int.TryParse(jsonObject2["originalWingId"]?.ToString(), out var result2) && result2 == id)
				{
					return jsonObject2;
				}
			}
		}
		return null;
	}

	internal static void SetFeatherPower(GameState game, JsonObject response)
	{
		var weights = game.powerAttributeCatalog;
		int role = 0;
		if (int.TryParse(game.info["p1"]?["charId"]?.ToString(), out var character))
			role = System.Math.Clamp((int)GameState.GetBaseRoleId(character)-2001,0,GameState.RoleSkills.Length-1);

		void Fill(JsonNode node)
		{
			if (node is JsonArray array)
			{
				foreach (var child in array) Fill(child);
				return;
			}
			if (node is not JsonObject item) return;
			if ((item["type"]?.ToString()=="feather" || item["part"]?.ToString()=="feather") && item["id"]!=null)
			{
				double score=0;
				foreach (var key in GameState.PowerAttributeNames)
				{
					if (!int.TryParse(item[key]?.ToString(),out int amount) || amount<=0) continue;
					GameState.RolePowerWeightFallback.TryGetValue(key,out double fallback);
					score+=amount*System.Math.Max(0,weights.GetWeight(1,key,fallback));
				}
				item["power"]=GameState.ClampPowerToInt(score*weights.GetRoleFactor(1,role,1.0));
				return;
			}
			foreach (var pair in item)
				if (pair.Value is JsonObject or JsonArray) Fill(pair.Value);
		}

		var entry=response["info"];
		Fill(entry?["bag"]?["feather"]);
		Fill(entry?["bag"]?["wing"]);
		Fill(entry?["p1"]?["equipments"]?["wing"]);
		Fill(entry?["p2"]?["equipments"]?["wing"]);
		foreach (string key in new[]{"wing","wing1","feather","give","equip","oldEquip","newFeather","oldFeather"})
			Fill(response[key]);
	}

	internal static JsonObject Prepare(JsonObject response)
	{
		if (response == null)
		{
			return null;
		}
		JsonObject jsonObject = response["info"] as JsonObject;
		bool flag = response["wing"] is JsonObject || response["wing1"] is JsonObject || IsWing(response["equip"] as JsonObject);
		if (jsonObject != null)
		{
			if (jsonObject["bag"] is JsonObject jsonObject2 && jsonObject2["wing"] is JsonObject { Count: >0 })
			{
				flag = true;
			}
			if ((jsonObject["p1"] as JsonObject)?["equipments"] is JsonObject jsonObject4 && jsonObject4["wing"] is JsonObject)
			{
				flag = true;
			}
			if ((jsonObject["p2"] as JsonObject)?["equipments"] is JsonObject jsonObject5 && jsonObject5["wing"] is JsonObject)
			{
				flag = true;
			}
		}
		if (!flag)
		{
			return response;
		}
		JsonObject jsonObject6 = response.DeepClone().AsObject();
		ConvertWing(jsonObject6["wing"] as JsonObject);
		ConvertWing(jsonObject6["wing1"] as JsonObject);
		if (IsWing(jsonObject6["equip"] as JsonObject))
		{
			ConvertWing(jsonObject6["equip"] as JsonObject);
		}
		if (jsonObject6["info"] is JsonObject jsonObject7)
		{
			if (jsonObject7["bag"] is JsonObject jsonObject8 && jsonObject8["wing"] is JsonObject jsonObject9)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject9)
				{
					ConvertWing(item.Value as JsonObject);
				}
			}
			ConvertEquipment(jsonObject7["p1"]);
			ConvertEquipment(jsonObject7["p2"]);
		}
		return jsonObject6;
	}
}
