using System;
using System.Collections.Generic;
using System.Globalization;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class JumpHandlerContract
{

	private const string Key = "__localJump";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static long L(JsonNode n, long f = -1L)
	{
		long result;
		return (n != null && long.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result)) ? result : f;
	}

	private static int N(JsonNode n, int f = -1)
	{
		long num = L(n, f);
		return (int)((num >= int.MinValue && num <= int.MaxValue) ? num : f);
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
	}

	private static string Day(long now)
	{
		return DateTimeOffset.FromUnixTimeMilliseconds(now).UtcDateTime.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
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

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localJump"] as JsonObject;
		if (s.info["__localJump"] != null && (jsonObject == null || N(jsonObject["version"]) != 1))
		{
			throw new InvalidOperationException("Invalid jump save");
		}
		return jsonObject;
	}

	private static JsonObject Session(GameState s)
	{
		return State(s)?["session"] as JsonObject;
	}

	private static int Used(GameState s, long now)
	{
		JsonObject jsonObject = State(s);
		int num = ((S(jsonObject?["day"]) == Day(now)) ? N(jsonObject?["used"], 0) : 0);
		if (num < 0 || num > 3)
		{
			throw new InvalidOperationException("Invalid jump counter");
		}
		return num;
	}

	private static bool Active(GameState s)
	{
		return s.info["p1"] is JsonObject && StoryPrototype.ActiveRecord(s) != null;
	}

	private static bool Rollback(GameState s, long now)
	{
		string text = S(State(s)?["lastDay"]);
		return text != "" && string.CompareOrdinal(Day(now), text) < 0;
	}

	private static JsonObject Snapshot(GameState s, long now)
	{
		return new JsonObject
		{
			["freeLimit"] = 3,
			["freeRemain"] = 3 - Used(s, now),
			["jumpFreeNum"] = Used(s, now),
			["reviveLimit"] = 3,
			["cost"] = 100,
			["meterMax"] = 200,
			["serverDay"] = Day(now),
			["clockRollback"] = Rollback(s, now)
		};
	}

	private static JsonObject Ok(GameState s, long now)
	{
		return new JsonObject
		{
			["code"] = 200,
			["jumpFreeNum"] = Used(s, now),
			["localJump"] = Snapshot(s, now),
			["consume"] = new JsonArray()
		};
	}

	private static string Gate(GameState s, long now)
	{
		if (!Active(s))
		{
			return "请先进入有效存档";
		}
		if (N(s.info["p1"]?["level"], 0) < 20)
		{
			return "七夕跳一跳需要角色达到20级";
		}
		bool flag = !(bool)StoryPrototype.IsStory(s);
		bool flag2 = false;
		if (s.info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == 1 && N(item?["passNum"], 0) > 0)
				{
					flag = true;
				}
			}
		}
		JsonArray jsonArray2 = (JsonArray)s.BuildClientQuestSnapshot();
		if (jsonArray2 != null)
		{
			foreach (JsonNode item2 in jsonArray2)
			{
				if (N(item2?["id"]) == 1 && N(item2?["status"]) == 3)
				{
					flag2 = true;
				}
			}
		}
		if (!flag || !flag2)
		{
			return "请先通关前置关卡并提交主线任务";
		}
		if (Rollback(s, now))
		{
			return "系统日期早于本档活动记录，请校准日期后再试";
		}
		return null;
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = (JsonObject)MarketplaceSpecialGrant.Table(s, "LocalJumpRules");
		if (N(jsonObject["version"]) != 1 || N(jsonObject["jump"]?["freeNum"]) != 3 || N(jsonObject["jump"]?["freeResurrectionNum"]) != 3 || N(jsonObject["jump"]?["meterMax"]) != 200 || N(jsonObject["jump"]?["challengeAgainTicket"]) != 100)
		{
			throw new InvalidOperationException("Invalid jump rules");
		}
		return jsonObject;
	}

	private static JsonObject Writable(GameState s, long now)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject { ["version"] = 1 };
			s.info["__localJump"] = jsonObject;
		}
		if (S(jsonObject["day"]) != Day(now))
		{
			jsonObject["day"] = Day(now);
			jsonObject["used"] = 0;
			jsonObject["paid"] = 0;
		}
		jsonObject["lastDay"] = Day(now);
		return jsonObject;
	}

	private static void Project(GameState s, long now)
	{
		JsonObject jsonObject = s.info["everyDaySetting"] as JsonObject;
		if (jsonObject == null)
		{
			jsonObject = new JsonObject();
			s.info["everyDaySetting"] = jsonObject;
		}
		jsonObject["jumpFreeNum"] = Used(s, now);
	}

	private static string Match(GameState s, JsonObject p, bool pending = false)
	{
		JsonObject jsonObject = Session(s);
		if (jsonObject == null || S(jsonObject["token"]) != S(p?["session"]) || S(p?["session"]).Length != 32)
		{
			return "跳跃会话不匹配，请重新开始";
		}
		if (S(jsonObject["status"]) != (pending ? "pending" : "active"))
		{
			return "本次跳跃已结束，不能重复操作";
		}
		return null;
	}

	private static JsonObject Begin(GameState s, JsonObject p, long now)
	{
		string text = Gate(s, now);
		if (text != null)
		{
			return Error(text);
		}
		Rules(s);
		if (s.activeCopy != null)
		{
			return Error("请先离开当前关卡再开始跳跃");
		}
		if (S(Session(s)?["status"]) == "active")
		{
			return Error("已有进行中的跳跃，请先退出或结算");
		}
		int num = ((Used(s, now) >= 3) ? 100 : 0);
		if (num > 0 && N(p?["confirmedCost"]) != 100)
		{
			return Error("今日3次免费机会已用完，请先确认100点券再挑战");
		}
		if (num > 0 && (int)s.GetMoney("ticket") < 100)
		{
			return Error("点券不足，本次未扣费");
		}
		JsonObject jsonObject = Writable(s, now);
		jsonObject["session"] = new JsonObject
		{
			["token"] = Guid.NewGuid().ToString("N"),
			["status"] = "pending",
			["created"] = now,
			["confirmedCost"] = num,
			["distance"] = 0,
			["revived"] = 0
		};
		s.Save();
		JsonObject jsonObject2 = Ok(s, now);
		jsonObject2["session"] = S(jsonObject["session"]["token"]);
		return jsonObject2;
	}

	private static JsonObject Ready(GameState s, JsonObject p, long now)
	{
		string text = Gate(s, now);
		if (text != null)
		{
			return Error(text);
		}
		Rules(s);
		if (s.activeCopy != null)
		{
			return Error("请先离开当前关卡再开始跳跃；未扣次数或点券");
		}
		JsonObject jsonObject = Session(s);
		if (jsonObject != null && S(jsonObject["token"]) == S(p?["session"]) && S(jsonObject["status"]) == "active")
		{
			return Ok(s, now);
		}
		text = Match(s, p, pending: true);
		if (text != null)
		{
			return Error(text);
		}
		long num = now - L(jsonObject["created"], -1L);
		if (num < 0 || num > 120000)
		{
			return Error("开局准备已超时，请重新打开活动；未扣次数或点券");
		}
		int num2 = ((Used(s, now) >= 3) ? 100 : 0);
		if (num2 > 0 && N(jsonObject["confirmedCost"]) != 100)
		{
			return Error("免费次数已变化，请重新确认后开局");
		}
		if (num2 > 0 && (int)s.GetMoney("ticket") < 100)
		{
			return Error("点券不足，本次未扣费");
		}
		JsonObject jsonObject2 = Writable(s, now);
		jsonObject = (JsonObject)jsonObject2["session"];
		if (num2 == 0)
		{
			jsonObject2["used"] = Used(s, now) + 1;
		}
		else
		{
			s.SetMoney("ticket", (int)s.GetMoney("ticket") - 100);
			jsonObject2["paid"] = checked(N(jsonObject2["paid"], 0) + 1);
		}
		jsonObject["status"] = "active";
		jsonObject["started"] = now;
		jsonObject["lastAt"] = now;
		jsonObject["cost"] = num2;
		Project(s, now);
		s.Save();
		JsonObject jsonObject3 = Ok(s, now);
		if (num2 > 0)
		{
			((JsonArray)jsonObject3["consume"]).Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = "ticket",
				["count"] = 100
			});
		}
		return jsonObject3;
	}

	private static string Distance(JsonObject j, JsonObject p, long now)
	{
		int num = N(p?["distance"]);
		if (num < 0 || num > 200 || num < N(j["distance"], 0))
		{
			return "跳跃距离异常，未结算";
		}
		long num2 = now - L(j["started"], -1L);
		if (num2 < 0 || num2 > 86400000)
		{
			return "跳跃会话时间异常，请重新开始";
		}
		if (num > 2 + num2 / 50)
		{
			return "距离与本次跳跃时间不符，未结算";
		}
		return null;
	}

	private static JsonObject Revive(GameState s, JsonObject p, long now)
	{
		string text = Gate(s, now) ?? Match(s, p);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Session(s);
		int num = N(p?["seq"]);
		int num2 = N(jsonObject["revived"], 0);
		if (num == num2 && num2 > 0)
		{
			JsonObject jsonObject2 = Ok(s, now);
			jsonObject2["revived"] = num2;
			return jsonObject2;
		}
		if (num != num2 + 1)
		{
			return Error("复活顺序异常");
		}
		if (num2 >= 3)
		{
			JsonObject jsonObject3 = Ok(s, now);
			jsonObject3["exhausted"] = true;
			jsonObject3["revived"] = 3;
			return jsonObject3;
		}
		text = Distance(jsonObject, p, now);
		if (text != null)
		{
			return Error(text);
		}
		if (now - L(jsonObject["lastAt"], -1L) < 150)
		{
			return Error("复活请求过快，请稍后重试");
		}
		jsonObject["revived"] = num2 + 1;
		jsonObject["distance"] = N(p["distance"]);
		jsonObject["lastAt"] = now;
		s.Save();
		JsonObject jsonObject4 = Ok(s, now);
		jsonObject4["revived"] = num2 + 1;
		return jsonObject4;
	}

	private static JsonObject End(GameState s, JsonObject p, long now)
	{
		string text = Gate(s, now) ?? Match(s, p);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Session(s);
		text = Distance(jsonObject, p, now);
		if (text != null)
		{
			return Error(text);
		}
		if (N(p?["revived"]) != N(jsonObject["revived"], 0))
		{
			return Error("复活记录不一致，未结算");
		}
		JsonObject jsonObject2 = Rules(s);
		int num = N(p["distance"]);
		int num2 = 0;
		string[] array = S(jsonObject2["jump"]["perItem"]).Split(';');
		foreach (string text2 in array)
		{
			string[] array2 = text2.Split(',');
			if (array2.Length != 2 || !int.TryParse(array2[0], out var result) || !int.TryParse(array2[1], out var result2))
			{
				throw new InvalidOperationException("Invalid jump tier");
			}
			if (num >= result)
			{
				num2 = result2;
			}
		}
		if (num2 < 0 || num2 > 10)
		{
			throw new InvalidOperationException("Invalid jump reward");
		}
		JsonObject jsonObject3 = (JsonObject)MarketplaceSpecialGrant.Table(s, "Prop");
		JsonArray jsonArray = new JsonArray();
		if (num2 > 0)
		{
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = 101022011,
				["count"] = num2,
				["isConsume"] = N(jsonObject3["101022011"]?["isConsume"], 0)
			});
		}
		if (num == 200)
		{
			JsonNode jsonNode = jsonObject2["reward"];
			if (N(jsonNode?["id"]) != 4045 || S(jsonNode["type"]) != "item" || S(jsonNode["subType"]) != "101098022" || S(jsonNode["count"]) != "1")
			{
				throw new InvalidOperationException("Invalid jump end reward");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = 101098022,
				["count"] = 1,
				["isConsume"] = N(jsonObject3["101098022"]?["isConsume"], 0)
			});
		}
		Dictionary<int, long> dictionary = (Dictionary<int, long>)StriveGiftHandlerContract.Quantities(s.info);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		foreach (JsonObject item in jsonArray)
		{
			int key = N(item["subType"]);
			if (!(jsonObject3[key.ToString()] is JsonObject))
			{
				throw new InvalidOperationException("Missing jump item");
			}
			dictionary2.TryGetValue(key, out var value);
			dictionary2[key] = checked(value + N(item["count"]));
		}
		string text3 = (string)StriveGiftHandlerContract.Capacity(s.info, jsonObject3, dictionary, dictionary2);
		if (text3 != null)
		{
			return Error("背包空间不足，请整理后重新领取本次跳跃奖励");
		}
		foreach (JsonObject item2 in jsonArray)
		{
			s.AddGiveToBag(item2);
		}
		StriveGiftHandlerContract.VerifyGrant(s.info, dictionary2);
		jsonObject["status"] = "settled";
		jsonObject["distance"] = num;
		jsonObject["settled"] = now;
		s.Save();
		JsonObject jsonObject6 = Ok(s, now);
		jsonObject6["give"] = jsonArray;
		return jsonObject6;
	}

	private static JsonObject Abandon(GameState s, JsonObject p, long now)
	{
		if (!Active(s))
		{
			return Error("请先进入存档");
		}
		JsonObject jsonObject = Session(s);
		if (jsonObject == null || S(jsonObject["token"]) != S(p?["session"]))
		{
			return Error("跳跃会话不匹配");
		}
		if (S(jsonObject["status"]) == "active" || S(jsonObject["status"]) == "pending")
		{
			jsonObject["status"] = "abandoned";
			s.Save();
		}
		return Ok(s, now);
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject p)
	{
		lock (s.stateGate)
		{
			long now = Now();
			switch (route)
			{
			default:
				if (!(route == "scene.activityHandler.abandonJump"))
				{
					JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalJumpContract(route, p);
					if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && Active(s))
					{
						JsonObject jsonObject2 = Session(s);
						if (jsonObject2 != null && (S(jsonObject2["status"]) == "active" || S(jsonObject2["status"]) == "pending"))
						{
							jsonObject2["status"] = "abandoned";
							s.Save();
						}
						((JsonObject)jsonObject["info"])["localJump"] = Snapshot(s, now);
						if (jsonObject["info"]?["everyDaySetting"] is JsonObject jsonObject3)
						{
							jsonObject3["jumpFreeNum"] = Used(s, now);
						}
					}
					return jsonObject;
				}
				goto case "scene.activityHandler.getLocalJump";
			case "scene.activityHandler.getLocalJump":
			case "scene.activityHandler.beginJump":
			case "scene.activityHandler.beginJumpWithTicket":
			case "scene.activityHandler.readyJump":
			case "scene.activityHandler.reviveJump":
			case "scene.activityHandler.endJump":
			{
				JsonNode value = s.info.DeepClone();
				JsonNode value2 = ((JsonObject)s.user).DeepClone();
				try
				{
					if (route.EndsWith("getLocalJump", StringComparison.Ordinal))
					{
						string text = Gate(s, now);
						return (text == null) ? Ok(s, now) : Error(text);
					}
					if (route.EndsWith("beginJump", StringComparison.Ordinal) || route.EndsWith("beginJumpWithTicket", StringComparison.Ordinal))
					{
						return Begin(s, p, now);
					}
					if (route.EndsWith("readyJump", StringComparison.Ordinal))
					{
						return Ready(s, p, now);
					}
					if (route.EndsWith("reviveJump", StringComparison.Ordinal))
					{
						return Revive(s, p, now);
					}
					if (route.EndsWith("endJump", StringComparison.Ordinal))
					{
						return End(s, p, now);
					}
					return Abandon(s, p, now);
				}
				catch
				{
					s.GetType().GetField("info", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, value);
					s.GetType().GetField("user", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, value2);
					throw;
				}
			}
			}
		}
	}
}
