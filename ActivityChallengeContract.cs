using System;
using System.Globalization;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class ActivityChallengeContract
{

	private const string StateKey = "__localActivityChallenge";

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static object Help(object s, string type, string method, object[] a)
	{
		return s.GetType().Assembly.GetType(type, throwOnError: true).GetMethod(method, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, a);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int Group(int mid)
	{
		int result;
		switch (mid)
		{
		default:
			result = 0;
			break;
		case 500106:
		case 500133:
			result = 24;
			break;
		case 500120:
		case 500127:
			result = 20;
			break;
		}
		return result;
	}

	private static string Day()
	{
		return DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static bool Active(object s)
	{
		return Info(s)?["p1"] is JsonObject && Help(s, "StoryPrototype", "ActiveRecord", new object[1] { s }) != null;
	}

	private static JsonObject Rules(object s)
	{
		JsonObject jsonObject = (JsonObject)Help(s, "MarketplaceSpecialGrant", "Table", new object[2] { s, "LocalActivityChallengeRules" });
		if (N(jsonObject["version"]) != 1)
		{
			throw new InvalidOperationException("Invalid local activity challenge rules");
		}
		return jsonObject;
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

	private static JsonObject State(object s)
	{
		return Info(s)?["__localActivityChallenge"] as JsonObject;
	}

	private static bool Rollback(object s, string day)
	{
		string text = S(State(s)?["lastDay"]);
		return text.Length > 0 && string.CompareOrdinal(day, text) < 0;
	}

	private static JsonObject ExistingGroup(object s, int group, string day)
	{
		JsonObject jsonObject = State(s)?["groups"]?[group.ToString(CultureInfo.InvariantCulture)] as JsonObject;
		return (S(jsonObject?["day"]) == day) ? jsonObject : null;
	}

	private static int Used(JsonObject row)
	{
		int num = N(row?["used"]);
		if (num < 0 || num > 2)
		{
			throw new InvalidOperationException("Invalid saved activity free count");
		}
		return num;
	}

	private static JsonObject Snapshot(object s)
	{
		string text = Day();
		JsonObject jsonObject = new JsonObject();
		bool flag = Rollback(s, text);
		int[] array = new int[2] { 20, 24 };
		for (int i = 0; i < array.Length; i++)
		{
			int num = array[i];
			JsonObject jsonObject2 = ExistingGroup(s, num, text);
			int num2 = Used(jsonObject2);
			int num3 = N(jsonObject2?["paid"]);
			if (num3 < 0)
			{
				throw new InvalidOperationException("Invalid saved activity paid count");
			}
			jsonObject[num.ToString(CultureInfo.InvariantCulture)] = new JsonObject
			{
				["id"] = num,
				["name"] = ((num == 20) ? "GM切磋" : "中元驱邪"),
				["freeLimit"] = 2,
				["used"] = num2,
				["paidEntries"] = num3,
				["freeRemain"] = Math.Max(0, 2 - num2),
				["nextCost"] = ((num2 >= 2) ? 200 : 0),
				["paidCost"] = 200,
				["stageIds"] = ((num == 20) ? new JsonArray(new JsonNode[2] { 500120, 500127 }) : new JsonArray(new JsonNode[2] { 500106, 500133 }))
			};
		}
		return new JsonObject
		{
			["version"] = 1,
			["serverDay"] = text,
			["clockRollback"] = flag,
			["groups"] = jsonObject
		};
	}

	private static void Attach(object s, JsonObject result)
	{
		result["localActivityChallenge"] = Snapshot(s);
	}

	private static JsonObject Fail(object s, string text)
	{
		JsonObject result = Error(text);
		if (Active(s))
		{
			Attach(s, result);
		}
		return result;
	}

	private static bool Passed(JsonObject info, int id)
	{
		if (id <= 0)
		{
			return true;
		}
		if (info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == id && N(item?["passNum"]) > 0)
				{
					return true;
				}
			}
		}
		return false;
	}

	private static bool Completed(JsonObject info, int id)
	{
		if (id <= 0)
		{
			return true;
		}
		if (info["task"]?["quest"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == id && N(item?["status"]) == 3)
				{
					return true;
				}
			}
		}
		return false;
	}

	private static string Eligible(object s, JsonObject rule)
	{
		JsonObject jsonObject = Info(s);
		if (N((jsonObject["p1"] is JsonObject jsonObject2) ? jsonObject2["level"] : null) < N(rule["level"], 30))
		{
			return "需要角色达到" + N(rule["level"], 30) + "级，未扣次或扣费";
		}
		string[] array = S(rule["requiredDungeons"]).Split(';');
		foreach (string s2 in array)
		{
			if (int.TryParse(s2, out var result) && result > 0 && !Passed(jsonObject, result))
			{
				return "请先通关前置关卡，未扣次或扣费";
			}
		}
		if (!Completed(jsonObject, N(rule["taskId"])))
		{
			return "请先完成并领取前置任务，未扣次或扣费";
		}
		int num = N(rule["hideAfterDungeonId"]);
		if (num > 0 && Passed(jsonObject, num))
		{
			return "当前角色不再满足活动前置条件";
		}
		int num2 = N(rule["roleConditions"]);
		if (num2 != 0)
		{
			throw new InvalidOperationException("Unsupported activity role condition; do not relax prerequisites");
		}
		return null;
	}

	private static JsonObject WritableGroup(object s, int group, string day)
	{
		JsonObject jsonObject = Info(s);
		JsonObject jsonObject2 = jsonObject["__localActivityChallenge"] as JsonObject;
		if (jsonObject2 == null)
		{
			jsonObject2 = (JsonObject)(jsonObject["__localActivityChallenge"] = new JsonObject
			{
				["version"] = 1,
				["groups"] = new JsonObject()
			});
		}
		if (N(jsonObject2["version"]) != 1)
		{
			throw new InvalidOperationException("Unsupported activity save version");
		}
		JsonObject jsonObject3 = jsonObject2["groups"] as JsonObject;
		if (jsonObject3 == null)
		{
			jsonObject3 = (JsonObject)(jsonObject2["groups"] = new JsonObject());
		}
		string propertyName = group.ToString(CultureInfo.InvariantCulture);
		JsonObject jsonObject4 = jsonObject3[propertyName] as JsonObject;
		if (S(jsonObject4?["day"]) != day)
		{
			jsonObject4 = (JsonObject)(jsonObject3[propertyName] = new JsonObject
			{
				["day"] = day,
				["used"] = 0,
				["paid"] = 0
			});
		}
		jsonObject2["lastDay"] = day;
		return jsonObject4;
	}

	internal static JsonObject Create(object s, JsonObject request)
	{
		int num = N(request?["mid"]);
		int num2 = Group(num);
		if (num2 == 0)
		{
			return (JsonObject)Call(s, "CreateSinglePlayerCopyBeforeActivityChallenge", new object[1] { request });
		}
		if (!Active(s))
		{
			return Error("请先进入有效存档");
		}
		string text = Day();
		if (Rollback(s, text))
		{
			return Fail(s, "系统日期早于本档活动记录，请校准日期，未扣次或扣费");
		}
		if (!(Rules(s)["stages"]?[num.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) || N(jsonObject["group"]) != num2 || N(jsonObject["freeLimit"]) != 2 || N(jsonObject["paidCost"]) != 200)
		{
			return Fail(s, "活动规则不完整，未扣次或扣费");
		}
		string text2 = Eligible(s, jsonObject);
		if (text2 != null)
		{
			return Fail(s, text2);
		}
		if (Field(s, "activeCopy") != null)
		{
			return Fail(s, "已有进行中的关卡，请先结束或返回主城，未重复扣次或扣费");
		}
		int num3 = Used(ExistingGroup(s, num2, text));
		int num4 = ((num3 >= 2) ? 200 : 0);
		if (num4 > 0 && N(request?["localActivityCost"], -1) != 200)
		{
			return Fail(s, "今日免费次数已用完，每次需要200点券，请确认后再挑战");
		}
		if (num4 > 0 && (int)Call(s, "GetMoney", new object[1] { "ticket" }) < num4)
		{
			return Fail(s, "点券不足，需要200点券，未扣次或扣费");
		}
		JsonObject jsonObject2 = (JsonObject)Call(s, "CreateSinglePlayerCopyBeforeActivityChallenge", new object[1] { request });
		if (N(jsonObject2?["code"], -1) != 200)
		{
			return jsonObject2;
		}
		if (!(Field(s, "activeCopy") is JsonObject jsonObject3) || N(jsonObject3["mid"]) != num || !(bool)Help(s, "StageSessionGuard", "Matches", new object[1] { s }))
		{
			throw new InvalidOperationException("Activity creation did not produce an owned encounter");
		}
		string text3 = Guid.NewGuid().ToString("N");
		JsonObject jsonObject4 = WritableGroup(s, num2, text);
		checked
		{
			if (num4 == 0)
			{
				jsonObject4["used"] = num3 + 1;
			}
			else
			{
				Call(s, "SetMoney", new object[2]
				{
					"ticket",
					(int)Call(s, "GetMoney", new object[1] { "ticket" }) - num4
				});
				jsonObject4["paid"] = N(jsonObject4["paid"]) + 1;
			}
			jsonObject4["lastEntry"] = new JsonObject
			{
				["session"] = text3,
				["mid"] = num,
				["day"] = text,
				["cost"] = num4,
				["status"] = "active"
			};
			jsonObject3["__localActivityEntry"] = jsonObject4["lastEntry"].DeepClone();
			JsonArray jsonArray = jsonObject2["consume"] as JsonArray;
			if (jsonArray == null)
			{
				jsonArray = (JsonArray)(jsonObject2["consume"] = new JsonArray());
			}
			if (num4 > 0)
			{
				jsonArray.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "ticket",
					["count"] = num4
				});
			}
			jsonObject2["localActivitySession"] = text3;
			Attach(s, jsonObject2);
			Call(s, "Save", Array.Empty<object>());
			return jsonObject2;
		}
	}

	internal static JsonObject Finish(object s, JsonObject request)
	{
		JsonObject jsonObject = Field(s, "activeCopy") as JsonObject;
		int num = N(jsonObject?["mid"]);
		int num2 = Group(num);
		if (num2 == 0)
		{
			return (JsonObject)Help(s, "StageContract", "FinishBeforeActivityChallenge", new object[2] { s, request });
		}
		if (!(bool)Help(s, "StageSessionGuard", "Matches", new object[1] { s }))
		{
			return Fail(s, "关卡所属存档已变化，未结算");
		}
		string text = S((jsonObject?["__localActivityEntry"] is JsonObject jsonObject2) ? jsonObject2["session"] : null);
		if (text.Length != 32 || S(request?["localActivitySession"]) != text)
		{
			return Fail(s, "活动结算标识不匹配，请勿重复提交旧关卡结果");
		}
		if (request?["mid"] != null && N(request["mid"]) != num)
		{
			return Fail(s, "活动关卡不匹配，未结算");
		}
		JsonObject jsonObject3 = ((State(s)?["groups"]?[num2.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject4) ? jsonObject4["lastEntry"] : null) as JsonObject;
		if (S(jsonObject3?["session"]) != text || S(jsonObject3?["status"]) != "active")
		{
			return Fail(s, "本次活动已经结算，未重复发奖");
		}
		jsonObject3["status"] = "settled";
		JsonObject jsonObject5 = (JsonObject)Help(s, "StageContract", "FinishBeforeActivityChallenge", new object[2] { s, request });
		if (N(jsonObject5?["code"], -1) != 200)
		{
			jsonObject3["status"] = "active";
		}
		else
		{
			Attach(s, jsonObject5);
		}
		return jsonObject5;
	}

	internal static JsonObject Handle(object s, string route, JsonObject request)
	{
		if (route == "scene.activityHandler.getLocalActivityChallenge")
		{
			if (!Active(s))
			{
				return Error("请先进入有效存档");
			}
			if (Rollback(s, Day()))
			{
				return Fail(s, "系统日期早于本档活动记录，请校准日期后再挑战");
			}
			JsonObject result = new JsonObject { ["code"] = 200 };
			Attach(s, result);
			return result;
		}
		JsonObject jsonObject = (JsonObject)Call(s, "HandleCoreBeforeActivityChallenge", new object[2] { route, request });
		if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && jsonObject["info"] is JsonObject jsonObject2 && Active(s))
		{
			jsonObject2["localActivityChallenge"] = Snapshot(s);
		}
		return jsonObject;
	}
}
