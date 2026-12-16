using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class VipGiftContract
{

	private static object Field(object state, string name)
	{
		return state.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(state);
	}

	private static object Call(object state, string name, object[] args)
	{
		return state.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(state, args);
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), out result) ? result : fallback;
	}

	private static JsonObject Obj(JsonObject parent, string key)
	{
		return parent[key] as JsonObject;
	}

	private static JsonObject Ensure(JsonObject parent, string key)
	{
		JsonObject jsonObject = Obj(parent, key);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(parent[key] = new JsonObject());
		}
		return jsonObject;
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

	private static bool DailyId(string id)
	{
		int result;
		return int.TryParse(id, out result) && ((result >= 1 && result <= 7) || result == 15);
	}

	private static bool HasDaily(JsonObject gifts)
	{
		if (gifts != null)
		{
			foreach (KeyValuePair<string, JsonNode> gift in gifts)
			{
				if (DailyId(gift.Key))
				{
					return true;
				}
			}
		}
		return false;
	}

	private static string Today()
	{
		return DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8.0)).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
	}

	private static JsonObject Table(object state, string name)
	{
		string text = Path.Combine((string)Field(state, "featureConfigRoot"), name + ".json");
		string json = ((name == "GiftBag") ? File.ReadAllText(Path.Combine((string)Field(state, "featureConfigRoot"), "game-config", "GiftBag.json")) : ((string)state.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })));
		return JsonNode.Parse(json).AsObject();
	}

	private static bool RefreshDay(JsonObject info)
	{
		JsonObject jsonObject = Obj(info, "everyDaySetting");
		JsonObject jsonObject2 = ((jsonObject == null) ? null : Obj(jsonObject, "gift"));
		string text = S(info["__localVipDailyGiftDate"]);
		string text2 = Today();
		if (text.Length == 0)
		{
			if (!HasDaily(jsonObject2))
			{
				return false;
			}
			info["__localVipDailyGiftDate"] = text2;
			return true;
		}
		if (!DateTime.TryParseExact(text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out var _))
		{
			info["__localVipDailyGiftDate"] = text2;
			return true;
		}
		if (string.CompareOrdinal(text, text2) >= 0)
		{
			return false;
		}
		if (jsonObject2 != null)
		{
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				if (DailyId(item.Key))
				{
					list.Add(item.Key);
				}
			}
			foreach (string item2 in list)
			{
				jsonObject2.Remove(item2);
			}
		}
		info["__localVipDailyGiftDate"] = text2;
		return true;
	}

	private static void Status(JsonObject response, JsonObject info)
	{
		response["gift"] = (Obj(info, "gift") ?? new JsonObject()).DeepClone();
		response["everyDaySetting"] = (Obj(info, "everyDaySetting") ?? new JsonObject()).DeepClone();
	}

	private static JsonArray Rewards(object state, JsonObject row)
	{
		string[] array = S(row["type"]).Split(';');
		string[] array2 = S(row["subType"]).Split(';');
		string[] array3 = S(row["count"]).Split(';');
		if (array.Length != array2.Length || array.Length != array3.Length)
		{
			throw new InvalidDataException("VIP reward groups do not match");
		}
		JsonObject jsonObject = Table(state, "Prop");
		JsonObject jsonObject2 = Table(state, "Feather");
		JsonArray jsonArray = new JsonArray();
		for (int i = 0; i < array.Length; i++)
		{
			string text = array[i];
			string[] array4 = array2[i].Split(',');
			string[] array5 = array3[i].Split(',');
			if ((text != "item" && text != "feather") || array4.Length != array5.Length)
			{
				throw new InvalidDataException("Unsupported VIP reward layout");
			}
			for (int j = 0; j < array4.Length; j++)
			{
				if (!int.TryParse(array4[j], out var result) || !int.TryParse(array5[j], out var result2) || result2 < 1 || (text == "feather" && result2 != 1))
				{
					throw new InvalidDataException("Invalid VIP reward quantity");
				}
				if (!(((text == "item") ? jsonObject : jsonObject2)[result.ToString()] is JsonObject))
				{
					throw new InvalidDataException("VIP reward configuration is missing");
				}
				jsonArray.Add(new JsonObject
				{
					["type"] = text,
					["subType"] = result,
					["count"] = result2
				});
			}
		}
		if (jsonArray.Count == 0)
		{
			throw new InvalidDataException("VIP reward is empty");
		}
		return jsonArray;
	}

	private static string Capacity(object state, JsonObject info, JsonArray gives)
	{
		JsonObject jsonObject = Obj(info, "bag");
		if (jsonObject == null)
		{
			return "背包数据异常，礼包尚未领取";
		}
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		JsonObject jsonObject2 = Obj(jsonObject, "item");
		if (jsonObject2 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				if (!(item.Value is JsonObject jsonObject3))
				{
					throw new InvalidDataException("Invalid bag item");
				}
				int num = N(jsonObject3["id"]);
				int num2 = N(jsonObject3["count"], -1);
				if (num < 1 || num2 < 0)
				{
					throw new InvalidDataException("Invalid bag quantity");
				}
				dictionary.TryGetValue(num, out var value);
				dictionary[num] = value + num2;
			}
		}
		int num3 = (Obj(jsonObject, "feather") ?? new JsonObject()).Count;
		foreach (JsonObject gife in gives)
		{
			if (S(gife["type"]) == "feather")
			{
				num3++;
				continue;
			}
			int key = N(gife["subType"]);
			dictionary.TryGetValue(key, out var value2);
			dictionary[key] = value2 + N(gife["count"]);
		}
		if (num3 > N(jsonObject["featherBagMax"], 24))
		{
			return "羽毛背包空间不足，礼包尚未领取";
		}
		JsonObject jsonObject5 = Table(state, "Prop");
		int num4 = 0;
		int num5 = 0;
		foreach (KeyValuePair<int, long> item2 in dictionary)
		{
			if (item2.Value < 0 || item2.Value > int.MaxValue)
			{
				return "物品数量已达上限，礼包尚未领取";
			}
			if (item2.Value != 0)
			{
				if (jsonObject5[item2.Key.ToString()] is JsonObject jsonObject6 && N(jsonObject6["isConsume"]) == 1)
				{
					num5++;
				}
				else
				{
					num4++;
				}
			}
		}
		return (num4 > N(jsonObject["itemBagMax"], 500) || num5 > N(jsonObject["consumablesBagMax"], 500)) ? "材料或消耗品背包空间不足，礼包尚未领取" : null;
	}

	internal static JsonObject Handle(object state, string route, JsonObject request)
	{
		if (route != "scene.giftHandler.getGift")
		{
			JsonObject jsonObject = (JsonObject)Call(state, "HandleCoreBeforeVipGift", new object[2] { route, request });
			if (route == "connector.entryHandler.entry" && N(jsonObject["code"]) == 200)
			{
				JsonObject info = (JsonObject)Field(state, "info");
				if (RefreshDay(info))
				{
					Call(state, "Save", Array.Empty<object>());
				}
				JsonObject jsonObject2 = Obj(jsonObject, "info");
				if (jsonObject2 != null)
				{
					Status(jsonObject2, info);
				}
			}
			return jsonObject;
		}
		JsonObject jsonObject3 = (JsonObject)Field(state, "info");
		int num = N(request["giftId"]);
		int num2 = N(Obj(jsonObject3, "vip")?["level"]);
		JsonObject jsonObject4 = Table(state, "VIP");
		int num3 = 0;
		bool flag = false;
		JsonObject jsonObject5 = null;
		foreach (KeyValuePair<string, JsonNode> item in jsonObject4)
		{
			if (item.Value is JsonObject jsonObject6)
			{
				if (N(jsonObject6["vipGiftBagId"], -1) == num)
				{
					num3 = N(jsonObject6["level"], N(jsonObject6["id"]));
					jsonObject5 = jsonObject6;
					break;
				}
				if (N(jsonObject6["giftBagId"], -1) == num)
				{
					num3 = N(jsonObject6["level"], N(jsonObject6["id"]));
					flag = true;
					jsonObject5 = jsonObject6;
					break;
				}
			}
		}
		if (jsonObject5 == null || num <= 0)
		{
			return Error("VIP礼包不存在");
		}
		if (num3 < 1 || num2 < num3 || (flag && num3 != num2))
		{
			return Error("当前VIP等级不符合该礼包的领取条件");
		}
		if (RefreshDay(jsonObject3))
		{
			Call(state, "Save", Array.Empty<object>());
		}
		JsonObject jsonObject7 = Obj(jsonObject3, "gift");
		JsonObject jsonObject8 = Obj(jsonObject3, "everyDaySetting");
		JsonObject gifts = ((jsonObject8 == null) ? null : Obj(jsonObject8, "gift"));
		if (!flag && jsonObject7 != null && jsonObject7.ContainsKey(num.ToString()))
		{
			return Error("此存档已领取该VIP等级礼包，不能重复领取");
		}
		if (flag)
		{
			if (HasDaily(gifts))
			{
				return Error("此存档今天已领取VIP每日礼包，请明天再来");
			}
			if (jsonObject7 == null || !jsonObject7.ContainsKey(N(jsonObject5["vipGiftBagId"]).ToString()))
			{
				return Error("请先领取对应VIP等级礼包");
			}
		}
		if (!(Table(state, "GiftBag")[num.ToString()] is JsonObject jsonObject9) || N(jsonObject9["timeType"], -1) != (flag ? 1 : 0))
		{
			throw new InvalidDataException("VIP gift configuration mismatch");
		}
		JsonArray jsonArray = Rewards(state, jsonObject9);
		string text = Capacity(state, jsonObject3, jsonArray);
		if (text != null)
		{
			return Error(text);
		}
		foreach (JsonObject item2 in jsonArray)
		{
			Call(state, "AddGiveToBag", new object[1] { item2 });
		}
		if (flag)
		{
			Ensure(Ensure(jsonObject3, "everyDaySetting"), "gift")[num.ToString()] = true;
			jsonObject3["__localVipDailyGiftDate"] = Today();
		}
		else
		{
			Ensure(jsonObject3, "gift")[num.ToString()] = true;
		}
		Call(state, "Save", Array.Empty<object>());
		JsonObject jsonObject11 = new JsonObject
		{
			["code"] = 200,
			["give"] = jsonArray
		};
		Status(jsonObject11, jsonObject3);
		return jsonObject11;
	}
}
