using System;
using System.Collections.Generic;
using System.Globalization;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class BlessingRewards
{

	private const string Key = "__localFlsBlessingsV1";

	private static object Prop(object s, string n)
	{
		return s.GetType().GetProperty(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : 0;
	}

	private static long L(JsonNode n)
	{
		long result;
		return long.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : 0;
	}

	private static double D(JsonNode n)
	{
		double result;
		return (double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && double.IsFinite(result)) ? result : 0.0;
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
	}

	private static JsonObject Rules(GameState s)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, "LocalDailyRules");
	}

	private static string Owner(GameState s)
	{
		return (!(StoryPrototype.ActiveRecord(s) is JsonObject jsonObject)) ? "" : (S(jsonObject["_id"]) + "|" + S(jsonObject["__dataId"]));
	}

	private static JsonObject State(GameState s)
	{
		JsonNode jsonNode = s.info["__localFlsBlessingsV1"];
		if (jsonNode == null)
		{
			return null;
		}
		if (!(jsonNode is JsonObject jsonObject) || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s) || !(jsonObject["entries"] is JsonObject))
		{
			throw new InvalidOperationException("Blessing save ownership");
		}
		return jsonObject;
	}

	private static JsonObject Writable(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			if (Owner(s) == "")
			{
				throw new InvalidOperationException("No active blessing save");
			}
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s),
				["entries"] = new JsonObject()
			};
			s.info["__localFlsBlessingsV1"] = jsonObject;
		}
		return jsonObject;
	}

	internal static bool ApplyItem(GameState s, int id)
	{
		if (s.FeatureTable("BuffScene")[id.ToString()] is not JsonObject row ||
			N(row["id"]) != id || N(row["type"]) <= 0 || N(row["effectType"]) <= 0 ||
			N(row["continueTime"]) is <= 0 or > 1440 || N(row["sameIdProcessing"]) != 1)
			return false;

		Sync(s);
		var entries = Writable(s)["entries"].AsObject();
		string slot = "item:" + N(row["type"]);
		long start = Math.Max(Now(), L(entries[slot]?["endTime"]));
		entries[slot] = new JsonObject {
			["buffId"] = id, ["cnt"] = 1, ["type"] = N(row["type"]),
			["effectType"] = N(row["effectType"]),
			["endTime"] = checked(start + 60000L * N(row["continueTime"]))
		};
		Sync(s);
		return true;
	}

	private static bool Known(JsonObject rules, JsonNode buff, HashSet<int> itemIds)
	{
		return itemIds.Contains(N(buff?["buffId"])) || rules["blessingEffects"]?[S(buff?["buffId"])] != null;
	}

	internal static bool Sync(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			return false;
		}
		JsonObject jsonObject2 = (JsonObject)jsonObject["entries"];
		List<string> list = new List<string>();
		var itemIds = new HashSet<int>();
		foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
		{
			if (item.Key.StartsWith("item:", StringComparison.Ordinal))
				itemIds.Add(N(item.Value?["buffId"]));
			if (L(item.Value?["endTime"]) <= Now())
			{
				list.Add(item.Key);
			}
		}
		foreach (string item2 in list)
		{
			jsonObject2.Remove(item2);
		}
		JsonArray jsonArray = new JsonArray();
		JsonObject rules = Rules(s);
		JsonNode jsonNode = s.info["buffs"];
		if (jsonNode is JsonArray jsonArray2)
		{
			foreach (JsonNode item3 in jsonArray2)
			{
				if (!Known(rules, item3, itemIds))
				{
					jsonArray.Add(item3?.DeepClone());
				}
			}
		}
		else if (jsonNode is JsonObject jsonObject3)
		{
			foreach (KeyValuePair<string, JsonNode> item4 in jsonObject3)
			{
				if (!Known(rules, item4.Value, itemIds))
				{
					jsonArray.Add(item4.Value?.DeepClone());
				}
			}
		}
		else if (jsonNode != null)
		{
			throw new InvalidOperationException("Unsupported buff list shape");
		}
		foreach (KeyValuePair<string, JsonNode> item5 in jsonObject2)
		{
			jsonArray.Add(item5.Value.DeepClone());
		}
		bool result = S(jsonNode) != S(jsonArray) || list.Count > 0;
		s.info["buffs"] = jsonArray;
		return result;
	}

	internal static JsonArray Award(GameState s, int mid, int score)
	{
		if (score < 0 || score > 9999)
		{
			throw new InvalidOperationException("Invalid blessing score");
		}
		JsonObject jsonObject = Rules(s);
		if (!(jsonObject["blessingRewards"]?[mid.ToString()] is JsonObject jsonObject2))
		{
			throw new InvalidOperationException("No blessing reward rule");
		}
		string[] array = S(jsonObject2["integral"]).Split(';');
		string[] array2 = S(jsonObject2["buffSceneId"]).Split(';');
		if (array.Length != array2.Length)
		{
			throw new InvalidOperationException("Blessing reward shape");
		}
		int num = 0;
		for (int i = 0; i < array.Length; i++)
		{
			if (score <= int.Parse(array[i], CultureInfo.InvariantCulture))
			{
				num = int.Parse(array2[i], CultureInfo.InvariantCulture);
				break;
			}
		}
		Sync(s);
		checked
		{
			if (num > 0)
			{
				if (!(jsonObject["blessingEffects"]?[num.ToString()] is JsonObject jsonObject3))
				{
					throw new InvalidOperationException("Missing blessing effect");
				}
				int num2 = N(jsonObject3["continueTime"]);
				if (num2 <= 0 || num2 > 1440)
				{
					throw new InvalidOperationException("Unsupported blessing duration");
				}
				JsonObject value = new JsonObject
				{
					["buffId"] = num,
					["cnt"] = 1,
					["effectType"] = N(jsonObject3["effectType"]),
					["type"] = N(jsonObject3["type"]),
					["endTime"] = Now() + unchecked((long)num2) * 60000L
				};
				((JsonObject)Writable(s)["entries"])[S(jsonObject3["effectType"])] = value;
			}
			Sync(s);
			return (s.info["buffs"] is JsonArray jsonArray) ? ((JsonArray)jsonArray.DeepClone()) : new JsonArray();
		}
	}

	internal static double ItemBonus(GameState s, int kind, bool pet = false)
	{
		if (State(s)?["entries"] is not JsonObject entries) return 0;
		double bonus = 0;
		foreach (var pair in entries)
		{
			if (!pair.Key.StartsWith("item:", StringComparison.Ordinal) ||
				N(pair.Value["effectType"]) != kind || L(pair.Value["endTime"]) <= Now()) continue;
			var row = s.FeatureTable("BuffScene")[S(pair.Value["buffId"])];
			if (row != null && (N(row["effectTarget"]) == 2) == pet)
				bonus += Math.Clamp(D(row["buffEffect"]), 0, 1);
		}
		return bonus;
	}

	internal static double Bonus(GameState s, int kind)
	{
		double items = ItemBonus(s, kind);
		JsonNode jsonNode = State(s)?["entries"]?[kind.ToString()];
		if (jsonNode == null || L(jsonNode["endTime"]) <= Now())
		{
			return items;
		}
		return items + Math.Clamp(D((Rules(s)["blessingEffects"]?[S(jsonNode["buffId"])])?["buffEffect"]), 0.0, 1.0);
	}

	private static int Count(int count, double bonus)
	{
		double num = Math.Ceiling((double)count * (1.0 + bonus));
		if (num < 0.0 || num > 2147483647.0)
		{
			throw new InvalidOperationException("Blessing count overflow");
		}
		return (int)num;
	}

	private static object GetRow(object catalog, int id)
	{
		object[] array = new object[2] { id, null };
		return ((bool)catalog.GetType().GetMethod("TryGet", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(catalog, array)) ? array[1] : null;
	}

	private static int Select(object row, bool equipment, uint seed, double bonus)
	{
		string name = (equipment ? "SelectEquipment" : "SelectItem");
		if (bonus <= 0.0)
		{
			return (int)row.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(row, new object[1] { seed });
		}
		int[] array = (int[])Prop(row, equipment ? "EquipmentIds" : "ItemIds");
		double[] array2 = (double[])Prop(row, equipment ? "EquipmentProbabilities" : "ItemProbabilities");
		bool flag = array2.Length != 0;
		double num = 0.0;
		for (int i = 0; i < array2.Length; i++)
		{
			if (!double.IsFinite(array2[i]) || array2[i] < 0.0 || array2[i] > 1.0)
			{
				flag = false;
			}
			if (i < array.Length)
			{
				num += array2[i];
			}
		}
		flag = flag && num <= 1.000001;
		if (!flag && array2.Length != array.Length)
		{
			return (int)row.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(row, new object[1] { seed });
		}
		if (!flag)
		{
			num = 0.0;
			double[] array3 = array2;
			foreach (double num2 in array3)
			{
				if (double.IsFinite(num2))
				{
					num += Math.Max(0.0, num2);
				}
			}
			if (num <= 0.0)
			{
				return (int)row.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(row, new object[1] { seed });
			}
		}
		double[] array4 = new double[array.Length];
		double num3 = 0.0;
		for (int k = 0; k < array.Length && k < array2.Length; k++)
		{
			if (array[k] > 0)
			{
				array4[k] = (flag ? array2[k] : (Math.Max(0.0, array2[k]) / num));
				num3 += array4[k];
			}
		}
		if (num3 <= 0.0)
		{
			return 0;
		}
		double num4 = Math.Min(1.0, num3 * (1.0 + bonus)) / num3;
		for (int l = 0; l < array4.Length; l++)
		{
			array4[l] *= num4;
		}
		return (int)row.GetType().GetMethod("Select", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[3] { array, array4, seed });
	}

	private static void Add(GameState s, JsonArray drops, int monster, int index, string type, string subtype, int count)
	{
		if (count > 0)
		{
			drops.Add((JsonObject)GameState.CreateDrop(drops.Count, monster, index, type, subtype, count));
		}
	}

	internal static JsonArray BuildDrops(GameState s, int mid, int rnd)
	{
		double num = Bonus(s, 101);
		double num2 = Bonus(s, 102);
		double num3 = Bonus(s, 103);
		if (num <= 0.0)
		{
			JsonArray jsonArray = (JsonArray)s.BuildCopyDropsBeforeLocalBlessing(mid, rnd);
			if (num2 > 0.0 || num3 > 0.0)
			{
				foreach (JsonNode item in jsonArray)
				{
					if (S(item?["type"]) == "coin")
					{
						string text = S(item["subType"]);
						if (text == "exp" && num3 > 0.0)
						{
							item["count"] = Count(N(item["count"]), num3);
						}
						else if (text == "spirit" && num2 > 0.0)
						{
							item["count"] = Count(N(item["count"]), num2);
						}
					}
				}
			}
			return jsonArray;
		}
		JsonArray jsonArray2 = new JsonArray();
		object row = GetRow(s.dungeonCatalog, mid);
		if (row == null)
		{
			return jsonArray2;
		}
		int[] array = (int[])Prop(row, "MonsterIds");
		int[] array2 = (int[])Prop(row, "MonsterCounts");
		int[][] array3 = (int[][])Prop(row, "DropIds");
		for (int i = 0; i < array.Length; i++)
		{
			int num4 = array[i];
			int num5 = ((i < array2.Length) ? Math.Clamp(array2[i], 0, 999) : 0);
			num5 = (int)StageContract.ScaleCount(s, mid, num4, num5);
			if (num4 <= 0 || num5 <= 0)
			{
				continue;
			}
			int[] array4 = ((i < array3.Length) ? array3[i] : Array.Empty<int>());
			for (int j = 0; j < num5; j++)
			{
				int[] array5 = array4;
				foreach (int num6 in array5)
				{
					object row2 = (GetRow(s.dropCatalog, num6) as DropDefinition)?.ForStage(s, mid);
					if (row2 == null)
					{
						continue;
					}
					uint num7 = (uint)GameState.StableHash(new int[5] { rnd, mid, num4, j, num6 });
					Add(s, jsonArray2, num4, j, "coin", "exp", Count((int)Prop(row2, "Exp"), num3));
					Add(s, jsonArray2, num4, j, "coin", "spirit", Count((int)Prop(row2, "Spirit"), num2));
					int num8 = Math.Clamp((int)Prop(row2, "ItemMaxNum"), 0, 10);
					for (int l = 0; l < num8; l++)
					{
						int num9 = Select(row2, equipment: false, num7 + (uint)l, num);
						if (num9 > 0)
						{
							Add(s, jsonArray2, num4, j, "item", num9.ToString(CultureInfo.InvariantCulture), 1);
						}
					}
					num8 = Math.Clamp((int)Prop(row2, "EquipMaxNum"), 0, 10);
					for (int m = 0; m < num8; m++)
					{
						int num10 = Select(row2, equipment: true, num7 + 1000 + (uint)m, num);
						if (num10 > 0)
						{
							Add(s, jsonArray2, num4, j, "equipment", num10.ToString(CultureInfo.InvariantCulture), 1);
						}
					}
				}
			}
		}
		return jsonArray2;
	}
}
