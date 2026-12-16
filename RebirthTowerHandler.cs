using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class RebirthTowerHandlerContract
{

	private const string Key = "__localCyclicTrialV1";

	private const string Pin = "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e";

	private const string Root = "scene.rebirthTowerHandler.";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : d;
	}

	private static double D(JsonNode n, double d = double.NaN)
	{
		double result;
		return (double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && double.IsFinite(result)) ? result : d;
	}

	private static bool B(JsonNode n)
	{
		return S(n) == "true" || N(n) == 1;
	}

	private static string V(JsonNode n)
	{
		decimal result;
		return decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) ? result.ToString("G29", CultureInfo.InvariantCulture) : S(n);
	}

	private static string Id()
	{
		return Guid.NewGuid().ToString("N");
	}

	private static bool Nonce(string x)
	{
		Guid result;
		return Guid.TryParseExact(x, "N", out result);
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
	}

	private static JsonObject Error(string x)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = x,
			["msg"] = x
		};
	}

	private static JsonObject Table(GameState s, string n)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, n);
	}

	private static JsonObject Row(GameState s, string t, int n)
	{
		return Table(s, t)[n.ToString(CultureInfo.InvariantCulture)] as JsonObject;
	}

	private static JsonObject Record(GameState s)
	{
		return StoryPrototype.ActiveRecord(s) as JsonObject;
	}

	private static string Owner(GameState s)
	{
		JsonObject jsonObject = Record(s);
		return (jsonObject != null && N(jsonObject["status"]) != 0 && S(jsonObject["_id"]) != "" && S(jsonObject["__dataId"]) != "" && s.info["p1"] is JsonObject) ? (S(jsonObject["_id"]) + "|" + S(jsonObject["__dataId"])) : "";
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalCyclicTrialRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["pin"]) != "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" || !(jsonObject["manifest"] is JsonArray jsonArray))
		{
			throw new InvalidOperationException("Cyclic schema mismatch");
		}
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>(StringComparer.Ordinal);
		StringBuilder stringBuilder = new StringBuilder();
		foreach (JsonNode item in jsonArray)
		{
			JsonArray jsonArray2 = (JsonArray)item;
			string text = S(jsonArray2[0]);
			string text2 = S(jsonArray2[1]);
			string text3 = S(jsonArray2[2]);
			JsonObject jsonObject2;
			if (text == "$gate")
			{
				jsonObject2 = jsonObject["gate"] as JsonObject;
			}
			else
			{
				if (!dictionary.TryGetValue(text, out var value))
				{
					value = (dictionary[text] = Table(s, text));
				}
				jsonObject2 = value[text2] as JsonObject;
			}
			if (jsonObject2 == null || V(jsonObject2[text3]) != S(jsonArray2[3]))
			{
				throw new InvalidOperationException("Cyclic original config mismatch: " + text + "/" + text2 + "/" + text3);
			}
			stringBuilder.Append(text).Append('|').Append(text2)
				.Append('|')
				.Append(text3)
				.Append('|')
				.Append(V(jsonObject2[text3]))
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" || Table(s, "MonsterCyclicTrial").Count != 30 || Table(s, "CyclicTrialReward").Count != 7)
		{
			throw new InvalidOperationException("Cyclic fingerprint mismatch");
		}
		return jsonObject;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localCyclicTrialV1"] as JsonObject;
		if (s.info["__localCyclicTrialV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s) || S(jsonObject["config"]) != "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" || N(jsonObject["cleared"], -1) < 0 || N(jsonObject["cleared"]) > 30 || N(jsonObject["score"], -1) < 0 || N(jsonObject["score"]) > 300000 || !(jsonObject["claimed"] is JsonObject)))
		{
			throw new InvalidOperationException("Cyclic saved identity/bounds mismatch");
		}
		return jsonObject;
	}

	private static JsonObject Ensure(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s),
				["config"] = "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e",
				["token"] = Id(),
				["revision"] = 0,
				["cleared"] = 0,
				["score"] = 0,
				["actor"] = 0,
				["charId"] = 0,
				["claimed"] = new JsonObject()
			};
			s.info["__localCyclicTrialV1"] = jsonObject;
		}
		return jsonObject;
	}

	private static string Gate(GameState s)
	{
		if (Owner(s) == "")
		{
			return "请先进入角色存档";
		}
		JsonObject jsonObject = Rules(s);
		return DailyHandlerContract.OpenGate(s, (JsonObject)jsonObject["gate"]) as string;
	}

	private static void Changed(JsonObject st)
	{
		st["token"] = Id();
		st["revision"] = checked(N(st["revision"]) + 1);
	}

	private static int Stage(JsonObject st)
	{
		return 1800101 + Math.Min(29, N(st["cleared"]));
	}

	private static JsonObject Native(GameState s)
	{
		JsonObject jsonObject = Ensure(s);
		int num = N(jsonObject["cleared"]);
		JsonObject jsonObject2 = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> item in Table(s, "CyclicTrialReward"))
		{
			if (N(jsonObject["claimed"]?[item.Key]) == 1)
			{
				jsonObject2[item.Key] = 2;
			}
			else if (num >= N(item.Value?["id"]) - 1800100)
			{
				jsonObject2[item.Key] = 1;
			}
		}
		return new JsonObject
		{
			["cur"] = Math.Min(29, num),
			["score"] = N(jsonObject["score"]),
			["reward"] = jsonObject2
		};
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = Ensure(s);
		return new JsonObject
		{
			["code"] = 200,
			["rebirthTower"] = Native(s),
			["localCyclicTrial"] = new JsonObject
			{
				["owner"] = Owner(s),
				["record"] = S(Record(s)["_id"]),
				["config"] = "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e",
				["token"] = S(jsonObject["token"]),
				["revision"] = N(jsonObject["revision"]),
				["cleared"] = N(jsonObject["cleared"]),
				["actor"] = N(jsonObject["actor"]),
				["charId"] = N(jsonObject["charId"]),
				["stage"] = Stage(jsonObject),
				["run"] = jsonObject["run"]?.DeepClone(),
				["permanent"] = true,
				["unlimited"] = true,
				["rank"] = false,
				["vote"] = false,
				["replay"] = false
			}
		};
	}

	private static JsonObject SaveResult(GameState s)
	{
		s.Save();
		return Snapshot(s);
	}

	private static string Stamp(GameState s, JsonObject q)
	{
		JsonObject jsonObject = State(s);
		return (q == null || jsonObject == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" || S(q["localToken"]) != S(jsonObject["token"])) ? "试炼记录已变化，请重新打开原版面板" : null;
	}

	private static string ActorCheck(GameState s, int actor)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = s.info["p" + actor] as JsonObject;
		if ((actor != 1 && actor != 2) || jsonObject2 == null || N(jsonObject2["charId"]) <= 0)
		{
			return "出战角色无效";
		}
		if (N(jsonObject?["actor"]) != 0 && (N(jsonObject["actor"]) != actor || N(jsonObject["charId"]) != N(jsonObject2["charId"])))
		{
			return "本期已选定出战角色，不能切换另一方";
		}
		JsonObject jsonObject3 = Row(s, "Dungeon", Stage(jsonObject));
		if (N(jsonObject2["level"]) < N(jsonObject3["needLevel"]))
		{
			return "出战角色等级不足20级";
		}
		JsonObject jsonObject4 = (JsonObject)GiftHandlerContract.Power(s);
		if (N(jsonObject4["p" + actor]) < N(jsonObject3["powerMin2"]))
		{
			return "需求战力：" + N(jsonObject3["powerMin2"]);
		}
		return null;
	}

	private static JsonObject GetInfo(GameState s, JsonObject q)
	{
		if (Owner(s) == "" || q == null || S(q["localRecord"]) != S(Record(s)["_id"]))
		{
			return Error("当前存档已变化，请重新打开试炼");
		}
		Rules(s);
		JsonObject jsonObject = Ensure(s);
		if (jsonObject["run"] is JsonObject jsonObject2 && (S(jsonObject2["status"]) == "prepared" || S(jsonObject2["status"]) == "active") && S(q["localLiveAttempt"]) != S(jsonObject2["id"]))
		{
			jsonObject2["status"] = "abandoned";
			Changed(jsonObject);
			s.Save();
		}
		JsonObject jsonObject3 = BagResult(s);
		jsonObject3["localCyclicTrial"]["gateError"] = Gate(s) ?? "";
		jsonObject3["localCyclicTrial"]["power"] = GiftHandlerContract.Power(s) as JsonObject;
		return jsonObject3;
	}

	private static JsonObject Start(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Ensure(s);
		JsonObject jsonObject2 = jsonObject["run"] as JsonObject;
		string text2 = S(q?["localRequest"]);
		int num = N(q?["localActor"]);
		if (q != null && S(q["localOwner"]) == Owner(s) && S(q["localConfig"]) == "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" && Nonce(text2) && jsonObject2 != null && S(jsonObject2["request"]) == text2)
		{
			if (N(jsonObject2["actor"]) != num || (S(jsonObject2["status"]) != "prepared" && S(jsonObject2["status"]) != "active"))
			{
				return Error("开始凭据已结束，请重开面板");
			}
			return OpenResult(s);
		}
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		if (!Nonce(text2) || N(q["localStage"]) != Stage(jsonObject))
		{
			return Error("试炼层数或开始凭据无效");
		}
		if (s.activeCopy != null)
		{
			return Error("请先退出当前副本");
		}
		text = ActorCheck(s, num);
		if (text != null)
		{
			return Error(text);
		}
		int num2 = Stage(jsonObject);
		if (!B(Rules(s)["availability"]?[num2.ToString()]?["available"]))
		{
			return Error("本层关键资源尚未齐全，暂不可用");
		}
		jsonObject["run"] = new JsonObject
		{
			["id"] = Id(),
			["request"] = text2,
			["owner"] = Owner(s),
			["actor"] = num,
			["charId"] = N(s.info["p" + num]["charId"]),
			["stage"] = num2,
			["base"] = Math.Min(29, N(jsonObject["cleared"])),
			["status"] = "prepared",
			["prepared"] = Now()
		};
		Changed(jsonObject);
		s.Save();
		return OpenResult(s);
	}

	private static JsonObject OpenResult(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = (JsonObject)jsonObject["run"];
		JsonObject jsonObject3 = Snapshot(s);
		JsonObject jsonObject4 = (JsonObject)s.BuildClientEntryInfoBeforeLocalCyclicTrial();
		JsonObject jsonObject5 = (JsonObject)jsonObject4["p" + N(jsonObject2["actor"])].DeepClone();
		if (jsonObject5["playerId"] == null)
		{
			jsonObject5["playerId"] = 1;
		}
		if (jsonObject5["name"] == null)
		{
			jsonObject5["name"] = "本地玩家";
		}
		jsonObject3["dungeonId"] = N(jsonObject2["stage"]);
		jsonObject3["isOnline"] = false;
		jsonObject3["needReport"] = false;
		jsonObject3["userdata"] = jsonObject5;
		return jsonObject3;
	}

	private static string Session(GameState s, JsonObject q, out JsonObject run)
	{
		run = null;
		if (Owner(s) == "")
		{
			return "请先进入角色存档";
		}
		Rules(s);
		run = State(s)?["run"] as JsonObject;
		if (q == null || run == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" || S(q["localAttempt"]) != S(run["id"]) || S(run["owner"]) != Owner(s) || N(q["localActor"]) != N(run["actor"]) || N(q["localStage"]) != N(run["stage"]) || N(s.info["p" + N(run["actor"])]?["charId"]) != N(run["charId"]))
		{
			return "本场试炼凭据已失效，请从原版面板重开";
		}
		return null;
	}

	private static JsonObject Begin(GameState s, JsonObject q)
	{
		string text = Session(s, q, out var run);
		if (text != null)
		{
			return Error(text);
		}
		if (S(run["status"]) == "active")
		{
			return Snapshot(s);
		}
		if (S(run["status"]) != "prepared")
		{
			return Error("本场已结束，请重新挑战");
		}
		text = ActorCheck(s, N(run["actor"]));
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		jsonObject["actor"] = N(run["actor"]);
		jsonObject["charId"] = N(run["charId"]);
		run["status"] = "active";
		run["begun"] = Now();
		Changed(jsonObject);
		return SaveResult(s);
	}

	private static JsonObject Finish(GameState s, JsonObject q)
	{
		string text = Session(s, q, out var run);
		if (text != null)
		{
			return Error(text);
		}
		if (S(run["status"]) == "won" || S(run["status"]) == "lost")
		{
			JsonObject jsonObject = Snapshot(s);
			jsonObject["win"] = ((S(run["status"]) == "won") ? 1 : 0);
			return jsonObject;
		}
		if (S(run["status"]) != "active")
		{
			return Error("本场未确认开战，未结算成绩");
		}
		double num = D(q["bossHp"]);
		double num2 = D(q["localBossHp"]);
		double num3 = D(q["localBossMax"]);
		double num4 = D(q["localTime"]);
		bool flag = B(q["localHasBoss"]);
		bool flag2 = B(q["localBossDead"]);
		bool flag3 = B(q["localAlive"]);
		JsonObject jsonObject2 = Row(s, "MonsterCyclicTrial", N(run["stage"]));
		if (!double.IsFinite(num) || num < 0.0 || num > 1.0 || !double.IsFinite(num4) || num4 < 0.0 || num4 > 180.01 || (double)Now() < D(run["begun"]))
		{
			return Error("本场血量或倒计时记录无效");
		}
		if (flag)
		{
			if (N(q["localBossId"]) != N(jsonObject2["monsterId"]) || !double.IsFinite(num2) || !double.IsFinite(num3) || num3 <= 0.0 || num2 > num3 + 0.01 || Math.Abs(num - Math.Clamp(num2 / num3, 0.0, 1.0)) > 0.00021)
			{
				return Error("本场BOSS记录不匹配，未推进层数");
			}
		}
		else if ((num < 1.0) | flag2)
		{
			return Error("尚无本场BOSS记录，未推进层数");
		}
		bool flag4 = ((flag && num == 0.0 && num2 <= 0.0) & flag2 & flag3) && num4 > 0.0;
		JsonObject jsonObject3 = State(s);
		int val = N(run["stage"]) - 1800100;
		if (flag4 && N(run["base"]) != Math.Min(29, N(jsonObject3["cleared"])))
		{
			return Error("本场进度已经变化，请重开试炼");
		}
		int num5 = checked(N(run["base"]) * N(Row(s, "CyclicTrial", 1)["score"]) + (int)Math.Floor((1.0 - num) * (double)N(Row(s, "CyclicTrial", 1)["score"])));
		if (flag4)
		{
			jsonObject3["cleared"] = Math.Max(N(jsonObject3["cleared"]), val);
		}
		jsonObject3["score"] = Math.Max(N(jsonObject3["score"]), Math.Min(N(Row(s, "CyclicTrial", 1)["medalScore"]), num5));
		run["status"] = (flag4 ? "won" : "lost");
		run["ended"] = Now();
		run["bossHp"] = num;
		run["score"] = num5;
		Changed(jsonObject3);
		JsonObject jsonObject4 = SaveResult(s);
		jsonObject4["win"] = (flag4 ? 1 : 0);
		return jsonObject4;
	}

	private static JsonObject Reward(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Ensure(s);
		int num = N(q?["id"]);
		JsonObject jsonObject2 = Row(s, "CyclicTrialReward", num);
		if (q == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" || jsonObject2 == null)
		{
			return Error("领取存档或奖励不匹配");
		}
		if (N(jsonObject["claimed"]?[num.ToString()]) == 1)
		{
			return BagResult(s);
		}
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		if (N(jsonObject["cleared"]) < num - 1800100)
		{
			return Error("尚未通关本档奖励要求的试炼层数");
		}
		int num2 = N(jsonObject2["subType"]);
		int num3 = N(jsonObject2["count"]);
		if (S(jsonObject2["type"]) != "item" || num2 <= 0 || num3 <= 0)
		{
			throw new InvalidOperationException("Cyclic native reward shape");
		}
		Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		dictionary.TryGetValue(num2, out var value);
		if (value < 0 || value + num3 > int.MaxValue)
		{
			return Error("道具数量已达上限，奖励仍可领取");
		}
		dictionary2[num2] = value + num3;
		if (AchievementHandlerContract.Capacity(s.info, Table(s, "Prop"), dictionary, dictionary2) is string x)
		{
			return Error(x);
		}
		s.ApplyDropGive(new JsonObject
			{
				["type"] = "item",
				["subType"] = num2,
				["count"] = num3,
				["index"] = 0
			});
		AchievementHandlerContract.VerifyGrant(s.info, dictionary2);
		jsonObject["claimed"][num.ToString()] = 1;
		Changed(jsonObject);
		s.Save();
		return BagResult(s);
	}

	private static JsonObject BagResult(GameState s)
	{
		JsonObject jsonObject = Snapshot(s);
		JsonObject jsonObject2 = (JsonObject)RecordHandlerContract.Snapshot(s);
		jsonObject["bag"] = jsonObject2["bag"].DeepClone();
		jsonObject["localBagCapacity"] = jsonObject2["localBagCapacity"].DeepClone();
		jsonObject["give"] = new JsonArray();
		return jsonObject;
	}

	internal static JsonObject Entry(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.BuildClientEntryInfoBeforeLocalCyclicTrial();
		if (!ConfigFiles.Exists(System.IO.Path.Combine(s.featureConfigRoot, "LocalCyclicTrialRules.json")))
			return jsonObject;
		if (Owner(s) != "")
		{
			jsonObject["rebirthTower"] = Native(s);
			jsonObject["localCyclicTrial"] = Snapshot(s)["localCyclicTrial"].DeepClone();
		}
		return jsonObject;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		switch (route)
		{
		case "scene.rebirthTowerHandler.getLocalInfo":
			return GetInfo(s, q);
		case "scene.rebirthTowerHandler.openChallenge":
			return Start(s, q);
		case "scene.rebirthTowerHandler.beginLocalChallenge":
			return Begin(s, q);
		case "scene.rebirthTowerHandler.endChallenge":
			return Finish(s, q);
		case "scene.rebirthTowerHandler.getReward":
			return Reward(s, q);
		default:
			if (route.StartsWith("scene.rebirthTowerHandler.", StringComparison.Ordinal))
			{
				return Error("排行、投票和回放需要完整线上服务，单机暂不可用");
			}
			if (route == "scene.copyHandler.createSinglePlayerCopy" || route == "scene.copyHandler.canEnterCopy")
			{
				int num = N(q?["mid"]);
				if (num >= 1800101 && num <= 1800130)
				{
					return Error("请从原版轮回试炼入口挑战");
				}
				JsonNode jsonNode = State(s)?["run"];
				if (S(jsonNode?["status"]) == "active" || S(jsonNode?["status"]) == "prepared")
				{
					return Error("请先返回轮回试炼原版面板结束本场挑战");
				}
			}
			return (JsonObject)s.HandleCoreBeforeLocalCyclicTrial(route, q);
		}
	}
}
