using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class MonthCardHandlerContract
{

	private const string Before = "HandleCoreBeforeLocalMonthCard";

	private const string StateKey = "__localMonthCards";

	private static JsonObject O(JsonNode n)
	{
		return n as JsonObject;
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && result == decimal.Truncate(result)) ? ((int)result) : d;
	}

	private static string K(int n)
	{
		return n.ToString(CultureInfo.InvariantCulture);
	}

	private static bool Yes(JsonNode n)
	{
		return S(n) == "true" || N(n) > 0;
	}

	private static JsonObject Error(string m)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = m,
			["msg"] = m
		};
	}

	private static DateTime Today()
	{
		return DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8.0)).Date;
	}

	private static string Day(DateTime d)
	{
		return d.ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static bool Date(string s, out DateTime d)
	{
		return DateTime.TryParseExact(s, "yyyyMMdd", CultureInfo.InvariantCulture, DateTimeStyles.None, out d);
	}

	private static bool LegacyDate(string s, out DateTime d)
	{
		return Date(s, out d) || DateTime.TryParseExact(s, "yyyy/M/d", CultureInfo.InvariantCulture, DateTimeStyles.None, out d) || DateTime.TryParseExact(s, "yyyy-M-d", CultureInfo.InvariantCulture, DateTimeStyles.None, out d) || DateTime.TryParseExact(s, "yyyy/MM/dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out d) || DateTime.TryParseExact(s, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out d);
	}

	private static JsonObject Table(GameState s, string n)
	{
		string path = (string)s.featureConfigRoot;
		string text = Path.Combine(path, n + ".json");
		string text2 = Path.Combine(path, "game-config", n + ".json");
		if (!File.Exists(text) && File.Exists(text2))
		{
			text = text2;
		}
		return JsonNode.Parse((string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })).AsObject();
	}

	private static long L(JsonNode n, long fallback = 0L)
	{
		long result;
		return long.TryParse(S(n), out result) ? result : fallback;
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalMonthCardRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["scope"]) != "record" || S(jsonObject["dayPolicy"]) != "Beijing-daily-exact-duration")
		{
			throw new InvalidDataException("Invalid month card rules");
		}
		return jsonObject;
	}

	private static JsonObject Card(JsonObject rules, int id)
	{
		JsonObject jsonObject = O(rules["cards"]?[K(id)]);
		if (id < 1 || id > 4 || jsonObject == null || N(jsonObject["buffId"], -1) != -1 || S(jsonObject["type"]) != "coin" || S(jsonObject["subType"]) != "ticket" || N(jsonObject["usefulLife"]) != 30 || N(jsonObject["usefulLifeCanBuy"]) != 90 || N(jsonObject["count"]) < 1 || N(jsonObject["backYuanBao"]) < 1 || N(jsonObject["dailyYuanBao"]) < 1)
		{
			throw new InvalidDataException("Invalid month card definition");
		}
		return jsonObject;
	}

	private static bool Active(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.user;
		JsonArray jsonArray = jsonObject["records"] as JsonArray;
		int num = N(jsonObject["__activeSlot"], -1);
		return jsonArray != null && num >= 0 && num < jsonArray.Count && O(jsonArray[num]) != null && N(jsonArray[num]["status"]) != 0 && O(s.info["p1"]) != null;
	}

	private static string Gate(JsonObject info)
	{
		if (N(O(info["p1"])?["level"]) < 1)
		{
			return "角色尚未满足月卡解锁条件";
		}
		bool flag = false;
		if (info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == 1 && N(item?["passNum"]) > 0)
				{
					flag = true;
				}
			}
		}
		if (!flag)
		{
			return "通关碧玉径后可使用月卡";
		}
		JsonArray jsonArray2 = (info["task"]?["quest"] as JsonArray) ?? (info["quest"] as JsonArray);
		if (jsonArray2 != null)
		{
			foreach (JsonNode item2 in jsonArray2)
			{
				if (N(item2?["id"]) == 1 && N(item2?["status"]) == 3)
				{
					return null;
				}
			}
		}
		return "完成并提交前置主线任务后可使用月卡";
	}

	private static JsonObject Prepared(GameState s)
	{
		JsonObject jsonObject = s.info;
		JsonObject jsonObject2 = O(jsonObject["__localMonthCards"]);
		if (jsonObject2 != null)
		{
			if (N(jsonObject2["version"]) != 1 || O(jsonObject2["cards"]) == null)
			{
				throw new InvalidDataException("Invalid saved month card state");
			}
			return (JsonObject)jsonObject2.DeepClone();
		}
		if (jsonObject["__localMonthCards"] != null)
		{
			throw new InvalidDataException("Invalid month card state");
		}
		JsonObject jsonObject3 = new JsonObject
		{
			["version"] = 1,
			["cards"] = new JsonObject()
		};
		JsonObject jsonObject4 = O(jsonObject["monthCard"]);
		JsonObject jsonObject5 = (JsonObject)s.user;
		JsonArray jsonArray = jsonObject5["records"] as JsonArray;
		int num = N(jsonObject5["__activeSlot"], -1);
		string text = ((jsonArray != null && num >= 0 && num < jsonArray.Count) ? S(jsonArray[num]?["_id"]) : "");
		if (jsonObject4 != null && jsonObject4.Count > 0)
		{
			jsonObject3["legacySnapshot"] = jsonObject4.DeepClone();
		}
		if (jsonObject4 != null)
		{
			for (int i = 1; i <= 4; i++)
			{
				JsonObject jsonObject6 = O(jsonObject4[K(i)]) ?? ((text.Length > 0) ? O(jsonObject4[K(i) + "_" + text]) : null);
				if (jsonObject6 == null || !long.TryParse(S(jsonObject6["expiredTime"]), out var result) || result < 946684800000L || result > 4102444800000L)
				{
					continue;
				}
				JsonObject jsonObject7 = new JsonObject();
				JsonObject jsonObject8 = O(jsonObject6["history"]);
				if (jsonObject8 != null)
				{
					foreach (KeyValuePair<string, JsonNode> item in jsonObject8)
					{
						if (LegacyDate(item.Key, out var d))
						{
							jsonObject7[Day(d)] = true;
						}
					}
				}
				foreach (KeyValuePair<string, JsonNode> item2 in jsonObject7)
				{
					if (string.CompareOrdinal(item2.Key, S(jsonObject3["lastDay"])) > 0)
					{
						jsonObject3["lastDay"] = item2.Key;
					}
				}
				((JsonObject)jsonObject3["cards"])[K(i)] = new JsonObject
				{
					["expiredTime"] = result,
					["history"] = jsonObject7,
					["source"] = "legacy-expiredTime"
				};
			}
		}
		return jsonObject3;
	}

	private static JsonObject Row(JsonObject state, int id)
	{
		JsonObject jsonObject = O(state["cards"]?[K(id)]);
		if (jsonObject != null && (L(jsonObject["expiredTime"], 0L) < 946684800000L || L(jsonObject["expiredTime"], 0L) > 4102444800000L || O(jsonObject["history"]) == null))
		{
			throw new InvalidDataException("Invalid month card row");
		}
		return jsonObject;
	}

	private static bool Valid(JsonObject row, long now)
	{
		return row != null && now < L(row["expiredTime"], 0L);
	}

	private static bool Claimed(JsonObject row, string day)
	{
		return O(row?["history"])?.ContainsKey(day) ?? false;
	}

	private static JsonObject Snapshot(GameState s, JsonObject state, DateTime today)
	{
		JsonObject jsonObject = new JsonObject();
		for (int i = 1; i <= 4; i++)
		{
			JsonObject jsonObject2 = Row(state, i);
			if (jsonObject2 != null)
			{
				jsonObject[K(i)] = new JsonObject
				{
					["expiredTime"] = L(jsonObject2["expiredTime"], 0L),
					["history"] = jsonObject2["history"].DeepClone()
				};
			}
		}
		jsonObject["__local"] = new JsonObject
		{
			["version"] = 1,
			["scope"] = "record",
			["serverDay"] = Day(today),
			["serverTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
			["lastDay"] = S(state["lastDay"]),
			["speedCardAvailable"] = false
		};
		return jsonObject;
	}

	private static JsonObject Coin(string key, int count)
	{
		return new JsonObject
		{
			["type"] = "coin",
			["subType"] = key,
			["count"] = count
		};
	}

	private static JsonObject Execute(GameState s, string route, JsonObject request)
	{
		if (!Active(s))
		{
			return Error("请先进入有效存档");
		}
		JsonObject jsonObject = s.info;
		string text = Gate(jsonObject);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = Prepared(s);
		long num = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
		DateTime date = DateTimeOffset.FromUnixTimeMilliseconds(num).ToOffset(TimeSpan.FromHours(8.0)).Date;
		string text2 = Day(date);
		if (S(jsonObject2["lastDay"]).Length > 0 && string.CompareOrdinal(text2, S(jsonObject2["lastDay"])) < 0)
		{
			return Error("系统日期早于本档月卡记录，请校准日期后再试，未扣款");
		}
		if (route == "scene.activityHandler.getLocalMonthCards")
		{
			return new JsonObject
			{
				["code"] = 200,
				["monthCard"] = Snapshot(s, jsonObject2, date)
			};
		}
		JsonObject rules = Rules(s);
		int num2 = 0;
		int num3 = 0;
		JsonArray jsonArray = new JsonArray();
		JsonArray jsonArray2 = new JsonArray();
		if (route == "scene.shopHandler.buyMonthCard")
		{
			int num4 = N(request?["cardId"], -1);
			if (num4 == 5)
			{
				return Error("速通月卡的速通效果尚未完整接入，本地版暂不售卖，未扣款");
			}
			if (num4 < 1 || num4 > 4)
			{
				return Error("月卡编号无效，未扣款");
			}
			if (request.ContainsKey("count") && N(request["count"], -1) != 1)
			{
				return Error("每次只能购买或续期一张月卡");
			}
			JsonObject jsonObject3 = Card(rules, num4);
			JsonObject jsonObject4 = Row(jsonObject2, num4);
			long num5 = Math.Max(num, L(jsonObject4?["expiredTime"], 0L));
			if (num5 - num + 2592000000u > 7776000000L)
			{
				return Error("续期后剩余有效期不能超过90天，未扣款");
			}
			num3 = N(jsonObject3["count"]);
			num2 = N(jsonObject3["backYuanBao"]);
			if ((int)s.GetMoney("ticket") < num3)
			{
				return Error("点券不足，未购买月卡");
			}
			if (jsonObject4 == null)
			{
				jsonObject4 = new JsonObject { ["history"] = new JsonObject() };
				((JsonObject)jsonObject2["cards"])[K(num4)] = jsonObject4;
			}
			checked
			{
				jsonObject4["expiredTime"] = num5 + 2592000000u;
				jsonObject4["source"] = "local-purchase";
				jsonObject4["purchases"] = N(jsonObject4["purchases"]) + 1;
				jsonArray2.Add(Coin("ticket", num3));
			}
		}
		else
		{
			for (int i = 1; i <= 4; i++)
			{
				JsonObject jsonObject5 = Row(jsonObject2, i);
				if (Valid(jsonObject5, num) && !Claimed(jsonObject5, text2))
				{
					num2 = checked(num2 + N(Card(rules, i)["dailyYuanBao"]));
					((JsonObject)jsonObject5["history"])[text2] = true;
				}
			}
			if (num2 == 0)
			{
				return Error("今日没有可领取的月卡元宝，已领取或月卡已到期");
			}
		}
		int num6 = (int)s.GetMoney("yuanbao");
		if (num6 < 0 || (long)num6 + (long)num2 > 2000000000)
		{
			return Error("元宝数量将超过上限，本次操作未完成，未扣款");
		}
		checked
		{
			if (num3 > 0)
			{
				int num7 = (int)s.GetMoney("ticket") - num3;
				s.SetMoney("ticket", num7);
				if ((int)s.GetMoney("ticket") != num7)
				{
					throw new InvalidDataException("Ticket debit was not applied");
				}
			}
			s.SetMoney("yuanbao", num6 + num2);
		}
		if ((int)s.GetMoney("yuanbao") != num6 + num2)
		{
			throw new InvalidDataException("Month card reward was not applied");
		}
		jsonArray.Add(Coin("yuanbao", num2));
		jsonObject2["lastDay"] = text2;
		jsonObject["__localMonthCards"] = jsonObject2;
		JsonObject jsonObject6 = Snapshot(s, jsonObject2, date);
		jsonObject["monthCard"] = jsonObject6.DeepClone();
		s.Save();
		return new JsonObject
		{
			["code"] = 200,
			["monthCard"] = jsonObject6,
			["give"] = jsonArray,
			["consume"] = jsonArray2
		};
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject request)
	{
		if (route == "scene.shopHandler.buyMonthCard" || route == "scene.activityHandler.getMonthCardReward" || route == "scene.activityHandler.getLocalMonthCards")
		{
			return Execute(s, route, request);
		}
		JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalMonthCard(route, request);
		if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && O(jsonObject["info"]) != null && Active(s))
		{
			JsonObject jsonObject2 = s.info;
			JsonObject jsonObject3 = Prepared(s);
			if (jsonObject2["__localMonthCards"] == null)
			{
				jsonObject2["__localMonthCards"] = jsonObject3;
				s.Save();
			}
			((JsonObject)jsonObject["info"])["monthCard"] = Snapshot(s, jsonObject3, Today());
		}
		return jsonObject;
	}
}
