using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class LivenessHandlerContract
{

	private const string Key = "__localGrowth";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static JsonObject Error(string t)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = t,
			["error"] = t
		};
	}

	private static JsonObject Table(GameState s, string n)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, n);
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalGrowthRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["period"]) != "BeijingDayMondayWeek")
		{
			throw new InvalidOperationException("Invalid growth rules");
		}
		return jsonObject;
	}

	private static string Owner(GameState s)
	{
		return (StoryPrototype.ActiveRecord(s) is JsonObject jsonObject && s.info["p1"] is JsonObject) ? (S(jsonObject["_id"]) + "|" + S(jsonObject["__dataId"])) : "";
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localGrowth"] as JsonObject;
		if (s.info["__localGrowth"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s)))
		{
			throw new InvalidOperationException("Invalid growth save owner/version");
		}
		return jsonObject;
	}

	private static string Day(DateTime now)
	{
		return now.ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static string Week(DateTime now)
	{
		return Day(now.Date.AddDays((0 - (now.DayOfWeek + 6)) % 7));
	}

	private static bool Back(GameState s, string day)
	{
		return S(State(s)?["lastDay"]) != "" && string.CompareOrdinal(day, S(State(s)?["lastDay"])) < 0;
	}

	private static bool Has(JsonNode a, int id)
	{
		if (a is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item) == id)
				{
					return true;
				}
			}
		}
		return false;
	}

	private static JsonObject Writable(GameState s, string day, string week)
	{
		JsonObject jsonObject = State(s);
		bool flag = false;
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s)
			};
			s.info["__localGrowth"] = jsonObject;
			flag = true;
		}
		if (S(jsonObject["day"]) != day)
		{
			jsonObject["day"] = day;
			jsonObject["progress"] = new JsonObject();
			jsonObject["claimed"] = new JsonArray();
			jsonObject["dayRewards"] = new JsonArray();
			jsonObject["dayPoint"] = 0;
			flag = true;
		}
		if (S(jsonObject["week"]) != week)
		{
			jsonObject["week"] = week;
			jsonObject["weekPoint"] = 0;
			jsonObject["weekRewards"] = new JsonArray();
			flag = true;
		}
		jsonObject["lastDay"] = day;
		if (flag)
		{
			jsonObject["token"] = Guid.NewGuid().ToString("N");
		}
		return jsonObject;
	}

	private static string Gate(GameState s, string day)
	{
		if (Owner(s) == "")
		{
			return "请先进入有效角色存档";
		}
		if (Back(s, day))
		{
			return "系统日期早于本档活跃记录，请校准日期";
		}
		return null;
	}

	private static bool Eligible(GameState s, JsonObject task, JsonObject state)
	{
		int num = N(s.info["p1"]?["level"]);
		if (num < N(task["level"]) || num > N(task["levelMax"], 999))
		{
			return false;
		}
		int num2 = N(task["dungeonId"]);
		if (num2 > 0 && (bool)StoryPrototype.IsStory(s) && Pass(s, num2) < 1)
		{
			return false;
		}
		int num3 = N(task["showPreTaskId"]);
		return num3 <= 0 || Has(state?["claimed"], num3);
	}

	private static int Pass(GameState s, int mid)
	{
		if (s.info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == mid)
				{
					return Math.Max(0, N(item?["passNum"]));
				}
			}
		}
		return 0;
	}

	private static JsonObject Metrics(GameState s)
	{
		JsonObject jsonObject = new JsonObject();
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (!(s.info[propertyName] is JsonObject jsonObject2) || N(jsonObject2["charId"]) <= 0)
			{
				continue;
			}
			JsonObject jsonObject3 = new JsonObject
			{
				["name"] = S(jsonObject2["name"]),
				["level"] = N(jsonObject2["level"]),
				["charId"] = N(jsonObject2["charId"])
			};
			string[] array2 = new string[5] { "hpMax", "mpMax", "atk", "phyDef", "magRes" };
			foreach (string text in array2)
			{
				double num = Convert.ToDouble(s.GetEffectiveRoleAttribute(jsonObject2, text), CultureInfo.InvariantCulture);
				if (!double.IsFinite(num) || num < 0.0)
				{
					throw new InvalidOperationException("Invalid role attribute");
				}
				jsonObject3[text] = Math.Round(num, 2);
			}
			int num2 = 0;
			if (jsonObject2["equipments"] is JsonObject jsonObject4)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject4)
				{
					if (item.Value is JsonObject)
					{
						num2++;
					}
				}
			}
			jsonObject3["equipmentSlots"] = num2;
			jsonObject[propertyName] = jsonObject3;
		}
		return jsonObject;
	}

	private static JsonObject Snapshot(GameState s, string day, string week)
	{
		JsonObject jsonObject = State(s);
		JsonArray jsonArray = new JsonArray();
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["tasks"])
		{
			JsonObject jsonObject2 = (JsonObject)item.Value;
			int id = N(jsonObject2["id"]);
			if (Eligible(s, jsonObject2, jsonObject) || Has(jsonObject?["claimed"], id))
			{
				int num = N(jsonObject?["progress"]?[item.Key]);
				JsonObject jsonObject3 = (JsonObject)jsonObject2.DeepClone();
				jsonObject3["progress"] = Math.Min(N(jsonObject2["target"]), num);
				jsonObject3["claimed"] = Has(jsonObject?["claimed"], id);
				jsonObject3["ready"] = num >= N(jsonObject2["target"]) && !Has(jsonObject?["claimed"], id);
				jsonArray.Add(jsonObject3);
			}
		}
		JsonArray jsonArray2 = new JsonArray();
		foreach (KeyValuePair<string, JsonNode> item2 in (JsonObject)Rules(s)["rewards"])
		{
			JsonObject jsonObject4 = (JsonObject)item2.Value;
			JsonObject jsonObject5 = (JsonObject)jsonObject4.DeepClone();
			bool flag = S(jsonObject4["period"]) == "day";
			jsonObject5["claimed"] = Has(jsonObject?[flag ? "dayRewards" : "weekRewards"], N(jsonObject4["id"]));
			jsonObject5["ready"] = S(jsonObject4["enabled"]) == "true" && N(jsonObject?[flag ? "dayPoint" : "weekPoint"]) >= N(jsonObject4["point"]) && !Has(jsonObject?[flag ? "dayRewards" : "weekRewards"], N(jsonObject4["id"]));
			jsonArray2.Add(jsonObject5);
		}
		return new JsonObject
		{
			["code"] = 200,
			["day"] = day,
			["week"] = week,
			["token"] = S(jsonObject?["token"]),
			["dayPoint"] = N(jsonObject?["dayPoint"]),
			["weekPoint"] = N(jsonObject?["weekPoint"]),
			["tasks"] = jsonArray,
			["rewards"] = jsonArray2,
			["metrics"] = Metrics(s),
			["notes"] = Rules(s)["notes"].DeepClone()
		};
	}

	private static JsonObject Query(GameState s, string day, string week)
	{
		string text = Gate(s, day);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		bool flag = jsonObject == null || S(jsonObject["day"]) != day || S(jsonObject["week"]) != week;
		Writable(s, day, week);
		if (flag)
		{
			s.Save();
		}
		return Snapshot(s, day, week);
	}

	private static JsonObject Claim(GameState s, JsonObject q, string day, string week, bool reward)
	{
		string text = Gate(s, day);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		if (jsonObject == null || S(q?["token"]).Length != 32 || S(q["token"]) != S(jsonObject["token"]) || S(q["day"]) != day || S(jsonObject["day"]) != day || S(jsonObject["week"]) != week)
		{
			return Error("活跃记录已变化、跨日或本次已处理，请刷新后领取");
		}
		int num = N(q?["id"]);
		if (!(Rules(s)[reward ? "rewards" : "tasks"]?[num.ToString()] is JsonObject jsonObject2))
		{
			return Error("该任务或奖励暂未接入");
		}
		JsonArray jsonArray = new JsonArray();
		checked
		{
			if (!reward)
			{
				if (!Eligible(s, jsonObject2, jsonObject))
				{
					return Error("未达到原任务等级、前置关卡或前置活跃任务条件");
				}
				if (Has(jsonObject["claimed"], num))
				{
					return Error("今日任务积分已经领取");
				}
				if (N(jsonObject["progress"]?[num.ToString()]) < N(jsonObject2["target"]))
				{
					return Error("任务尚未完成");
				}
				int num2 = N(jsonObject2["activePoint"]);
				if (num2 <= 0 || num2 > 1000)
				{
					throw new InvalidOperationException("Invalid active points");
				}
				jsonObject["dayPoint"] = N(jsonObject["dayPoint"]) + num2;
				jsonObject["weekPoint"] = N(jsonObject["weekPoint"]) + num2;
				((JsonArray)jsonObject["claimed"]).Add(num);
			}
			else
			{
				if (S(jsonObject2["enabled"]) != "true")
				{
					return Error(S(jsonObject2["reason"]));
				}
				bool flag = S(jsonObject2["period"]) == "day";
				string propertyName = (flag ? "dayRewards" : "weekRewards");
				if (Has(jsonObject[propertyName], num))
				{
					return Error("本周期奖励已领取");
				}
				if (N(jsonObject[flag ? "dayPoint" : "weekPoint"]) < N(jsonObject2["point"]))
				{
					return Error("活跃分不足，请先领取已完成任务的积分");
				}
				JsonObject jsonObject3 = Table(s, "Prop");
				Dictionary<int, long> dictionary = (Dictionary<int, long>)StriveGiftHandlerContract.Quantities(s.info);
				Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
				foreach (JsonNode item in (JsonArray)jsonObject2["items"])
				{
					int num3 = N(item["id"]);
					int num4 = N(item["count"]);
					if (!(jsonObject3[num3.ToString()] is JsonObject jsonObject4) || num4 < 1)
					{
						throw new InvalidOperationException("Invalid growth item reward");
					}
					dictionary2.TryGetValue(num3, out var value);
					dictionary2[num3] = value + num4;
					jsonArray.Add(new JsonObject
					{
						["type"] = "item",
						["subType"] = num3,
						["count"] = num4,
						["isConsume"] = N(jsonObject4["isConsume"])
					});
				}
				text = (string)StriveGiftHandlerContract.Capacity(s.info, jsonObject3, dictionary, dictionary2);
				if (text != null)
				{
					return Error(text);
				}
				foreach (JsonObject item2 in jsonArray)
				{
					s.AddGiveToBag(item2);
				}
				Dictionary<int, long> dictionary3 = (Dictionary<int, long>)StriveGiftHandlerContract.Quantities(s.info);
				foreach (KeyValuePair<int, long> item3 in dictionary2)
				{
					dictionary3.TryGetValue(item3.Key, out var value2);
					if (value2 != item3.Value)
					{
						throw new InvalidOperationException("Growth grant mismatch");
					}
				}
				((JsonArray)jsonObject[propertyName]).Add(num);
			}
			jsonObject["token"] = Guid.NewGuid().ToString("N");
			s.Save();
			JsonObject jsonObject6 = Snapshot(s, day, week);
			jsonObject6["give"] = jsonArray;
			return jsonObject6;
		}
	}

	private static int Consume(JsonObject r, string money)
	{
		long num = 0L;
		if (r?["consume"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (S(item?["type"]) == "coin" && S(item?["subType"]) == money)
				{
					num += Math.Max(0, N(item?["count"]));
				}
			}
		}
		return (int)Math.Min(2147483647L, num);
	}

	private static void Add(JsonObject state, JsonObject task, int value)
	{
		string propertyName = S(task["id"]);
		int num = N(task["target"]);
		state["progress"][propertyName] = (int)Math.Min(num, (long)N(state["progress"]?[propertyName]) + (long)value);
	}

	private static bool Observe(GameState s, string route, JsonObject r, string owner, int ticket, int spirit, int mid, int passes, string day, string week)
	{
		if (N(r?["code"]) != 200 || Owner(s) == "" || Back(s, day))
		{
			return false;
		}
		bool flag = route == "connector.entryHandler.entry";
		if (!flag && owner != Owner(s))
		{
			return false;
		}
		int num = ((!flag) ? Math.Min(Consume(r, "ticket"), Math.Max(0, ticket - (int)s.GetMoney("ticket"))) : 0);
		int num2 = ((!flag) ? Math.Min(Consume(r, "spirit"), Math.Max(0, spirit - (int)s.GetMoney("spirit"))) : 0);
		bool flag2 = route == "scene.copyHandler.finishSingleCopy" && mid > 0 && Pass(s, mid) > passes;
		if (!flag && num == 0 && num2 == 0 && !flag2)
		{
			return false;
		}
		string text = State(s)?.ToJsonString();
		JsonObject jsonObject = Writable(s, day, week);
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["tasks"])
		{
			JsonObject jsonObject2 = (JsonObject)item.Value;
			int num3 = N(s.info["p1"]?["level"]);
			if (num3 < N(jsonObject2["level"]) || num3 > N(jsonObject2["levelMax"], 999))
			{
				continue;
			}
			int num4 = N(jsonObject2["dungeonId"]);
			if (num4 > 0 && (bool)StoryPrototype.IsStory(s) && Pass(s, num4) < 1)
			{
				continue;
			}
			switch (S(jsonObject2["kind"]))
			{
			case "login":
				if (flag)
				{
					Add(jsonObject, jsonObject2, 1);
				}
				break;
			case "ticket":
				Add(jsonObject, jsonObject2, num);
				break;
			case "spirit":
				Add(jsonObject, jsonObject2, num2);
				break;
			default:
				if (flag2 && Has(jsonObject2["mids"], mid))
				{
					Add(jsonObject, jsonObject2, 1);
				}
				break;
			}
		}
		return text != jsonObject.ToJsonString();
	}

	internal readonly record struct Observation(string Owner, int Ticket, int Spirit, int Mid, int Passes,
		string Day, string Week);

	internal static JsonObject TryHandle(GameState s, string route, JsonObject q, out Observation before)
	{
		before = default;
		DateTime now = DateTime.UtcNow.AddHours(8);
		string day = Day(now), week = Week(now);
		switch (route)
		{
		case "scene.livenessHandler.getLocalGrowth":
			return Query(s, day, week);
		case "scene.livenessHandler.claimLocalTask":
			return Claim(s, q, day, week, reward: false);
		case "scene.livenessHandler.claimLocalReward":
			return Claim(s, q, day, week, reward: true);
		case "scene.questHandler.commitQuest" or "scene.questHandler.activeAddQuestProgress"
			when N(q?["qId"], N(q?["id"])) is >= 990001 and <= 990032:
		case "scene.livenessHandler.getReward":
			return Error("请通过成长之路基础版领取；旧接口不能改写本地活跃记录");
		}

		// 结算会清理关卡，消费会改变余额。先记录归属与基数，成功后再统计差额。
		string owner = Owner(s);
		bool active = owner != "";
		bool finish = active && route == "scene.copyHandler.finishSingleCopy" && s.activeCopy != null;
		int mid = finish ? N(s.activeCopy["mid"]) : 0;
		before = new Observation(owner, active ? s.GetMoney("ticket") : 0, active ? s.GetMoney("spirit") : 0,
			mid, finish ? Pass(s, mid) : 0, day, week);
		return null;
	}

	internal static void Complete(GameState s, string route, JsonObject reply, Observation before)
	{
		if (N(reply?["code"]) != 200) return;
		if (route is not ("connector.entryHandler.entry" or "scene.copyHandler.finishSingleCopy")
			&& Consume(reply, "ticket") == 0 && Consume(reply, "spirit") == 0) return;

		var previous = s.info["__localGrowth"]?.DeepClone();
		bool changed;
		try
		{
			changed = Observe(s, route, reply, before.Owner, before.Ticket, before.Spirit,
				before.Mid, before.Passes, before.Day, before.Week);
		}
		catch (Exception ex)
		{
			// 成长统计是附加操作，失败时只还原统计，不撤销已完成的消费或结算。
			if (previous == null) s.info.Remove("__localGrowth");
			else s.info["__localGrowth"] = previous;
			DiagnosticLog.Write("[growth] observation failed: " + ex.GetType().Name);
			return;
		}
		if (changed) s.Save();
	}
}
