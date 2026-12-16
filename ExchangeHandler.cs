using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class ExchangeHandlerContract
{

	private const int BaseId = 980000000;

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
	}

	private static JsonObject O(JsonNode n)
	{
		return n as JsonObject;
	}

	private static JsonObject Ensure(JsonObject o, string k)
	{
		JsonObject jsonObject = O(o[k]);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(o[k] = new JsonObject());
		}
		return jsonObject;
	}

	private static JsonObject Error(string m)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = m,
			["error"] = m
		};
	}

	private static JsonObject Table(GameState s, string name)
	{
		string path = (string)s.featureConfigRoot;
		string text = Path.Combine(path, name + ".json");
		if (!File.Exists(text))
		{
			text = Path.Combine(path, "game-config", name + ".json");
		}
		Type type = s.GetType().Assembly.GetType("ConfigFiles");
		return JsonNode.Parse((string)type.GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })).AsObject();
	}

	private static JsonObject Counts(JsonObject info, string bucket)
	{
		return (bucket == "shop") ? Ensure(info, bucket) : Ensure(Ensure(info, bucket), "shopBuyCount");
	}

	private static int Count(JsonObject c, string id)
	{
		return Math.Max(0, N(O(c[id])?["buyCount"]));
	}

	private static int Max3(int a, int b, int c)
	{
		return Math.Max(a, Math.Max(b, c));
	}

	private static JsonObject State(JsonObject info)
	{
		return Ensure(info, "__localExchange");
	}

	private static void Refresh(JsonObject info, JsonObject rows)
	{
		JsonObject jsonObject = State(info);
		JsonObject jsonObject2 = Ensure(jsonObject, "ledger");
		DateTime dateTime = DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8.0)).DateTime;
		string text = dateTime.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
		string text2 = dateTime.AddDays(-((int)(dateTime.DayOfWeek + 6) % 7)).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
		string text3 = S(jsonObject["day"]);
		string text4 = S(jsonObject["week"]);
		bool flag = text3.Length == 0 || string.CompareOrdinal(text, text3) > 0;
		bool flag2 = text4.Length == 0 || string.CompareOrdinal(text2, text4) > 0;
		JsonObject jsonObject3 = Counts(info, "everyDaySetting");
		JsonObject jsonObject4 = Counts(info, "everyWeekSetting");
		JsonObject jsonObject5 = Counts(info, "shop");
		foreach (KeyValuePair<string, JsonNode> row in rows)
		{
			JsonObject jsonObject6 = O(row.Value);
			if (jsonObject6 == null)
			{
				throw new InvalidDataException("Invalid exchange config");
			}
			string text5 = S(jsonObject6["id"]);
			string text6 = S(jsonObject6["localSourceId"]);
			JsonObject jsonObject7 = O(jsonObject2[text6]);
			if (jsonObject7 == null)
			{
				jsonObject7 = (JsonObject)(jsonObject2[text6] = new JsonObject());
			}
			int num = Max3(N(jsonObject7["total"]), Count(jsonObject5, text6), Count(jsonObject5, text5));
			int num2 = ((!flag) ? Max3(N(jsonObject7["day"]), Count(jsonObject3, text6), Count(jsonObject3, text5)) : 0);
			int num3 = ((!flag2) ? Max3(N(jsonObject7["week"]), Count(jsonObject4, text6), Count(jsonObject4, text5)) : 0);
			jsonObject7["total"] = num;
			jsonObject7["day"] = num2;
			jsonObject7["week"] = num3;
			if (N(jsonObject6["purchaseMaxNum"], -1) > 0)
			{
				jsonObject5[text6] = new JsonObject { ["buyCount"] = num };
				jsonObject5[text5] = new JsonObject { ["buyCount"] = num };
			}
			if (N(jsonObject6["dayPurchaseMaxNum"], -1) > 0)
			{
				jsonObject3[text6] = new JsonObject { ["buyCount"] = num2 };
				jsonObject3[text5] = new JsonObject { ["buyCount"] = num2 };
			}
			if (N(jsonObject6["weekPurchaseMaxNum"], -1) > 0)
			{
				jsonObject4[text6] = new JsonObject { ["buyCount"] = num3 };
				jsonObject4[text5] = new JsonObject { ["buyCount"] = num3 };
			}
		}
		if (text3.Length == 0 || string.CompareOrdinal(text, text3) > 0)
		{
			jsonObject["day"] = text;
		}
		if (text4.Length == 0 || string.CompareOrdinal(text2, text4) > 0)
		{
			jsonObject["week"] = text2;
		}
	}

	private static Dictionary<int, long> Quantities(JsonObject bag)
	{
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		JsonObject jsonObject = O(bag["item"]);
		if (jsonObject == null)
		{
			throw new InvalidDataException("Missing item bag");
		}
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			JsonObject jsonObject2 = O(item.Value);
			int num = N(jsonObject2?["id"]);
			int num2 = N(jsonObject2?["count"], -1);
			if (num < 1 || num2 < 0)
			{
				throw new InvalidDataException("Invalid item stack");
			}
			dictionary.TryGetValue(num, out var value);
			dictionary[num] = checked(value + num2);
		}
		return dictionary;
	}

	private static void Delta(Dictionary<int, long> a, int id, long n)
	{
		a.TryGetValue(id, out var value);
		a[id] = checked(value + n);
	}

	private static string Capacity(JsonObject bag, JsonObject props, Dictionary<int, long> before, Dictionary<int, long> after)
	{
		int num = 0;
		int num2 = 0;
		int num3 = 0;
		int num4 = 0;
		foreach (KeyValuePair<int, long> item in before)
		{
			if (item.Value > 0)
			{
				if (N(O(props[item.Key.ToString()])?["isConsume"]) == 1)
				{
					num2++;
				}
				else
				{
					num++;
				}
			}
		}
		foreach (KeyValuePair<int, long> item2 in after)
		{
			if (item2.Value < 0 || item2.Value > int.MaxValue)
			{
				return "物品数量不足或超出上限";
			}
			if (item2.Value != 0)
			{
				if (N(O(props[item2.Key.ToString()])?["isConsume"]) == 1)
				{
					num4++;
				}
				else
				{
					num3++;
				}
			}
		}
		if (num3 > Math.Max(num, N(bag["itemBagMax"], 500)) || num4 > Math.Max(num2, N(bag["consumablesBagMax"], 500)))
		{
			return "背包空间不足，请先整理背包";
		}
		return null;
	}

	private static void CopyCounts(JsonObject info, JsonObject result)
	{
		result["everyDaySetting"] = CountsParent(info, "everyDaySetting");
		result["everyWeekSetting"] = CountsParent(info, "everyWeekSetting");
		result["shop"] = Counts(info, "shop").DeepClone();
	}

	private static JsonNode CountsParent(JsonObject info, string key)
	{
		return Ensure(info, key).DeepClone();
	}

	private static JsonObject Buy(GameState s, JsonObject request, JsonObject row, JsonObject rows)
	{
		JsonObject jsonObject = s.info;
		JsonObject jsonObject2 = O(jsonObject["p1"]);
		if (jsonObject2 == null)
		{
			return Error("请先进入当前存档");
		}
		int num = ((!request.ContainsKey("count")) ? 1 : N(request["count"], -1));
		if (num < 1 || num > 999)
		{
			return Error("兑换数量必须为1至999的整数");
		}
		int num2 = N(row["id"]);
		int num3 = N(row["localSourceId"]);
		int num4 = N(row["type"]);
		int num5 = N(row["consume_count"], -1);
		int num6 = N(row["sell_count"], -1);
		int num7 = N(row["sell_subType"]);
		string text = S(row["consume_type"]);
		string text2 = S(row["consume_subType"]);
		if (num2 != 980000000 + num3 || num4 < 9001 || num4 > 9003 || num5 < 1 || num6 < 1 || S(row["sell_type"]) != "item" || S(row["shelfTime"]) != "-1" || S(row["underTime"]) != "-1" || N(row["roleConditions"]) != 0)
		{
			return Error("此兑换配置暂不支持，未消耗物品");
		}
		if (text != "item" && (text != "coin" || text2 != "spirit"))
		{
			return Error("此兑换货币暂不支持，未消耗物品");
		}
		if (N(jsonObject2["level"]) < N(row["showLevel"], 1))
		{
			return Error("角色等级不足，无法兑换该商品");
		}
		JsonObject jsonObject3 = Table(s, "Prop");
		JsonObject jsonObject4 = O(jsonObject3[num7.ToString()]);
		int num8 = ((text == "item") ? N(row["consume_subType"]) : 0);
		if (jsonObject4 == null || (num8 > 0 && O(jsonObject3[num8.ToString()]) == null) || (text == "item" && num8 < 1))
		{
			return Error("兑换物品配置缺失，未消耗物品");
		}
		long num9 = (long)num5 * (long)num;
		long num10 = (long)num6 * (long)num;
		if (num9 > int.MaxValue || num10 > int.MaxValue)
		{
			return Error("兑换数量超出上限");
		}
		Refresh(jsonObject, rows);
		JsonObject jsonObject5 = O(Ensure(State(jsonObject), "ledger")[num3.ToString()]);
		string[] array = new string[3] { "purchaseMaxNum", "dayPurchaseMaxNum", "weekPurchaseMaxNum" };
		string[] array2 = new string[3] { "total", "day", "week" };
		for (int i = 0; i < 3; i++)
		{
			int num11 = N(row[array[i]], -1);
			int num12 = N(jsonObject5[array2[i]]);
			if ((long)num12 + (long)num > int.MaxValue)
			{
				return Error("兑换次数超出上限");
			}
			if (num11 > 0 && (long)num12 + (long)num > num11)
			{
				return Error("已达到该商品的限购数量");
			}
		}
		JsonObject jsonObject6 = O(jsonObject["bag"]);
		if (jsonObject6 == null)
		{
			return Error("当前背包不可用");
		}
		Dictionary<int, long> dictionary = Quantities(jsonObject6);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		int num13 = 0;
		if (text == "coin")
		{
			num13 = (int)s.GetMoney(text2);
			if (num13 < num9)
			{
				return Error("灵魂不足");
			}
		}
		else
		{
			dictionary.TryGetValue(num8, out var value);
			if (value < num9)
			{
				return Error("兑换材料不足");
			}
			Delta(dictionary2, num8, -num9);
		}
		Delta(dictionary2, num7, num10);
		string text3 = Capacity(jsonObject6, jsonObject3, dictionary, dictionary2);
		if (text3 != null)
		{
			return Error(text3);
		}
		if (text == "coin")
		{
			s.SetMoney(text2, num13 - (int)num9);
		}
		else
		{
			s.ConsumeBagItem(num8, (int)num9);
		}
		JsonObject jsonObject7 = new JsonObject
		{
			["type"] = "item",
			["subType"] = num7,
			["count"] = (int)num10,
			["isConsume"] = N(jsonObject4["isConsume"])
		};
		s.AddGiveToBag(jsonObject7);
		for (int j = 0; j < 3; j++)
		{
			jsonObject5[array2[j]] = N(jsonObject5[array2[j]]) + num;
		}
		Refresh(jsonObject, rows);
		s.Save();
		JsonObject jsonObject8 = new JsonObject
		{
			["type"] = text,
			["subType"] = ((text == "coin") ? JsonValue.Create(text2) : JsonValue.Create(num8)),
			["count"] = (int)num9
		};
		JsonObject jsonObject9 = new JsonObject();
		jsonObject9["code"] = 200;
		jsonObject9["consume"] = new JsonArray(jsonObject8);
		jsonObject9["give"] = new JsonArray(jsonObject7);
		JsonObject result = jsonObject9;
		CopyCounts(jsonObject, result);
		return result;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject request)
	{
		if (route == "scene.shopHandler.buy" && request != null)
		{
			int num = N(request["shopId"], -1);
			JsonObject jsonObject = Table(s, "LocalExchangeShop");
			JsonObject jsonObject2 = O(jsonObject[num.ToString()]);
			if (jsonObject2 == null && num > 0 && num < 980000000)
			{
				jsonObject2 = O(jsonObject[(980000000 + num).ToString()]);
			}
			if (jsonObject2 != null)
			{
				return Buy(s, request, jsonObject2, jsonObject);
			}
			if (num >= 980000000 && num < 981000000)
			{
				return Error("该商品不在当前本地兑换清单中");
			}
		}
		JsonObject jsonObject3 = (JsonObject)s.HandleCoreBeforeLocalExchange(route, request);
		if (route == "connector.entryHandler.entry" && N(jsonObject3?["code"]) == 200 && O(jsonObject3["info"]) != null)
		{
			JsonObject info = s.info;
			Refresh(info, Table(s, "LocalExchangeShop"));
			s.Save();
			CopyCounts(info, O(jsonObject3["info"]));
		}
		return jsonObject3;
	}
}
