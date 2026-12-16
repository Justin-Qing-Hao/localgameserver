using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class StriveGiftHandlerContract
{

	private const string Before = "HandleCoreBeforeLocalStriveGifts";

	private static string S(JsonNode value)
	{
		return (value == null) ? "" : value.ToString();
	}

	private static int N(JsonNode value, int fallback = 0)
	{
		decimal result;
		return (value != null && decimal.TryParse(S(value), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
	}

	private static bool Positive(JsonNode value)
	{
		return S(value) == "true" || N(value) > 0;
	}

	private static JsonObject O(JsonNode value)
	{
		return value as JsonObject;
	}

	private static string Key(int id)
	{
		return id.ToString(CultureInfo.InvariantCulture);
	}

	private static bool IsGroup(int id)
	{
		return id >= 2021 && id <= 2023;
	}

	private static bool IsShop(int id)
	{
		return id >= 99107 && id <= 99109;
	}

	private static int ShopFor(int id)
	{
		return 99107 + id - 2021;
	}

	private static int RewardFor(int id)
	{
		return 8212 + id - 2021;
	}

	private static JsonObject Error(string text)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = text,
			["msg"] = text
		};
	}

	private static JsonObject Ensure(JsonObject parent, string key)
	{
		JsonObject jsonObject = O(parent[key]);
		if (jsonObject == null)
		{
			if (parent[key] != null)
			{
				throw new InvalidDataException("Invalid strive gift state: " + key);
			}
			jsonObject = (JsonObject)(parent[key] = new JsonObject());
		}
		return jsonObject;
	}

	private static JsonObject Table(GameState state, string name)
	{
		string path = (string)state.featureConfigRoot;
		string text = Path.Combine(path, name + ".json");
		string text2 = Path.Combine(path, "game-config", name + ".json");
		if (!File.Exists(text) && File.Exists(text2))
		{
			text = text2;
		}
		Type type = state.GetType().Assembly.GetType("ConfigFiles");
		JsonObject jsonObject = O(JsonNode.Parse((string)type.GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })));
		if (jsonObject == null)
		{
			throw new InvalidDataException("Invalid strive gift configuration: " + name);
		}
		return jsonObject;
	}

	private static bool Active(GameState state)
	{
		JsonObject jsonObject = (JsonObject)state.user;
		JsonArray jsonArray = jsonObject["records"] as JsonArray;
		int num = N(jsonObject["__activeSlot"], -1);
		return jsonArray != null && num >= 0 && num < jsonArray.Count && O(jsonArray[num]) != null && N(jsonArray[num]["status"]) != 0 && O(state.info["p1"]) != null;
	}

	private static string Eligibility(JsonObject info)
	{
		JsonObject jsonObject = O(info["p1"]);
		JsonObject jsonObject2 = O(info["p2"]);
		if (Math.Max(N(jsonObject?["level"]), N(jsonObject2?["level"])) < 6)
		{
			return "角色达到6级后可领取奋进礼包";
		}
		bool flag = false;
		if (info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				JsonObject jsonObject3 = O(item);
				if (jsonObject3 != null && N(jsonObject3["id"]) == 3 && N(jsonObject3["passNum"]) > 0)
				{
					flag = true;
				}
			}
		}
		if (!flag)
		{
			return "通关昆仑宫后可领取奋进礼包";
		}
		JsonObject jsonObject4 = O(info["task"]);
		JsonArray jsonArray2 = ((jsonObject4 == null) ? null : (jsonObject4["quest"] as JsonArray));
		if (jsonArray2 == null)
		{
			jsonArray2 = info["quest"] as JsonArray;
		}
		if (jsonArray2 != null)
		{
			foreach (JsonNode item2 in jsonArray2)
			{
				JsonObject jsonObject5 = O(item2);
				if (jsonObject5 != null && N(jsonObject5["id"]) == 1 && N(jsonObject5["status"]) == 3)
				{
					return null;
				}
			}
		}
		return "完成并提交前置主线任务后可领取奋进礼包";
	}

	private static JsonObject Ledger(JsonObject info)
	{
		JsonObject jsonObject = O(info["__localStriveGifts"]);
		if (jsonObject != null && N(jsonObject["version"], 1) != 1)
		{
			throw new InvalidDataException("Unknown strive gift ledger version");
		}
		if (jsonObject == null && info["__localStriveGifts"] != null)
		{
			throw new InvalidDataException("Invalid strive gift ledger");
		}
		return jsonObject;
	}

	private static bool Purchased(JsonObject counts, string key)
	{
		JsonNode value = counts?[key];
		JsonObject jsonObject = O(value);
		return (jsonObject == null) ? Positive(value) : Positive(jsonObject["buyCount"]);
	}

	private static string ClaimedSource(JsonObject info, int id)
	{
		string propertyName = Key(id);
		string key = Key(ShopFor(id));
		JsonObject jsonObject = Ledger(info);
		JsonObject jsonObject2 = ((jsonObject == null) ? null : O(jsonObject["claimed"]));
		if (jsonObject != null && jsonObject["claimed"] != null && jsonObject2 == null)
		{
			throw new InvalidDataException("Invalid strive gift claims");
		}
		JsonNode value = jsonObject2?[propertyName];
		JsonObject jsonObject3 = O(value);
		if (Positive(value) || (jsonObject3 != null && Positive(jsonObject3["claimed"])))
		{
			return "ledger";
		}
		JsonObject jsonObject4 = O(info["activity"]);
		if (info["activity"] != null && jsonObject4 == null)
		{
			throw new InvalidDataException("Invalid activity state");
		}
		if (jsonObject4 != null && Positive(jsonObject4[propertyName]))
		{
			return "legacyActivity";
		}
		if (Purchased(O(info["shop"]), key))
		{
			return "legacyShop";
		}
		JsonObject jsonObject5 = O(info["everyDaySetting"]);
		JsonObject jsonObject6 = O(info["everyWeekSetting"]);
		if (Purchased((jsonObject5 == null) ? null : O(jsonObject5["shopBuyCount"]), key))
		{
			return "legacyDayShop";
		}
		if (Purchased((jsonObject6 == null) ? null : O(jsonObject6["shopBuyCount"]), key))
		{
			return "legacyWeekShop";
		}
		return null;
	}

	private static bool Mark(JsonObject info, int id, string source)
	{
		bool result = false;
		string propertyName = Key(id);
		JsonObject jsonObject = Ensure(info, "__localStriveGifts");
		if (N(jsonObject["version"]) != 1)
		{
			jsonObject["version"] = 1;
			result = true;
		}
		JsonObject jsonObject2 = Ensure(jsonObject, "claimed");
		JsonObject jsonObject3 = O(jsonObject2[propertyName]);
		if (jsonObject3 == null || !Positive(jsonObject3["claimed"]))
		{
			jsonObject2[propertyName] = new JsonObject
			{
				["claimed"] = true,
				["source"] = source,
				["rewardId"] = RewardFor(id),
				["shopId"] = ShopFor(id),
				["recordedAtUtc"] = DateTimeOffset.UtcNow.ToString("O", CultureInfo.InvariantCulture)
			};
			result = true;
		}
		JsonObject jsonObject4 = Ensure(info, "activity");
		if (!Positive(jsonObject4[propertyName]))
		{
			jsonObject4[propertyName] = 1;
			result = true;
		}
		return result;
	}

	private static bool NormalizeLegacy(JsonObject info)
	{
		bool flag = false;
		for (int i = 2021; i <= 2023; i++)
		{
			string text = ClaimedSource(info, i);
			if (text != null)
			{
				flag = Mark(info, i, text) | flag;
			}
		}
		return flag;
	}

	private static JsonObject RewardRow(GameState state, int id)
	{
		JsonObject jsonObject = Table(state, "LocalStriveGiftRules");
		if (N(jsonObject["version"]) != 1 || N(jsonObject["claimLimit"]) != 1 || S(jsonObject["permanent"]) != "true" || S(jsonObject["paidPurchase"]) != "false")
		{
			throw new InvalidDataException("Invalid local strive gift rules");
		}
		JsonObject jsonObject2 = O(jsonObject["groups"]);
		JsonObject jsonObject3 = ((jsonObject2 == null) ? null : O(jsonObject2[Key(id)]));
		if (jsonObject3 == null || N(jsonObject3["id"]) != id || N(jsonObject3["shopId"]) != ShopFor(id) || N(jsonObject3["rewardId"]) != RewardFor(id))
		{
			throw new InvalidDataException("Strive gift mapping mismatch");
		}
		JsonObject jsonObject4 = O(jsonObject3["reward"]);
		if (jsonObject4 == null || N(jsonObject4["id"]) != RewardFor(id) || S(jsonObject4["type"]) != "item")
		{
			throw new InvalidDataException("Invalid strive gift reward");
		}
		return jsonObject4;
	}

	private static void Delta(Dictionary<int, long> quantities, int id, long count)
	{
		quantities.TryGetValue(id, out var value);
		quantities[id] = checked(value + count);
	}

	internal static Dictionary<int, long> Quantities(JsonObject info)
	{
		JsonObject jsonObject = O(info["bag"]);
		if (jsonObject == null || O(jsonObject["item"]) == null)
		{
			throw new InvalidDataException("Missing item bag");
		}
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		string[] array = new string[2] { "item", "cardItem" };
		foreach (string propertyName in array)
		{
			JsonObject jsonObject2 = O(jsonObject[propertyName]);
			if (jsonObject2 == null)
			{
				if (jsonObject[propertyName] != null)
				{
					throw new InvalidDataException("Invalid item bucket");
				}
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				JsonObject jsonObject3 = O(item.Value);
				int num = N(jsonObject3?["id"]);
				int num2 = N(jsonObject3?["count"], -1);
				if (num < 1 || num2 < 0)
				{
					throw new InvalidDataException("Invalid item stack");
				}
				Delta(dictionary, num, num2);
			}
		}
		return dictionary;
	}

	private static JsonArray Rewards(JsonObject row, JsonObject props)
	{
		string[] array = S(row["subType"]).Split(',');
		string[] array2 = S(row["count"]).Split(',');
		if (array.Length < 1 || array.Length != array2.Length)
		{
			throw new InvalidDataException("Invalid strive gift amounts");
		}
		JsonArray jsonArray = new JsonArray();
		HashSet<int> hashSet = new HashSet<int>();
		for (int i = 0; i < array.Length; i++)
		{
			if (!int.TryParse(array[i], NumberStyles.None, CultureInfo.InvariantCulture, out var result) || !int.TryParse(array2[i], NumberStyles.None, CultureInfo.InvariantCulture, out var result2) || result < 1 || result2 < 1 || !hashSet.Add(result))
			{
				throw new InvalidDataException("Invalid strive gift item");
			}
			JsonObject jsonObject = O(props[Key(result)]);
			int num = N(jsonObject?["isConsume"], -1);
			if (jsonObject == null || S(jsonObject["type"]) != "item" || num < 0 || num > 2)
			{
				throw new InvalidDataException("Missing strive gift item definition");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = result,
				["count"] = result2,
				["isConsume"] = num
			});
		}
		return jsonArray;
	}

	private static int Slots(Dictionary<int, long> quantities, JsonObject props, bool consumable)
	{
		int num = 0;
		foreach (KeyValuePair<int, long> quantity in quantities)
		{
			if (quantity.Value > 0)
			{
				int num2 = N(O(props[Key(quantity.Key)])?["isConsume"]);
				if (num2 != 2 && num2 == 1 == consumable)
				{
					num++;
				}
			}
		}
		return num;
	}

	internal static string Capacity(JsonObject info, JsonObject props, Dictionary<int, long> before, Dictionary<int, long> after)
	{
		foreach (KeyValuePair<int, long> item in after)
		{
			if (item.Value < 0 || item.Value > int.MaxValue)
			{
				return "物品数量已达上限，礼包未领取";
			}
		}
		JsonObject jsonObject = O(info["bag"]);
		int num = N(jsonObject["itemBagMax"], 500);
		int num2 = N(jsonObject["consumablesBagMax"], 500);
		if (num < 0 || num2 < 0)
		{
			throw new InvalidDataException("Invalid bag capacity");
		}
		if (Slots(after, props, consumable: false) > Math.Max(num, Slots(before, props, consumable: false)) || Slots(after, props, consumable: true) > Math.Max(num2, Slots(before, props, consumable: true)))
		{
			return "背包空间不足，请整理后领取；本次礼包未领取";
		}
		return null;
	}

	internal static void VerifyGrant(JsonObject info, Dictionary<int, long> expected)
	{
		Dictionary<int, long> dictionary = Quantities(info);
		foreach (KeyValuePair<int, long> item in expected)
		{
			dictionary.TryGetValue(item.Key, out var value);
			if (value != item.Value)
			{
				throw new InvalidDataException("Strive gift grant did not match expected inventory");
			}
		}
		foreach (KeyValuePair<int, long> item2 in dictionary)
		{
			expected.TryGetValue(item2.Key, out var value2);
			if (value2 != item2.Value)
			{
				throw new InvalidDataException("Strive gift changed unrelated inventory");
			}
		}
	}

	private static JsonObject Claim(GameState state, JsonObject request, int id)
	{
		if (!Active(state))
		{
			return Error("请先进入有效存档");
		}
		if (request.ContainsKey("count") && N(request["count"], -1) != 1)
		{
			return Error("每组奋进礼包每个存档仅可领取一次");
		}
		JsonObject jsonObject = state.info;
		if (ClaimedSource(jsonObject, id) != null)
		{
			return Error("本存档已领取或购买过这组奋进礼包，不能重复领取");
		}
		string text = Eligibility(jsonObject);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject props = Table(state, "Prop");
		JsonArray jsonArray = Rewards(RewardRow(state, id), props);
		Dictionary<int, long> dictionary = Quantities(jsonObject);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		foreach (JsonObject item in jsonArray)
		{
			Delta(dictionary2, N(item["subType"]), N(item["count"]));
		}
		string text2 = Capacity(jsonObject, props, dictionary, dictionary2);
		if (text2 != null)
		{
			return Error(text2);
		}
		foreach (JsonObject item2 in jsonArray)
		{
			state.AddGiveToBag(item2);
		}
		VerifyGrant(jsonObject, dictionary2);
		NormalizeLegacy(jsonObject);
		Mark(jsonObject, id, "free");
		state.Save();
		return new JsonObject
		{
			["code"] = 200,
			["activeId"] = id,
			["cnt"] = 1,
			["activeInfo"] = new JsonObject
			{
				["claimed"] = true,
				["free"] = true
			},
			["give"] = jsonArray,
			["consume"] = new JsonArray(),
			["activity"] = jsonObject["activity"].DeepClone()
		};
	}

	internal static JsonObject Handle(GameState state, string route, JsonObject request)
	{
		lock (state.stateGate)
		{
			if (route == "scene.shopHandler.buy" && request != null && IsShop(N(request["shopId"])))
			{
				return Error("奋进礼包已改为每档永久免费领取一次，不再提供付费购买；未扣费");
			}
			if (route == "scene.activityHandler.getActivityReward" && request != null)
			{
				int id = N(request["activeId"], -1);
				if (IsGroup(id))
				{
					return Claim(state, request, id);
				}
			}
			JsonObject jsonObject = (JsonObject)state.HandleCoreBeforeLocalStriveGifts(route, request);
			if (route == "connector.entryHandler.entry" && jsonObject != null && N(jsonObject["code"]) == 200 && O(jsonObject["info"]) != null && Active(state))
			{
				JsonObject jsonObject2 = state.info;
				if (NormalizeLegacy(jsonObject2))
				{
					state.Save();
				}
				((JsonObject)jsonObject["info"])["activity"] = (O(jsonObject2["activity"]) ?? new JsonObject()).DeepClone();
			}
			return jsonObject;
		}
	}
}
