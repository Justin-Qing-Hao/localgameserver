using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class MonthlySigninContract
{

	private const string Before = "HandleCoreBeforeMonthlySignin";

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string n, object v)
	{
		s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, v);
	}

	private static object Call(object s, string n, object[] args)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, args);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = -1)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
	}

	private static JsonObject Error(string msg)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = msg,
			["msg"] = msg
		};
	}

	private static JsonObject Table(object s, string name)
	{
		string path = (string)Field(s, "featureConfigRoot");
		string text = Path.Combine(path, "game-config", name + ".json");
		if (!File.Exists(text))
		{
			text = Path.Combine(path, name + ".json");
		}
		string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text });
		if (!(JsonNode.Parse(json) is JsonObject result))
		{
			throw new InvalidDataException("Invalid " + name);
		}
		return result;
	}

	private static DateTime Today()
	{
		return DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8.0)).Date;
	}

	private static string Day(DateTime d)
	{
		return d.ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static string Month(DateTime d)
	{
		return d.ToString("yyyyMM", CultureInfo.InvariantCulture);
	}

	private static DateTime Start(DateTime d)
	{
		return new DateTime(d.Year, d.Month, 1);
	}

	private static bool DateId(string value, out DateTime date)
	{
		return (value.Length == 8 && DateTime.TryParseExact(value, "yyyyMMdd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date)) || FailDate(out date);
	}

	private static bool FailDate(out DateTime d)
	{
		d = default;
		return false;
	}

	private static bool Active(object s)
	{
		JsonObject jsonObject = (JsonObject)Field(s, "user");
		JsonArray jsonArray = jsonObject["records"] as JsonArray;
		int num = N(jsonObject["__activeSlot"]);
		return jsonArray != null && num >= 0 && num < jsonArray.Count && jsonArray[num] is JsonObject && N(jsonArray[num]["status"], 0) != 0 && Info(s)["p1"] is JsonObject;
	}

	private static JsonObject Ensure(JsonObject p, string key)
	{
		JsonObject jsonObject = p[key] as JsonObject;
		if (jsonObject == null)
		{
			if (p[key] != null)
			{
				throw new InvalidDataException("Invalid monthly state " + key);
			}
			jsonObject = (JsonObject)(p[key] = new JsonObject());
		}
		return jsonObject;
	}

	private static bool Normalize(JsonObject info, DateTime today)
	{
		string text = ((info["signinMonth"] == null) ? "" : info["signinMonth"].ToJsonString());
		JsonObject jsonObject = Ensure(info, "signinMonth");
		for (int i = -1; i <= 0; i++)
		{
			JsonObject jsonObject2 = Ensure(jsonObject, Month(Start(today).AddMonths(i)));
			Ensure(jsonObject2, "days");
			Ensure(jsonObject2, "totalReward");
			if (jsonObject2["zhizun"] == null)
			{
				jsonObject2["zhizun"] = false;
			}
		}
		bool result = text != jsonObject.ToJsonString();
		string strA = S(info["__localSigninMonthLastDate"]);
		if (string.CompareOrdinal(strA, Day(today)) < 0)
		{
			info["__localSigninMonthLastDate"] = Day(today);
			result = true;
		}
		return result;
	}

	private static bool AllowedMonth(DateTime month, DateTime today)
	{
		return month == Start(today) || (month == Start(today).AddMonths(-1) && today.Day <= 7);
	}

	private static JsonObject Snapshot(JsonObject info, DateTime today)
	{
		JsonObject jsonObject = info["signinMonth"] as JsonObject;
		JsonObject jsonObject2 = new JsonObject();
		for (int i = -1; i <= 0; i++)
		{
			string propertyName = Month(Start(today).AddMonths(i));
			JsonObject jsonObject3 = ((jsonObject == null) ? null : (jsonObject[propertyName] as JsonObject));
			JsonObject jsonObject4 = ((jsonObject3 == null) ? new JsonObject() : ((JsonObject)jsonObject3.DeepClone()));
			if (!(jsonObject4["days"] is JsonObject))
			{
				jsonObject4["days"] = new JsonObject();
			}
			if (!(jsonObject4["totalReward"] is JsonObject))
			{
				jsonObject4["totalReward"] = new JsonObject();
			}
			jsonObject4["zhizun"] = false;
			jsonObject2[propertyName] = jsonObject4;
		}
		return jsonObject2;
	}

	private static void Attach(JsonObject response, JsonObject info, DateTime today)
	{
		response["signinMonth"] = Snapshot(info, today);
		response["localSigninMonth"] = new JsonObject
		{
			["version"] = 1,
			["serverDay"] = Day(today),
			["templateMonth"] = 202608,
			["previousMonthCutoffDay"] = 7,
			["ordinaryOnly"] = true
		};
	}

	private static JsonArray Rewards(JsonObject row)
	{
		if (row == null || S(row["type"]) != "item")
		{
			throw new InvalidDataException("Unsupported monthly reward");
		}
		string[] array = S(row["subType"]).Split(',');
		string[] array2 = S(row["count"]).Split(',');
		if (array.Length < 1 || array.Length != array2.Length)
		{
			throw new InvalidDataException("Invalid monthly rewards");
		}
		JsonArray jsonArray = new JsonArray();
		for (int i = 0; i < array.Length; i++)
		{
			if (!int.TryParse(array[i], out var result) || !int.TryParse(array2[i], out var result2) || result <= 0 || result2 <= 0)
			{
				throw new InvalidDataException("Invalid reward amount");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = result,
				["count"] = result2
			});
		}
		return jsonArray;
	}

	private static void Delta(Dictionary<int, long> q, int id, long count)
	{
		q.TryGetValue(id, out var value);
		q[id] = checked(value + count);
	}

	private static Dictionary<int, long> Quantities(JsonObject info)
	{
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		if (!(info["bag"] is JsonObject jsonObject))
		{
			throw new InvalidDataException("Missing bag");
		}
		string[] array = new string[2] { "item", "cardItem" };
		foreach (string propertyName in array)
		{
			if (!(jsonObject[propertyName] is JsonObject jsonObject2))
			{
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				if (!(item.Value is JsonObject jsonObject3) || N(jsonObject3["id"]) < 1 || N(jsonObject3["count"]) < 0)
				{
					throw new InvalidDataException("Invalid item");
				}
				Delta(dictionary, N(jsonObject3["id"]), N(jsonObject3["count"]));
			}
		}
		return dictionary;
	}

	private static string Capacity(object s, JsonObject info, JsonArray give, int costItem, int costCount)
	{
		JsonObject jsonObject = Table(s, "Prop");
		JsonObject jsonObject2 = (JsonObject)info["bag"];
		Dictionary<int, long> dictionary = Quantities(info);
		if (costItem > 0)
		{
			Delta(dictionary, costItem, -costCount);
		}
		foreach (JsonObject item in give)
		{
			int id = N(item["subType"]);
			if (!(jsonObject[id.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject4) || S(jsonObject4["type"]) != "item")
			{
				return "签到奖励配置缺失，未领取或扣费";
			}
			item["isConsume"] = N(jsonObject4["isConsume"], 0);
			Delta(dictionary, id, N(item["count"]));
		}
		int num = 0;
		int num2 = 0;
		foreach (KeyValuePair<int, long> item2 in dictionary)
		{
			if (item2.Value < 0)
			{
				return "补签道具不足，未扣费";
			}
			if (item2.Value > int.MaxValue)
			{
				return "物品数量已达上限，未领取或扣费";
			}
			if (item2.Value != 0)
			{
				switch ((jsonObject[item2.Key.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject5) ? N(jsonObject5["isConsume"], 0) : 0)
				{
				case 1:
					num2++;
					break;
				default:
					num++;
					break;
				case 2:
					break;
				}
			}
		}
		if (num > N(jsonObject2["itemBagMax"], 500) || num2 > N(jsonObject2["consumablesBagMax"], 500))
		{
			return "背包空间不足，未领取或扣费";
		}
		return null;
	}

	private static int SignedDays(JsonObject days, DateTime month, DateTime today)
	{
		int num = 0;
		foreach (KeyValuePair<string, JsonNode> day in days)
		{
			if (DateId(day.Key, out var date) && Start(date) == month && date <= today && (S(day.Value) == "true" || S(day.Value) == "1"))
			{
				num++;
			}
		}
		return num;
	}

	private static JsonObject Execute(object s, string route, JsonObject request)
	{
		if (!Active(s))
		{
			return Error("请先进入有效存档");
		}
		if (route == "scene.activityHandler.openSigninMonthZhizun")
		{
			return Error("本地月签到当前仅开放普通奖励，至尊权益暂不可开通，未扣费");
		}
		if (request == null)
		{
			return Error("签到请求无效");
		}
		JsonObject jsonObject = Info(s);
		DateTime dateTime = Today();
		string text = S(jsonObject["__localSigninMonthLastDate"]);
		if (text.Length > 0 && string.CompareOrdinal(Day(dateTime), text) < 0)
		{
			return Error("系统日期早于本档已有签到记录，请校准日期后再试，未扣费");
		}
		JsonObject jsonObject2 = Table(s, "LocalMonthlySigninRules");
		if (N(jsonObject2["version"]) != 1 || N(jsonObject2["templateMonth"]) != 202608 || N(jsonObject2["previousMonthCutoffDay"]) != 7)
		{
			throw new InvalidDataException("Unsupported monthly rules");
		}
		string text2 = S(request["id"]);
		bool flag = route == "scene.activityHandler.getSigninMonthTotalReward";
		int num = 0;
		DateTime date;
		DateTime dateTime2;
		string text3;
		JsonObject jsonObject3;
		if (flag)
		{
			string[] array = text2.Split('_');
			if (array.Length != 2 || array[0].Length != 6 || !DateId(array[0] + "01", out date) || !int.TryParse(array[1], out var result))
			{
				return Error("累计签到奖励编号无效");
			}
			dateTime2 = Start(date);
			int num2 = Math.Min(30, DateTime.DaysInMonth(dateTime2.Year, dateTime2.Month));
			if (result != 3 && result != 10 && result != 18 && result != num2)
			{
				return Error("累计签到奖励档位无效");
			}
			num = result;
			text3 = Month(dateTime2);
			if (text2 != text3 + "_" + result.ToString(CultureInfo.InvariantCulture))
			{
				return Error("累计签到奖励编号无效");
			}
			jsonObject3 = jsonObject2["totals"]?[(result == num2) ? "30" : result.ToString(CultureInfo.InvariantCulture)] as JsonObject;
		}
		else
		{
			if (!DateId(text2, out date))
			{
				return Error("签到日期无效");
			}
			dateTime2 = Start(date);
			text3 = Month(dateTime2);
			if (date > dateTime)
			{
				return Error("不能提前领取未来日期的签到奖励");
			}
			bool flag2 = route == "scene.activityHandler.resigninMonthDayReward";
			if (!flag2 && date != dateTime)
			{
				return Error("普通签到只能领取当天奖励，往日请使用补签");
			}
			if (flag2 && date >= dateTime)
			{
				return Error("补签仅用于以前漏签的日期");
			}
			jsonObject3 = jsonObject2["days"]?[date.Day.ToString(CultureInfo.InvariantCulture)] as JsonObject;
		}
		if (!AllowedMonth(dateTime2, dateTime))
		{
			return Error("该月份已超过补签和领奖期限（次月7日），未扣费");
		}
		JsonObject jsonObject4 = ((!(jsonObject["signinMonth"] is JsonObject jsonObject5)) ? null : (jsonObject5[text3] as JsonObject));
		JsonObject jsonObject6 = ((jsonObject4 == null) ? new JsonObject() : ((jsonObject4["days"] as JsonObject) ?? new JsonObject()));
		JsonObject jsonObject7 = ((jsonObject4 == null) ? new JsonObject() : ((jsonObject4["totalReward"] as JsonObject) ?? new JsonObject()));
		if (flag)
		{
			if (jsonObject7.ContainsKey(text2))
			{
				return Error("该档累计签到奖励已经领取");
			}
			if (SignedDays(jsonObject6, dateTime2, dateTime) < num)
			{
				return Error("本月签到天数不足，未领取奖励");
			}
		}
		else if (jsonObject6.ContainsKey(text2))
		{
			return Error("这一天已经签到，不能重复领取");
		}
		JsonArray jsonArray = Rewards(jsonObject3);
		JsonArray jsonArray2 = new JsonArray();
		int num3 = 0;
		int num4 = 0;
		int num5 = 0;
		if (route == "scene.activityHandler.resigninMonthDayReward")
		{
			switch (N(request["type"]))
			{
			case 1:
				if (S(jsonObject3["reSign_type"]) != "item")
				{
					return Error("补签材料配置不支持，未扣费");
				}
				num3 = N(jsonObject3["reSign_subType"]);
				num4 = N(jsonObject3["reSign_count"]);
				if (num3 < 1 || num4 < 1)
				{
					throw new InvalidDataException("Invalid resign item");
				}
				if ((int)Call(s, "GetBagItemCount", new object[1] { num3 }) < num4)
				{
					return Error("补签卡不足，未扣费");
				}
				break;
			case 0:
				num5 = N(jsonObject3["signinPointTicket"]);
				if (num5 < 1)
				{
					throw new InvalidDataException("Invalid resign price");
				}
				if ((int)Call(s, "GetMoney", new object[1] { "ticket" }) < num5)
				{
					return Error("点券不足，未补签或扣费");
				}
				break;
			default:
				return Error("请选择补签卡或点券，未扣费");
			}
		}
		string text4 = Capacity(s, jsonObject, jsonArray, num3, num4);
		if (text4 != null)
		{
			return Error(text4);
		}
		JsonObject v = (JsonObject)jsonObject.DeepClone();
		JsonObject v2 = (JsonObject)((JsonObject)Field(s, "user")).DeepClone();
		try
		{
			Normalize(jsonObject, dateTime);
			JsonObject jsonObject8 = (JsonObject)jsonObject["signinMonth"][text3];
			if (num3 > 0)
			{
				Call(s, "ConsumeBagItem", new object[2] { num3, num4 });
				jsonArray2.Add(new JsonObject
				{
					["type"] = "item",
					["subType"] = num3,
					["count"] = num4
				});
			}
			if (num5 > 0)
			{
				Call(s, "SetMoney", new object[2]
				{
					"ticket",
					checked((int)Call(s, "GetMoney", new object[1] { "ticket" }) - num5)
				});
				jsonArray2.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "ticket",
					["count"] = num5
				});
			}
			foreach (JsonObject item in jsonArray)
			{
				Call(s, "AddGiveToBag", new object[1] { item });
			}
			((JsonObject)jsonObject8[flag ? "totalReward" : "days"])[text2] = true;
			Call(s, "Save", Array.Empty<object>());
			JsonObject jsonObject10 = new JsonObject
			{
				["code"] = 200,
				["give"] = jsonArray,
				["consume"] = jsonArray2
			};
			Attach(jsonObject10, jsonObject, dateTime);
			return jsonObject10;
		}
		catch
		{
			Set(s, "info", v);
			Set(s, "user", v2);
			throw;
		}
	}

	internal static JsonObject Handle(object s, string route, JsonObject request)
	{
		switch (route)
		{
		default:
			if (!(route == "scene.activityHandler.openSigninMonthZhizun"))
			{
				JsonObject jsonObject = (JsonObject)Call(s, "HandleCoreBeforeMonthlySignin", new object[2] { route, request });
				if (route == "connector.entryHandler.entry" && N(jsonObject["code"]) == 200 && jsonObject["info"] is JsonObject && Active(s))
				{
					DateTime today = Today();
					JsonObject v = (JsonObject)Info(s).DeepClone();
					JsonObject v2 = (JsonObject)((JsonObject)Field(s, "user")).DeepClone();
					try
					{
						if (Normalize(Info(s), today))
						{
							Call(s, "Save", Array.Empty<object>());
						}
						Attach((JsonObject)jsonObject["info"], Info(s), today);
					}
					catch
					{
						Set(s, "info", v);
						Set(s, "user", v2);
						throw;
					}
				}
				return jsonObject;
			}
			goto case "scene.activityHandler.getSigninMonthDayReward";
		case "scene.activityHandler.getSigninMonthDayReward":
		case "scene.activityHandler.resigninMonthDayReward":
		case "scene.activityHandler.getSigninMonthTotalReward":
			lock (Field(s, "stateGate"))
			{
				return Execute(s, route, request);
			}
		}
	}
}
