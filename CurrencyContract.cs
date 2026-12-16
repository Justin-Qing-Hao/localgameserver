using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class CurrencyContract
{

	private const int Jade = 101029001;

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static object Helper(object s, string t, string n, object[] a)
	{
		return s.GetType().Assembly.GetType(t).GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, a);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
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

	private static JsonObject Obj(JsonObject p, string k)
	{
		return p[k] as JsonObject;
	}

	private static JsonObject Ensure(JsonObject p, string k)
	{
		JsonObject jsonObject = Obj(p, k);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(p[k] = new JsonObject());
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

	private static JsonObject Table(object s, string name)
	{
		string text = Path.Combine((string)Field(s, "featureConfigRoot"), name + ".json");
		return JsonNode.Parse((string)Helper(s, "ConfigFiles", "ReadAllText", new object[1] { text })).AsObject();
	}

	private static bool Balance(JsonNode n, out int value)
	{
		value = 0;
		if (!decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || result < 0m || result > 2147483647m || result != decimal.Truncate(result))
		{
			return false;
		}
		value = (int)result;
		return true;
	}

	private static int Fairy(JsonObject info)
	{
		if (Balance(info["fairyMoney"], out var value))
		{
			return value;
		}
		JsonObject jsonObject = Obj(info, "p1");
		return (jsonObject != null && Balance(jsonObject["fairyMoney"], out value)) ? value : 0;
	}

	private static bool Normalize(JsonObject info)
	{
		int num = Fairy(info);
		if (!Balance(info["fairyMoney"], out var _) || info["fairyMoney"].ToJsonString() != num.ToString(CultureInfo.InvariantCulture))
		{
			info["fairyMoney"] = num;
			return true;
		}
		return false;
	}

	internal static int GetMoney(object s, string kind)
	{
		return (kind == "fairyMoney") ? Fairy(Info(s)) : ((int)Call(s, "GetMoneyBeforeCurrency", new object[1] { kind }));
	}

	internal static void SetMoney(object s, string kind, int value)
	{
		if (kind == "fairyMoney")
		{
			Info(s)["fairyMoney"] = Math.Max(0, value);
			return;
		}
		Call(s, "SetMoneyBeforeCurrency", new object[2] { kind, value });
	}

	private static bool Active(object s)
	{
		return Helper(s, "StoryPrototype", "ActiveRecord", new object[1] { s }) != null && Obj(Info(s), "p1") != null;
	}

	private static Dictionary<int, long> Quantities(JsonObject info)
	{
		return (Dictionary<int, long>)HelperForQuantities(info);
	}

	private static object HelperForQuantities(JsonObject info)
	{
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		JsonObject jsonObject = Obj(Obj(info, "bag"), "item");
		if (jsonObject != null)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (!(item.Value is JsonObject jsonObject2))
				{
					throw new InvalidDataException("Invalid item");
				}
				int num = N(jsonObject2["id"]);
				int num2 = N(jsonObject2["count"], -1);
				if (num < 1 || num2 < 0)
				{
					throw new InvalidDataException("Invalid item count");
				}
				dictionary.TryGetValue(num, out var value);
				dictionary[num] = value + num2;
			}
		}
		return dictionary;
	}

	private static string Capacity(object s, JsonObject info, Dictionary<int, long> qty)
	{
		return ((string)Helper(s, "GiftNicknameContract", "Capacity", new object[3]
		{
			Obj(info, "bag"),
			Table(s, "Prop"),
			qty
		}))?.Replace("，未使用礼包", "");
	}

	private static void Delta(Dictionary<int, long> qty, int id, long n)
	{
		qty.TryGetValue(id, out var value);
		qty[id] = value + n;
	}

	private static JsonObject Item(int id, int count)
	{
		return new JsonObject
		{
			["type"] = "item",
			["subType"] = id,
			["count"] = count
		};
	}

	private static JsonObject Coin(string name, int count)
	{
		return new JsonObject
		{
			["type"] = "coin",
			["subType"] = name,
			["count"] = count
		};
	}

	private static bool Input(JsonObject r, string name, bool optional, out int n)
	{
		n = 0;
		if (optional && !r.ContainsKey(name))
		{
			return true;
		}
		return Balance(r[name], out n) && n <= 100000000;
	}

	private static JsonObject Admin(object s, JsonObject r)
	{
		if (!Active(s))
		{
			return Error("请先进入存档");
		}
		if (!Input(r, "vip", optional: false, out var n) || n > 8 || !Input(r, "spirit", optional: false, out var n2) || !Input(r, "ticket", optional: false, out var n3) || !Input(r, "fairyMoney", optional: true, out var n4) || !Input(r, "qianJinYu", optional: true, out var n5))
		{
			return Error("请输入0到100000000的整数，VIP等级为0到8");
		}
		JsonObject jsonObject = Info(s);
		if (!(Table(s, "VIP")[n.ToString()] is JsonObject jsonObject2))
		{
			return Error("VIP配置不存在");
		}
		int money = GetMoney(s, "spirit");
		int money2 = GetMoney(s, "ticket");
		int num = Fairy(jsonObject);
		Dictionary<int, long> dictionary = Quantities(jsonObject);
		dictionary.TryGetValue(101029001, out var value);
		if ((long)money + (long)n2 > 2000000000 || (long)money2 + (long)n3 > 2000000000 || (long)num + (long)n4 > 2000000000 || value + n5 > 2000000000)
		{
			return Error("增加后的数量超出上限");
		}
		if (n5 > 0)
		{
			Delta(dictionary, 101029001, n5);
			string text = Capacity(s, jsonObject, dictionary);
			if (text != null)
			{
				return Error(text);
			}
		}
		SetMoney(s, "spirit", money + n2);
		SetMoney(s, "ticket", money2 + n3);
		SetMoney(s, "fairyMoney", num + n4);
		jsonObject["vip"] = new JsonObject
		{
			["level"] = n,
			["exp"] = N(jsonObject2["vipExp"])
		};
		JsonArray jsonArray = new JsonArray();
		if (n2 > 0)
		{
			jsonArray.Add(Coin("spirit", n2));
		}
		if (n3 > 0)
		{
			jsonArray.Add(Coin("ticket", n3));
		}
		if (n4 > 0)
		{
			jsonArray.Add(Coin("fairyMoney", n4));
		}
		if (n5 > 0)
		{
			JsonObject jsonObject3 = Item(101029001, n5);
			Call(s, "AddGiveToBag", new object[1] { jsonObject3 });
			jsonArray.Add(jsonObject3);
		}
		Call(s, "Save", Array.Empty<object>());
		return new JsonObject
		{
			["code"] = 200,
			["vip"] = jsonObject["vip"].DeepClone(),
			["give"] = jsonArray,
			["fairyMoney"] = Fairy(jsonObject)
		};
	}

	private static bool Target(JsonObject row)
	{
		return row != null && N(row["type"]) == 8 && ((S(row["consume_type"]) == "coin" && S(row["consume_subType"]) == "fairyMoney") || (S(row["consume_type"]) == "item" && N(row["consume_subType"]) == 101029001));
	}

	private static DateTime Now()
	{
		return DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8.0)).DateTime;
	}

	private static bool RefreshLimit(JsonObject info, JsonObject rows, string bucket, string stamp, string today)
	{
		string text = S(info[stamp]);
		JsonObject jsonObject = Obj(info, bucket);
		JsonObject jsonObject2 = ((jsonObject == null) ? null : Obj(jsonObject, "shopBuyCount"));
		if (text == today || (text.Length > 0 && string.CompareOrdinal(text, today) > 0))
		{
			return false;
		}
		if (text.Length > 0 && jsonObject2 != null)
		{
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				if (Target(rows[item.Key] as JsonObject))
				{
					list.Add(item.Key);
				}
			}
			foreach (string item2 in list)
			{
				jsonObject2.Remove(item2);
			}
		}
		info[stamp] = today;
		return true;
	}

	private static bool RefreshLimits(JsonObject info, JsonObject rows)
	{
		DateTime dateTime = Now();
		string today = dateTime.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
		string today2 = dateTime.AddDays(-((int)(dateTime.DayOfWeek + 6) % 7)).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
		bool flag = RefreshLimit(info, rows, "everyDaySetting", "__localCardShopDay", today);
		bool flag2 = RefreshLimit(info, rows, "everyWeekSetting", "__localCardShopWeek", today2);
		return flag | flag2;
	}

	private static JsonObject Counts(JsonObject info, string bucket)
	{
		return (bucket == "shop") ? Ensure(info, "shop") : Ensure(Ensure(info, bucket), "shopBuyCount");
	}

	private static JsonObject ExistingCounts(JsonObject info, string bucket)
	{
		if (bucket == "shop")
		{
			return Obj(info, "shop");
		}
		JsonObject jsonObject = Obj(info, bucket);
		return (jsonObject == null) ? null : Obj(jsonObject, "shopBuyCount");
	}

	private static int Purchased(JsonObject info, string bucket, string id)
	{
		JsonObject jsonObject = ExistingCounts(info, bucket);
		JsonObject jsonObject2 = ((jsonObject == null) ? null : Obj(jsonObject, id));
		return (jsonObject2 != null) ? N(jsonObject2["buyCount"]) : 0;
	}

	private static bool InTime(JsonObject row)
	{
		DateTime dateTime = Now();
		string text = S(row["shelfTime"]);
		string text2 = S(row["underTime"]);
		if (text != "-1" && text.Length > 0 && DateTime.TryParseExact(text, "yyyy/M/d-H:mm:ss", CultureInfo.InvariantCulture, DateTimeStyles.None, out var result) && dateTime < result)
		{
			return false;
		}
		if (text2 != "-1" && text2.Length > 0 && DateTime.TryParseExact(text2, "yyyy/M/d-H:mm:ss", CultureInfo.InvariantCulture, DateTimeStyles.None, out result) && dateTime > result)
		{
			return false;
		}
		return true;
	}

	private static JsonObject Buy(object s, JsonObject r, JsonObject row, JsonObject rows)
	{
		if (!Active(s))
		{
			return Error("请先进入存档");
		}
		if (!Input(r, "count", optional: false, out var n) || n < 1 || n > 999)
		{
			return Error("购买数量必须为1到999的整数");
		}
		JsonObject jsonObject = Info(s);
		string text = S(row["id"]);
		if (N(Obj(jsonObject, "p1")?["level"]) < N(row["showLevel"], 1) || !InTime(row))
		{
			return Error("当前不能购买该商品");
		}
		RefreshLimits(jsonObject, rows);
		string[] array = new string[3] { "dayPurchaseMaxNum", "weekPurchaseMaxNum", "purchaseMaxNum" };
		string[] array2 = new string[3] { "everyDaySetting", "everyWeekSetting", "shop" };
		for (int i = 0; i < array.Length; i++)
		{
			if (N(row[array[i]], -1) > 0 && (long)Purchased(jsonObject, array2[i], text) + (long)n > N(row[array[i]]))
			{
				return Error("已达到该商品的限购数量");
			}
		}
		int num = N(row["consume_count"], -1);
		int num2 = N(row["sell_count"], -1);
		int id = N(row["sell_subType"]);
		long num3 = (long)num * (long)n;
		long num4 = (long)num2 * (long)n;
		if (num < 0 || num2 < 1 || num4 > int.MaxValue || num3 > int.MaxValue || S(row["sell_type"]) != "item" || !(Table(s, "Prop")[id.ToString()] is JsonObject))
		{
			throw new InvalidDataException("Unsupported card shop reward");
		}
		bool flag = S(row["consume_type"]) == "coin";
		Dictionary<int, long> dictionary = Quantities(jsonObject);
		if (flag)
		{
			if (Fairy(jsonObject) < num3)
			{
				return Error("仙魄不足");
			}
		}
		else
		{
			dictionary.TryGetValue(101029001, out var value);
			if (value < num3)
			{
				return Error("乾金玉不足");
			}
			Delta(dictionary, 101029001, -num3);
		}
		Delta(dictionary, id, num4);
		string text2 = Capacity(s, jsonObject, dictionary);
		if (text2 != null)
		{
			return Error(text2);
		}
		if (flag)
		{
			SetMoney(s, "fairyMoney", Fairy(jsonObject) - (int)num3);
		}
		else
		{
			Call(s, "ConsumeBagItem", new object[2]
			{
				101029001,
				(int)num3
			});
		}
		JsonObject jsonObject2 = Item(id, (int)num4);
		Call(s, "AddGiveToBag", new object[1] { jsonObject2 });
		for (int j = 0; j < array.Length; j++)
		{
			if (N(row[array[j]], -1) > 0)
			{
				Counts(jsonObject, array2[j])[text] = new JsonObject { ["buyCount"] = Purchased(jsonObject, array2[j], text) + n };
			}
		}
		Call(s, "Save", Array.Empty<object>());
		JsonObject jsonObject3 = (flag ? Coin("fairyMoney", (int)num3) : Item(101029001, (int)num3));
		JsonObject jsonObject4 = new JsonObject();
		jsonObject4["code"] = 200;
		jsonObject4["consume"] = new JsonArray(jsonObject3);
		jsonObject4["give"] = new JsonArray(jsonObject2);
		JsonObject jsonObject5 = jsonObject4;
		jsonObject5["everyDaySetting"] = (Obj(jsonObject, "everyDaySetting") ?? new JsonObject()).DeepClone();
		jsonObject5["everyWeekSetting"] = (Obj(jsonObject, "everyWeekSetting") ?? new JsonObject()).DeepClone();
		jsonObject5["shop"] = (Obj(jsonObject, "shop") ?? new JsonObject()).DeepClone();
		return jsonObject5;
	}

	internal static JsonObject Handle(object s, string route, JsonObject request)
	{
		if (route == "scene.localAdminHandler.apply")
		{
			return Admin(s, request);
		}
		if (route == "scene.shopHandler.buy")
		{
			JsonObject jsonObject = Table(s, "Shop");
			JsonObject row = jsonObject[N(request["shopId"]).ToString()] as JsonObject;
			if (Target(row))
			{
				return Buy(s, request, row, jsonObject);
			}
		}
		JsonObject jsonObject2 = (JsonObject)Call(s, "HandleCoreBeforeCurrency", new object[2] { route, request });
		if (route == "connector.entryHandler.entry" && N(jsonObject2["code"]) == 200)
		{
			JsonObject jsonObject3 = Info(s);
			bool flag = Normalize(jsonObject3);
			if (RefreshLimits(jsonObject3, Table(s, "Shop")) | flag)
			{
				Call(s, "Save", Array.Empty<object>());
			}
			JsonObject jsonObject4 = Obj(jsonObject2, "info");
			if (jsonObject4 != null)
			{
				jsonObject4["fairyMoney"] = Fairy(jsonObject3);
				jsonObject4["everyDaySetting"] = (Obj(jsonObject3, "everyDaySetting") ?? new JsonObject()).DeepClone();
				jsonObject4["everyWeekSetting"] = (Obj(jsonObject3, "everyWeekSetting") ?? new JsonObject()).DeepClone();
				jsonObject4["shop"] = (Obj(jsonObject3, "shop") ?? new JsonObject()).DeepClone();
			}
		}
		return jsonObject2;
	}
}
