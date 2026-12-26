using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class DailyHandlerContract
{

	private const string Key = "__localDailyV1";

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

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = s.Config.Game("LocalDailyRules");
		if (N(jsonObject["version"]) != 1)
		{
			throw new InvalidOperationException("Daily rules version");
		}
		return jsonObject;
	}

	private static JsonObject Stage(GameState s, int mid)
	{
		return Rules(s)["stages"]?[mid.ToString()] as JsonObject;
	}

	private static bool Entry(JsonObject st)
	{
		return S(st?["entry"]) == "true";
	}

	private static string Owner(GameState s)
	{
		return (StoryPrototype.ActiveRecord(s) is JsonObject jsonObject && s.info["p1"] is JsonObject) ? (S(jsonObject["_id"]) + "|" + S(jsonObject["__dataId"])) : "";
	}

	private static string Day()
	{
		return DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static DateTime Date(string day)
	{
		return DateTime.ParseExact(day, "yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static string Week(string day)
	{
		DateTime dateTime = Date(day);
		return dateTime.AddDays((0 - (dateTime.DayOfWeek + 6)) % 7).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localDailyV1"] as JsonObject;
		if (s.info["__localDailyV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s)))
		{
			throw new InvalidOperationException("Daily save owner/version");
		}
		return jsonObject;
	}

	private static string Gate(GameState s)
	{
		if (Owner(s) == "")
		{
			return "请先进入角色存档";
		}
		string text = S(State(s)?["lastDay"]);
		return (text != "" && string.CompareOrdinal(Day(), text) < 0) ? "系统日期早于本档记录，请校准日期" : null;
	}

	private static bool Passed(GameState s, int id)
	{
		if (id <= 0)
		{
			return true;
		}
		if (s.info["dungeon"] is JsonArray jsonArray)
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

	private static bool HasId(string ids, int id)
	{
		string[] array = ids.Split(';');
		foreach (string s in array)
		{
			if (int.TryParse(s, out var result) && result == id)
			{
				return true;
			}
		}
		return false;
	}

	private static string Prerequisites(GameState s, string ids)
	{
		if (!(bool)StoryPrototype.IsStory(s))
		{
			return null;
		}
		string[] array = ids.Split(';');
		foreach (string s2 in array)
		{
			if (int.TryParse(s2, out var result) && result > 0 && !Passed(s, result))
			{
				JsonObject jsonObject = s.Config.Game("Dungeon");
				string text = S(jsonObject[result.ToString()]?["name"]);
				return "需先通关：" + ((text != "") ? text : ("关卡 " + result));
			}
		}
		return null;
	}

	internal static string OpenGate(GameState s, JsonObject row)
	{
		if (N(s.info["p1"]?["level"]) < N(row["level"]))
		{
			return "需角色达到 " + N(row["level"]) + " 级";
		}
		bool flag = (bool)StoryPrototype.IsStory(s);
		string text = Prerequisites(s, S(row["dungeonId"]));
		if (text != null)
		{
			return text;
		}
		int num = N(row["taskId"]);
		bool flag2 = !flag || num <= 0;
		if (flag && s.info["task"]?["quest"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == num && N(item?["status"]) == 3)
				{
					flag2 = true;
				}
			}
		}
		if (!flag2)
		{
			return "需完成并领取前置任务 " + num;
		}
		if (N(row["roleConditions"]) != 0)
		{
			return "该角色条件尚未接入";
		}
		if (flag && N(row["hideAfterDungeonId"]) > 0 && Passed(s, N(row["hideAfterDungeonId"])))
		{
			return "当前存档不满足开放条件";
		}
		return null;
	}

	private static string Eligible(GameState s, JsonObject st)
	{
		if (st == null)
		{
			return "该玩法暂未接入";
		}
		JsonObject jsonObject = Rules(s);
		string text = OpenGate(s, (JsonObject)jsonObject["dailyGate"]);
		if (text != null)
		{
			return text;
		}
		text = OpenGate(s, (JsonObject)jsonObject["groups"][S(st["group"])]["gate"]);
		if (text != null)
		{
			return text;
		}
		if (N(s.info["p1"]?["level"]) < N(st["level"]))
		{
			return "需角色达到 " + N(st["level"]) + " 级";
		}
		text = Prerequisites(s, S(st["previous"]));
		if (text != null)
		{
			return text;
		}
		int num = N(st["magicweaponId"]);
		if (num > 0)
		{
			bool flag = false;
			foreach (string player in new[]{"p1","p2"})
			{
				if (s.info[player]?["equipments"]?["amulet"] is JsonObject equipped &&
					N(equipped["id"]) == num && N(equipped["level"]) >= N(st["magicweaponLevel"])) flag = true;
			}
			JsonNode jsonNode = s.info["bag"]?["magicWeapon"];
			if (jsonNode is JsonArray jsonArray)
			{
				foreach (JsonNode item in jsonArray)
				{
					if (N(item?["id"]) == num && N(item?["level"]) >= N(st["magicweaponLevel"]))
					{
						flag = true;
					}
				}
			}
			if (jsonNode is JsonObject jsonObject2)
			{
				foreach (KeyValuePair<string, JsonNode> item2 in jsonObject2)
				{
					if (item2.Value is JsonObject jsonObject3 && (N(jsonObject3["id"]) == num || item2.Key == num.ToString()) && N(jsonObject3["level"]) >= N(st["magicweaponLevel"]))
					{
						flag = true;
					}
				}
			}
			if (!flag)
			{
				return "需对应法宝达到 " + N(st["magicweaponLevel"]) + " 级";
			}
		}
		return null;
	}

	private static JsonObject Writable(GameState s)
	{
		string text = Day();
		string text2 = Week(text);
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s),
				["lastDay"] = text,
				["offlineDays"] = 0,
				["token"] = Guid.NewGuid().ToString("N"),
				["groups"] = new JsonObject()
			};
			s.info["__localDailyV1"] = jsonObject;
		}
		string text3 = S(jsonObject["lastDay"]);
		if (text != text3)
		{
			int num = Math.Max(0, (Date(text) - Date(text3)).Days - 1);
			jsonObject["offlineDays"] = Math.Min(N(Rules(s)["offlineMax"], 5), checked(N(jsonObject["offlineDays"]) + num));
			jsonObject["lastDay"] = text;
			jsonObject["token"] = Guid.NewGuid().ToString("N");
		}
		foreach (JsonNode item in GroupIds(s))
		{
			string propertyName = S(item);
			JsonObject jsonObject2 = jsonObject["groups"][propertyName] as JsonObject;
			if (jsonObject2 == null)
			{
				jsonObject2 = new JsonObject();
				jsonObject["groups"][propertyName] = jsonObject2;
			}
			if (S(jsonObject2["day"]) != text)
			{
				jsonObject2["day"] = text;
				jsonObject2["used"] = 0;
				jsonObject2["paid"] = 0;
			}
			if (S(jsonObject2["week"]) != text2)
			{
				jsonObject2["week"] = text2;
				jsonObject2["exchanged"] = 0;
				jsonObject2.Remove("bestScore");
			}
		}
		return jsonObject;
	}

	private static int Used(JsonObject gr)
	{
		int num = N(gr?["used"]);
		if (num > 4 || num < 4-int.MaxValue)
		{
			throw new InvalidOperationException("Daily used outside range");
		}
		return num;
	}

	internal static JsonObject BuyForestRuns(GameState s, int mid, int count)
	{
		var stage = Stage(s,mid);
		string key = S(stage?["group"]);
		if (key is not ("25" or "27") || !Entry(stage) || BlockedForest(s,mid))
			return Error("请选择神兽森林关卡");
		string reason = Gate(s) ?? Eligible(s,stage);
		if (reason != null) return Error(reason);
		if (s.activeCopy != null) return Error("请先退出当前关卡");
		var cfg = Rules(s)["groups"][key].AsObject();
		int cost = checked(N(cfg["paidCost"])*count);
		int balance = Balance(s,"ticket");
		if (cost<=0 || balance<cost) return Error("点券不足或购买价格无效");
		var group = Writable(s)["groups"][key].AsObject();
		// 同组地图共享已用次数，负值代表预购的额外次数，读取时不能截断到零。
		int used = Used(group);
		if (used < 4-int.MaxValue+count) return Error("剩余次数过多");
		group["used"] = used-count;
		SetBalance(s,"ticket",balance-cost);
		SyncDaily(s);
		s.Save();
		var entries = cfg["entries"].AsArray();
		var counts = new JsonObject();
		foreach (var entry in entries) counts[S(entry)] = 0;
		counts[S(entries[0])] = used-count;
		return new JsonObject {
			["code"]=200, ["ticket"]=balance-cost, ["copyNum"]=counts,
			["dungeon"]=new JsonObject { ["id"]=N(entries[0]), ["dailyCount"]=used-count },
			["consume"]=new JsonArray(Coin("ticket",cost))
		};
	}

	private static JsonObject Coin(string type, int count)
	{
		return new JsonObject
		{
			["type"] = "coin",
			["subType"] = type,
			["count"] = count
		};
	}

	private static int Balance(GameState s, string kind)
	{
		if (kind == "energy" || kind == "sweepEnergy")
		{
			return Math.Max(0, N(s.info[kind]));
		}
		return (int)s.GetMoney(kind);
	}

	private static void SetBalance(GameState s, string kind, int n)
	{
		if (n < 0)
		{
			throw new InvalidOperationException("Negative balance");
		}
		if (kind == "energy" || kind == "sweepEnergy")
		{
			s.info[kind] = n;
		}
		else
		{
			s.SetMoney(kind, n);
		}
		if (Balance(s, kind) != n)
		{
			throw new InvalidOperationException("Daily currency mismatch");
		}
	}

	private static JsonArray Gift(GameState s, bool twice)
	{
		JsonArray jsonArray = new JsonArray();
		int num = N(State(s)?["offlineDays"]);
		if (!(Rules(s)["timeGift"]?[S(s.info["p1"]?["level"])] is JsonObject jsonObject))
		{
			throw new InvalidOperationException("Missing TimeGift level");
		}
		string[] array = S(jsonObject["subType"]).Split(',');
		string[] array2 = S(jsonObject["count"]).Split(',');
		if (array.Length != 4 || array2.Length != 4)
		{
			throw new InvalidOperationException("Unsupported TimeGift shape");
		}
		for (int i = 0; i < array.Length; i++)
		{
			int num2 = checked(int.Parse(array2[i], CultureInfo.InvariantCulture) * num * ((!twice) ? 1 : 2));
			if (!twice && (array[i] == "energy" || array[i] == "sweepEnergy"))
			{
				int num3 = N(jsonObject[(array[i] == "energy") ? "timeEnergyMax" : "sweepEnergyMax"]);
				num2 = Math.Min(num2, Math.Max(0, num3 - Balance(s, array[i])));
			}
			if (num2 > 0)
			{
				jsonArray.Add(Coin(array[i], num2));
			}
		}
		return jsonArray;
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = Rules(s);
		JsonArray jsonArray = new JsonArray();
		foreach (JsonNode item in GroupIds(s))
		{
			string text = S(item);
			JsonObject jsonObject3 = (JsonObject)jsonObject2["groups"][text];
			JsonObject jsonObject4 = (JsonObject)jsonObject["groups"][text];
			int num = Limit(s, jsonObject3);
			JsonArray jsonArray2 = new JsonArray();
			foreach (JsonNode item2 in (JsonArray)jsonObject3["entries"])
			{
				JsonObject jsonObject5 = Stage(s, N(item2));
				string text2 = Eligible(s, jsonObject5);
				jsonArray2.Add(new JsonObject
				{
					["id"] = N(item2),
					["group"] = int.Parse(text),
					["name"] = S(jsonObject5["name"]),
					["type"] = N(jsonObject5["type"]),
					["description"] = S(jsonObject5["description"]),
					["level"] = N(jsonObject5["level"]),
					["passed"] = Passed(s, N(item2)),
					["locked"] = text2 ?? ""
				});
			}
			JsonObject jsonObject6 = jsonObject3["exchange"] as JsonObject;
			string text3 = OpenGate(s, (JsonObject)jsonObject3["gate"]);
			if (jsonObject6 != null)
			{
				if (text3 == null && N(s.info["p1"]?["level"]) < N(jsonObject6["showLevel"]))
				{
					text3 = "需角色达到 " + N(jsonObject6["showLevel"]) + " 级";
				}
				if (text3 == null)
				{
					text3 = Prerequisites(s, S(jsonObject6["showDungeonId"]));
				}
			}
			jsonArray.Add(new JsonObject
			{
				["id"] = int.Parse(text),
				["name"] = S(jsonObject3["name"]),
				["category"] = S(jsonObject3["category"]),
				["remaining"] = Math.Max(0, num - Used(jsonObject4)),
				["freeLimit"] = num,
				["cost"] = N(jsonObject3["paidCost"]),
				["exchangeSupported"] = jsonObject6 != null,
				["exchangeCost"] = N(jsonObject6?["consume_count"]),
				["weekRemaining"] = ((jsonObject6 != null) ? Math.Max(0, N(jsonObject6["weekChangeNum"]) - N(jsonObject4["exchanged"])) : 0),
				["exchangeLocked"] = text3 ?? "",
				["stages"] = jsonArray2
			});
		}
		JsonNode jsonNode = jsonObject2["timeGift"]?[S(s.info["p1"]?["level"])];
		return new JsonObject
		{
			["code"] = 200,
			["day"] = Day(),
			["token"] = S(jsonObject["token"]),
			["groups"] = jsonArray,
			["unsupported"] = jsonObject2["unsupported"].DeepClone(),
			["boatLocked"] = OpenGate(s, (JsonObject)jsonObject2["boatGate"]) ?? "",
			["energy"] = Balance(s, "energy"),
			["sweepEnergy"] = Balance(s, "sweepEnergy"),
			["offlineDays"] = N(jsonObject["offlineDays"]),
			["normalGift"] = Gift(s, twice: false),
			["doubleGift"] = Gift(s, twice: true),
			["doubleCost"] = checked(N(jsonObject["offlineDays"]) * N(jsonNode?["doubleReceiveTicket"]))
		};
	}

	private static string MutationGate(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return text;
		}
		JsonObject jsonObject = State(s);
		if (jsonObject == null || S(q?["token"]).Length != 32 || S(q["token"]) != S(jsonObject["token"]) || S(q["day"]) != Day() || S(jsonObject["lastDay"]) != Day())
		{
			return "记录已变化或跨日，请刷新后重试";
		}
		return null;
	}

	private static JsonObject Exchange(GameState s, JsonObject q)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		text = OpenGate(s, (JsonObject)Rules(s)["boatGate"]);
		if (text != null)
		{
			return Error(text);
		}
		string propertyName = N(q?["id"]).ToString();
		if (!(Rules(s)["groups"]?[propertyName] is JsonObject jsonObject) || !(jsonObject["exchange"] is JsonObject))
		{
			return Error("该玩法次数兑换尚未接入");
		}
		text = OpenGate(s, (JsonObject)jsonObject["gate"]);
		if (text != null)
		{
			return Error(text);
		}
		JsonNode jsonNode = jsonObject["exchange"];
		if (N(s.info["p1"]?["level"]) < N(jsonNode["showLevel"]))
		{
			return Error("尚未达到兑换等级");
		}
		text = Prerequisites(s, S(jsonNode["showDungeonId"]));
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = State(s);
		JsonObject jsonObject3 = (JsonObject)jsonObject2["groups"][propertyName];
		if (Used(jsonObject3) <= 0)
		{
			return Error("当前没有已经消耗的免费次数");
		}
		if (N(jsonObject3["exchanged"]) >= N(jsonNode["weekChangeNum"]))
		{
			return Error("本周兑换次数已用完");
		}
		int num = N(jsonNode["consume_count"]);
		if (num <= 0 || Balance(s, "energy") < num)
		{
			return Error("时光能量不足");
		}
		SetBalance(s, "energy", Balance(s, "energy") - num);
		jsonObject3["used"] = Used(jsonObject3) - 1;
		jsonObject3["exchanged"] = checked(N(jsonObject3["exchanged"]) + 1);
		SyncDaily(s);
		jsonObject2["token"] = Guid.NewGuid().ToString("N");
		s.Save();
		JsonObject jsonObject4 = Snapshot(s);
		jsonObject4["consume"] = new JsonArray(Coin("energy", num));
		return jsonObject4;
	}

	private static JsonObject ClaimGift(GameState s, JsonObject q)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		text = OpenGate(s, (JsonObject)Rules(s)["boatGate"]);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q?["double"], -1);
		if (num < 0 || num > 1)
		{
			return Error("领取方式无效");
		}
		JsonObject jsonObject = State(s);
		int num2 = N(jsonObject["offlineDays"]);
		if (num2 <= 0)
		{
			return Error("暂无可寻回的离线礼包");
		}
		JsonArray jsonArray = Gift(s, num == 1);
		JsonNode jsonNode = Rules(s)["timeGift"][S(s.info["p1"]["level"])];
		int num3 = ((num == 1) ? checked(num2 * N(jsonNode["doubleReceiveTicket"])) : 0);
		if (Balance(s, "ticket") < num3)
		{
			return Error("点券不足");
		}
		foreach (JsonNode item in jsonArray)
		{
			string text2 = S(item["subType"]);
			if (text2 != "exp" && (long)Balance(s, text2) + (long)N(item["count"]) > int.MaxValue)
			{
				return Error("奖励将超过货币上限，请先消耗一些再领取");
			}
		}
		if (num3 > 0)
		{
			SetBalance(s, "ticket", Balance(s, "ticket") - num3);
		}
		foreach (JsonObject item2 in jsonArray)
		{
			string text3 = S(item2["subType"]);
			if (text3 == "exp" || text3 == "spirit")
			{
				s.ApplyDropGive(item2);
			}
			else
			{
				SetBalance(s, text3, checked(Balance(s, text3) + N(item2["count"])));
			}
		}
		jsonObject["offlineDays"] = 0;
		jsonObject["token"] = Guid.NewGuid().ToString("N");
		s.Save();
		JsonObject jsonObject3 = Snapshot(s);
		jsonObject3["give"] = jsonArray;
		jsonObject3["consume"] = ((num3 > 0) ? new JsonArray(Coin("ticket", num3)) : new JsonArray());
		return jsonObject3;
	}

	internal static string TowerSweep(GameState s, int mid, JsonObject sweep, out bool paid, out int price, out Action spend)
	{
		paid = false;
		price = 0;
		spend = null;
		var stage = Stage(s,mid);
		string key = S(stage?["group"]);
		if (key is not ("3" or "5" or "7" or "25" or "27")) return "日常挑战关卡无效";
		if (key == "7")
		{
			int task = N(sweep["taskId"]);
			bool claimed = false;
			if (s.info["task"]?["quest"] is JsonArray quests)
				foreach (var q in quests)
					if (N(q?["id"]) == task && N(q?["status"]) == 3) claimed = true;
			if (!claimed || !Passed(s,mid)) return "请先通关并领取对应天树王支线奖励";
		}
		if (key == "5" && !Passed(s,mid)) return "请先通关对应殿";
		var reason = Eligible(s,stage);
		if (reason != null) return reason;
		int required = N(sweep["magicweaponId"]);
		bool Matches(JsonNode item)
		{
			if (item is not JsonObject relic) return false;
			int id = N(relic["id"]);
			return id == required || N(s.FeatureTable("Magicweapon")[id.ToString()]?["originalId"]) == required;
		}
		bool owned = Matches(s.info["p1"]?["equipments"]?["amulet"]) || Matches(s.info["p2"]?["equipments"]?["amulet"]);
		if (s.info["bag"]?["magicWeapon"] is JsonObject bag)
			foreach (var entry in bag) owned |= Matches(entry.Value);
		if (required > 0 && !owned) return "请先获得对应法宝";
		if (s.Power.Refresh().Maximum < N(sweep["powerMin"])) return "战力不足";
		var group = (JsonObject)Writable(s)["groups"][key];
		var cfg = (JsonObject)Rules(s)["groups"][key];
		paid = Used(group) >= Limit(s,cfg);
		price = N(cfg["paidCost"]);
		string field = paid ? "paid" : "used";
		spend = () => {
			group[field] = checked(N(group[field])+1);
			SyncDaily(s);
		};
		return null;
	}

	private static void SyncDaily(GameState s)
	{
		if (!(s.info["dungeon"] is JsonArray jsonArray))
		{
			return;
		}
		foreach (JsonNode item in GroupIds(s))
		{
			string propertyName = S(item);
			int num = Used((JsonObject)State(s)["groups"][propertyName]);
			JsonArray jsonArray2 = (JsonArray)Rules(s)["groups"][propertyName]["entries"];
			foreach (JsonNode item2 in jsonArray)
			{
				foreach (JsonNode item3 in jsonArray2)
				{
					if (N(item2?["id"]) == N(item3))
					{
						item2["dailyCount"] = 0;
					}
				}
			}
			int num2 = N(jsonArray2[0]);
			JsonObject jsonObject = null;
			foreach (JsonNode item4 in jsonArray)
			{
				if (N(item4?["id"]) == num2)
				{
					jsonObject = item4 as JsonObject;
				}
			}
			if (jsonObject == null)
			{
				jsonObject = new JsonObject
				{
					["id"] = num2,
					["passNum"] = 0,
					["allCount"] = 0,
					["star"] = 0,
					["starInfo"] = 0
				};
				jsonArray.Add(jsonObject);
			}
			jsonObject["dailyCount"] = num;
		}
	}

	private static bool SessionMatches(GameState s, JsonObject q, JsonObject copy)
	{
		JsonObject jsonObject = State(s)?["session"] as JsonObject;
		string text = S(jsonObject?["token"]);
		return text.Length == 32 && S(q?["localDailySession"]) == text && N(jsonObject?["mid"]) == N(copy?["mid"]) && S(copy?["__localDailyToken"]) == text && S(jsonObject?["status"]) == "active" && (bool)StageSessionGuard.Matches(s);
	}

	private static bool Edge(GameState s, int from, int to)
	{
		JsonObject jsonObject = Stage(s, from);
		JsonObject jsonObject2 = Stage(s, to);
		return jsonObject != null && jsonObject2 != null && !Entry(jsonObject2) && N(jsonObject["root"]) == N(jsonObject2["root"]) && HasId(S(jsonObject2["from"]), from);
	}

	private static string CheckRun(GameState s, JsonObject q, JsonObject stage, out JsonObject group, out int cost)
	{
		string key = S(stage["group"]);
		group = (JsonObject)State(s)["groups"][key];
		var rule = (JsonObject)Rules(s)["groups"][key];
		bool paid = Used(group) >= Limit(s, rule);
		cost = paid ? N(rule["paidCost"]) : 0;
		if (paid && (cost <= 0 || N(q["localDailyCost"], -1) != cost))
			return "免费次数已用完，请返回日常挑战确认点券消费";
		return cost > Balance(s, "ticket") ? "点券不足，未扣次" : null;
	}

	private static void SpendRun(GameState s, JsonObject group, int cost)
	{
		if (cost == 0)
			group["used"] = Used(group) + 1;
		else
		{
			SetBalance(s, "ticket", Balance(s, "ticket") - cost);
			group["paid"] = checked(N(group["paid"]) + 1);
		}
		State(s)["token"] = Guid.NewGuid().ToString("N");
	}

	private const int SweepScore = 100;

	private static JsonObject SweepBlessing(GameState s, JsonObject q)
	{
		string reason = MutationGate(s, q);
		if (reason != null) return Error(reason);
		if (s.activeCopy != null) return Error("请先结束当前战斗");
		int mid = N(q["mid"]);
		var stage = Stage(s, mid);
		if (S(stage?["kind"]) != "blessing" || !Entry(stage)) return Error("该关卡不能使用福禄寿速通");
		reason = Eligible(s, stage);
		if (reason != null) return Error(reason);
		if (N(s.FeatureRow("VIP", N(s.info["vip"]?["level"]))?["flsSweep"]) <= 0)
			return Error("当前 VIP 等级尚未开放福禄寿速通");

		Writable(s);
		reason = CheckRun(s, q, stage, out var group, out int cost);
		if (N(group["bestScore"]) < SweepScore) return Error("本周该星积分达到100后可速通");
		if (reason != null) return Error(reason);

		// 速通与手动挑战共用该星的免费次数和点券价格，不消耗速通能量。
		var buffs = BlessingRewards.Award(s, mid, SweepScore, out int buffId);
		SpendRun(s, group, cost);
		SyncDaily(s);
		s.Save();
		return new JsonObject {
			["code"] = 200, ["buffId"] = buffId, ["buffs"] = buffs,
			["dungeon"] = new JsonObject { ["id"] = mid, ["dailyCount"] = Used(group) },
			["consume"] = cost > 0 ? new JsonArray(Coin("ticket", cost)) : new JsonArray()
		};
	}

	internal static JsonObject Create(GameState s, JsonObject q)
	{
		int num = N(q?["mid"]);
		if (BlockedForest(s, num))
		{
			return Error("万象古树分支暂不可用，未扣除次数或物品");
		}
		JsonObject jsonObject = Stage(s, num);
		if (jsonObject == null)
		{
			return ActivityChallengeContract.Create(s, q);
		}
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = State(s);
		if (jsonObject2 == null)
		{
			return Error("请先打开日常挑战面板");
		}
		bool flag = Entry(jsonObject);
		JsonObject jsonObject3 = jsonObject2["session"] as JsonObject;
		int num2 = 0;
		JsonObject jsonObject4 = null;
		if (flag)
		{
			text = Eligible(s, jsonObject);
			if (text != null)
			{
				return Error(text);
			}
			bool flag2 = S(q?["localDailyToken"]) == S(jsonObject2["token"]) && S(q?["localDailyDay"]) == Day() && S(jsonObject2["lastDay"]) == Day();
			bool flag3 = jsonObject3 != null && S(q?["localDailySession"]) == S(jsonObject3["token"]) && N(jsonObject3["root"]) == num && S(jsonObject3["status"]) != "active";
			// 福禄寿每次再战都会重新读取次数，旧战斗会话不能代替本次的点券确认。
			if (!flag2 && (!flag3 || S(jsonObject["kind"]) == "blessing"))
			{
				return Error("请从日常挑战面板重新选择关卡");
			}
			if (s.activeCopy != null)
			{
				return Error("请先退出当前关卡");
			}
			Writable(s);
			text = CheckRun(s, q, jsonObject, out jsonObject4, out num2);
			if (text != null) return Error(text);
		}
		else if (jsonObject3 == null || S(q?["localDailySession"]) != S(jsonObject3["token"]) || ((!(S(jsonObject3["status"]) == "transition") || N(jsonObject3["next"]) != num) && !(S(jsonObject3["status"]) == "won")) || !Edge(s, N(jsonObject3["mid"]), num) || s.activeCopy != null)
		{
			return Error("房间跳转记录不匹配，请重新挑战该层");
		}
		JsonObject jsonObject6 = ActivityChallengeContract.Create(s, q);
		if (N(jsonObject6?["code"]) != 200)
		{
			return jsonObject6;
		}
		if (!(s.activeCopy is JsonObject jsonObject7) || N(jsonObject7["mid"]) != num || !(bool)StageSessionGuard.Matches(s))
		{
			throw new InvalidOperationException("Daily encounter ownership");
		}
		if (flag)
		{
			SpendRun(s, jsonObject4, num2);
			jsonObject3 = (JsonObject)(jsonObject2["session"] = new JsonObject
			{
				["token"] = Guid.NewGuid().ToString("N"),
				["root"] = num
			});
		}
		jsonObject3["mid"] = num;
		jsonObject3["next"] = 0;
		jsonObject3["status"] = "active";
		jsonObject7["__localDailyToken"] = S(jsonObject3["token"]);
		jsonObject6["localDailySession"] = S(jsonObject3["token"]);
		if (!(jsonObject6["consume"] is JsonArray))
		{
			jsonObject6["consume"] = new JsonArray();
		}
		if (num2 > 0)
		{
			((JsonArray)jsonObject6["consume"]).Add(Coin("ticket", num2));
		}
		SyncDaily(s);
		s.Save();
		return jsonObject6;
	}

	private static void EndSession(GameState s, JsonObject q, int mid, bool win)
	{
		JsonObject jsonObject = (JsonObject)State(s)["session"];
		int num = N(q?["localDailyNext"]);
		bool flag = Edge(s, mid, num);
		jsonObject["next"] = (flag ? num : 0);
		JsonObject jsonObject2 = jsonObject;
		string text;
		if (flag)
		{
			text = "transition";
		}
		else
		{
			text = (win ? "won" : "closed");
		}
		jsonObject2["status"] = text;
	}

	internal static JsonObject Finish(GameState s, JsonObject q)
	{
		JsonObject jsonObject = s.activeCopy as JsonObject;
		int num = N(jsonObject?["mid"]);
		JsonObject jsonObject2 = Stage(s, num);
		if (jsonObject2 == null)
		{
			return ActivityChallengeContract.Finish(s, q);
		}
		if (!SessionMatches(s, q, jsonObject))
		{
			return Error("挑战记录不匹配，未重复结算");
		}
		// 客户端结算积分已包含 VIP 加成，按单次成绩解锁该星本周的速通。
		int score = N(q?["sceneBuffScore"], -1);
		bool blessing = S(jsonObject2["kind"]) == "blessing";
		if (blessing && (S(q?["win"]) == "true" || N(q?["win"]) == 1) && (score < 0 || score > 9999))
		{
			return Error("祝福积分无效，未结算");
		}
		JsonObject jsonObject3 = ActivityChallengeContract.Finish(s, q);
		if (N(jsonObject3?["code"]) != 200)
		{
			return jsonObject3;
		}
		bool flag2 = S(jsonObject3["win"]) == "true" || N(jsonObject3["win"]) == 1 || S(jsonObject3["isWin"]) == "true" || N(jsonObject3["isWin"]) == 1;
		if (flag2 && N(jsonObject2["finishBId"]) > 0 && N(jsonObject2["finishBId"]) != num)
		{
			ProgressConsistency.RecordWin(s, N(jsonObject2["finishBId"]), N(jsonObject3["star"]), N(jsonObject3["starInfo"]));
		}
		if (flag2 && blessing)
		{
			jsonObject3["buffs"] = BlessingRewards.Award(s, num, score, out int buffId);
			jsonObject3["buffId"] = buffId;
			var group = Writable(s)["groups"][S(jsonObject2["group"])];
			if (buffId > 0 && score > N(group["bestScore"])) group["bestScore"] = score;
		}
		EndSession(s, q, num, flag2);
		SyncDaily(s);
		s.Save();
		return jsonObject3;
	}

	internal static JsonObject TryHandle(GameState s, string route, JsonObject q, out int? abandonedStage)
	{
		abandonedStage = null;
		switch (route)
		{
		case "scene.dailyHandler.getLocalDaily":
		{
			string text2 = Gate(s);
			if (text2 != null)
			{
				return Error(text2);
			}
			Writable(s);
			BlessingRewards.Sync(s);
			SyncDaily(s);
			s.Save();
			return Snapshot(s);
		}
		case "scene.dailyHandler.exchangeLocalCount":
			return Exchange(s, q);
		case "scene.copyHandler.sweepBuffCopy":
			return SweepBlessing(s, q);
		case "scene.dailyHandler.claimLocalTimeGift":
			return ClaimGift(s, q);
		case "scene.copyHandler.getTimeGift":
		case "scene.activityHandler.copyBuyCountByEnergy":
		case "scene.activityHandler.getTimeGift":
			return Error("请通过本地时光之舟领取或兑换");
		case "scene.copyHandler.canEnterCopy":
			int mid = N(q?["mid"]);
			if (BlockedForest(s, mid)) return Error("万象古树分支暂不可用");
			var stage = Stage(s, mid);
			if (stage != null && Entry(stage))
			{
				string reason = Gate(s) ?? Eligible(s, stage);
				if (reason != null) return Error(reason);
			}
			break;
		case "scene.petHandler.capture":
			if (N(s.activeCopy?["mid"]) is >= 300101 and <= 300113)
				return Error("本关为神兽装备材料副本，没有可捕捉灵宠");
			break;
		case "scene.copyHandler.abandonSingleCopy":
			int active = N(s.activeCopy?["mid"]);
			if (Stage(s, active) == null) break;
			if (!SessionMatches(s, q, s.activeCopy)) return Error("当前挑战记录不匹配");
			abandonedStage = active;
			break;
		}
		return null;
	}

	// 放弃关卡会清空 activeCopy，因此在请求前记录关卡，确认成功后再结束日常会话。
	internal static void Complete(GameState s, string route, JsonObject request, JsonObject reply, int? abandonedStage)
	{
		if (abandonedStage is int mid)
		{
			EndSession(s, request, mid, win: false);
			s.Save();
		}
		bool entering = route == "connector.entryHandler.entry";
		if (Owner(s) != "" && Gate(s) == null && (entering || (State(s) != null && S(State(s)["lastDay"]) != Day())))
		{
			Writable(s);
			SyncDaily(s);
			if (entering) State(s).Remove("session");
			s.Save();
		}
		if (Owner(s) != "" && BlessingRewards.Sync(s))
		{
			if (reply["info"] is JsonObject info) info["buffs"] = s.info["buffs"].DeepClone();
			s.Save();
		}
	}

	private static JsonArray GroupIds(GameState P_0)
	{
		return (JsonArray)Rules(P_0)["groupOrder"];
	}

	private static int Limit(GameState P_0, JsonObject P_1)
	{
		int num = N(P_1["freeLimit"]);
		string text = S(P_1["vipCounts"]);
		if (text != "" && text != "-1")
		{
			// 与入档、充值和客户端共用 VipProgress 换算后的等级。
			int num3 = Math.Max(0, N(P_0.info["vip"]?["level"]));
			string[] array = text.Split(';');
			if (num3 < array.Length && int.TryParse(array[num3], out var result2))
			{
				num += Math.Max(0, result2);
			}
		}
		if (num < 1 || num > 4)
		{
			throw new InvalidOperationException("Unsupported daily free limit");
		}
		return num;
	}

	private static bool BlockedForest(GameState P_0, int P_1)
	{
		if (Rules(P_0)["blockedForestStages"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item) == P_1)
				{
					return true;
				}
			}
		}
		return false;
	}
}
