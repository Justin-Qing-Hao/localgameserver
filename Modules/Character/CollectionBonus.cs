using System;
using System.Collections.Generic;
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

	private static double D(JsonNode n)
	{
		double result;
		return (double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && double.IsFinite(result)) ? result : 0.0;
	}

	private static JsonObject Obj(JsonNode n)
	{
		return n as JsonObject;
	}

	private static JsonObject Table(GameState s, string name)
	{
		return (JsonObject)FullMallContract.Table(s, name);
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

	private static double Round(double n)
	{
		return Math.Floor(n + 0.50000001);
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

	private static JsonObject Row(GameState s, string table, JsonNode id)
	{
		return Obj(Table(s, table)[S(id)]);
	}

	private static double EquipmentValue(GameState s, JsonObject item, string attr)
	{
		string text = S(item["type"]);
		string text2 = S(item["part"]);
		double num = D(item[attr]);
		switch (text)
		{
		case "equipment":
			return (int)s.GetEquipmentAttributeTotal(item, attr);
		case "fashion":
		{
			if (N(item["expiredTime"], -1) != -1 && D(item["expiredTime"]) <= D(item["startTime"]))
			{
				return 0.0;
			}
			JsonObject jsonObject3 = Row(s, "Fashion", item["id"]);
			num = Round(num) + Round((double)(N(item["level"]) % 6) * D(jsonObject3?[attr + "Add"]));
			JsonObject jsonObject4 = Obj(Table(s, "FashionExtract")["1"]);
			if (jsonObject4 == null)
			{
				return num;
			}
			string[] array = S(jsonObject4["basicAtt"]).Split(';');
			int num2 = N(s.info["p1"]?["baoZhu"]?["lv"], N(item["baoZhuLv"]));
			if (num2 > 0 && num2 < array.Length && double.TryParse(array[num2], NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
			{
				num += Round(num * result);
			}
			return num;
		}
		case "wing":
		{
			JsonArray jsonArray = (item["featherInfo"] as JsonArray) ?? (item["inlayInfo"] as JsonArray);
			if (jsonArray != null)
			{
				foreach (JsonNode item2 in jsonArray)
				{
					if (item2 is JsonObject jsonObject5)
					{
						num += D(jsonObject5[attr]);
					}
				}
			}
			return num;
		}
		case "amulet":
		{
			JsonObject jsonObject = Obj(item["inlay"]);
			if (jsonObject != null)
			{
				foreach (KeyValuePair<string, JsonNode> item3 in jsonObject)
				{
					if (item3.Value is JsonObject jsonObject2)
					{
						num += D(jsonObject2[attr]);
					}
				}
			}
			return num;
		}
		default:
			return num;
		}
	}

	internal static double FashionSuit(GameState s, JsonObject role, string attr)
	{
		if (role["equipments"] is not JsonObject gear) return 0;
		var counts = new Dictionary<string,int>();
		string text = "";
		foreach (string slot in new[]{"fashionWeapon","fashionHelmet","fashionArmor"})
		{
			if (gear[slot] is not JsonObject part) continue;
			var id = N(s.FeatureTable("Fashion")[S(part["id"])]?["fashionSuitId"]);
			if (id <= 0) continue;
			string key = id.ToString(CultureInfo.InvariantCulture);
			counts[key] = counts.GetValueOrDefault(key)+1;
			if (counts[key] >= 2) text = key;
		}
		if (text.Length == 0) return 0;
		JsonObject jsonObject2 = Obj(s.FeatureTable("FashionSuit")[text]);
		if (jsonObject2 == null)
		{
			return 0.0;
		}
		string[] array2 = S(jsonObject2["attr"]).Split(';');
		string[] required = S(jsonObject2["fashionNum"]).Split(';');
		string[] array3 = S(jsonObject2["value"]).Split(';');
		double num3 = 0.0;
		for (int j = 0; j < array2.Length && j < array3.Length; j++)
		{
			if (j >= required.Length || !int.TryParse(required[j],out int pieces) || counts[text] < pieces) continue;
			string[] array4 = array2[j].Split(',');
			string[] array5 = array3[j].Split(',');
			for (int k = 0; k < array4.Length && k < array5.Length; k++)
			{
				if (array4[k] == attr && double.TryParse(array5[k], NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
				{
					num3 += result;
				}
			}
		}
		string[] array6 = S(Obj(s.FeatureTable("FashionExtract")["1"])?["suitAtt"]).Split(';');
		int num4 = N(role["baoZhu"]?["lv"]);
		if (num4 >= 0 && num4 < array6.Length && double.TryParse(array6[num4], NumberStyles.Float, CultureInfo.InvariantCulture, out var result2))
		{
			num3 += Round(num3 * result2);
		}
		return num3;
	}

	internal static double RoleAttribute(GameState s, JsonObject role, string attr)
	{
		JsonObject jsonObject = s.info;
		if (!Marked(s, jsonObject) || role == null || N(role["charId"]) != N(jsonObject["__localMaxBuildV1"]?["charId"]))
		{
			return (double)s.GetEffectiveRoleAttributeBeforeLocalMaxCollection(role, attr);
		}
		bool flag = attr.EndsWith("Resist", StringComparison.Ordinal);
		double num = (flag ? D(role[attr]) : Math.Max(0.0, D(role[attr])));
		JsonObject jsonObject2 = Row(s, "Role", role["charId"]);
		num += (flag ? D(jsonObject2?[attr]) : ((double)Math.Max(0, N(role["level"]) - 1) * D(jsonObject2?[attr + "Add"])));
		JsonObject jsonObject3 = Obj(role["equipments"]);
		if (jsonObject3 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject3)
			{
				if (item2.Key != "pet" && item2.Key != "fairy" && item2.Value is JsonObject item)
				{
					num += EquipmentValue(s, item, attr);
				}
			}
			num += FashionSuit(s, role, attr);
		}
		JsonObject jsonObject4 = Obj(jsonObject["formation"]);
		if (jsonObject4 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item3 in jsonObject4)
			{
				if (item3.Value is JsonObject jsonObject5)
				{
					num += D(jsonObject5[attr]);
				}
			}
		}
		JsonObject jsonObject6 = Obj(jsonObject["halo"]?["bag"]);
		if (jsonObject6 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item4 in jsonObject6)
			{
				if (item4.Value is JsonObject jsonObject7)
				{
					num += D(jsonObject7[attr]);
				}
			}
		}
		JsonObject jsonObject8 = Obj(role["secretSkill"]);
		if (jsonObject8 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item5 in jsonObject8)
			{
				JsonObject jsonObject9 = Obj(item5.Value);
				if (jsonObject9 == null)
				{
					continue;
				}
				foreach (KeyValuePair<string, JsonNode> item6 in jsonObject9)
				{
					JsonObject jsonObject10 = Obj(item6.Value);
					if (jsonObject10 != null && N(jsonObject10["equip"]) == 1)
					{
						num += Round(D(jsonObject10[attr]));
					}
				}
			}
		}
		return flag ? num : Math.Max(0.0, num);
	}

	private static JsonObject Relic(GameState P_0, JsonObject P_1)
	{
		string text = S(P_1?["entityId"]);
		if (text == "")
		{
			text = (string)P_0.pendingMagicWeaponEntityId;
		}
		return P_0.Equipment.FindMagicWeapon(text) as JsonObject;
	}

	internal static int NativeRelicCap(GameState P_0, JsonObject P_1)
	{
		JsonObject jsonObject = Row(P_0, "Magicweapon", Relic(P_0, P_1)?["id"]);
		double num = 0.0;
		string[] array = S(jsonObject?["growthRate"]).Replace(",", ";").Split(';');
		foreach (string s in array)
		{
			if (double.TryParse(s, NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
			{
				num = Math.Max(num, result);
			}
		}
		return Math.Max(1, (int)num);
	}

	internal static string NativeRelicElements(GameState P_0, JsonObject P_1)
	{
		JsonObject jsonObject = Relic(P_0, P_1);
		int num = N(Row(P_0, "Magicweapon", jsonObject?["id"])?["quality"], N(jsonObject?["quality"]));
		int num2 = Math.Clamp(N(Obj(Table(P_0, "MagicweaponEments")[num.ToString(CultureInfo.InvariantCulture)])?["num"], 1), 1, 5);
		List<int> list = new List<int>();
		string[] array = S(jsonObject?["fiveElements"]).Replace(";", ",").Split(',');
		foreach (string s in array)
		{
			if (int.TryParse(s, out var result) && result >= 1 && result <= 5 && !list.Contains(result) && list.Count < num2)
			{
				list.Add(result);
			}
		}
		for (int j = 1; j <= 5; j++)
		{
			if (list.Count >= num2)
			{
				break;
			}
			if (!list.Contains(j))
			{
				list.Add(j);
			}
		}
		return string.Join(",", list);
	}
}
