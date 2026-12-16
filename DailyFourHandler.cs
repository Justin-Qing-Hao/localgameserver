using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class DailyFourHandlerContract
{

	private const string Key = "__localTenFightV1";

	private const string Pin = "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b";

	private const string Root = "scene.localDailyFourHandler.";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : d;
	}

	private static double D(JsonNode n)
	{
		double result;
		return (double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && double.IsFinite(result)) ? result : double.NaN;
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

	private static bool Nonce(string n)
	{
		Guid result;
		return Guid.TryParseExact(n, "N", out result);
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
	}

	private static DateTime Today()
	{
		return DateTime.UtcNow.AddHours(8.0).Date;
	}

	private static int Day()
	{
		return int.Parse(Today().ToString("yyyyMMdd", CultureInfo.InvariantCulture), CultureInfo.InvariantCulture);
	}

	private static JsonObject Error(string e)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = e,
			["msg"] = e
		};
	}

	private static JsonObject Table(GameState s, string n)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, n);
	}

	private static JsonObject Row(GameState s, string t, int id)
	{
		return Table(s, t)[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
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
		JsonObject jsonObject = Table(s, "LocalDailyFourRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["pin"]) != "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" || !(jsonObject["manifest"] is JsonArray jsonArray))
		{
			throw new InvalidOperationException("Ten fight schema mismatch");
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
				throw new InvalidOperationException("Ten fight original configuration mismatch: " + text + "/" + text2 + "/" + text3);
			}
			stringBuilder.Append(text).Append('|').Append(text2)
				.Append('|')
				.Append(text3)
				.Append('|')
				.Append(V(jsonObject2[text3]))
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b")
		{
			throw new InvalidOperationException("Ten fight fingerprint mismatch");
		}
		return jsonObject;
	}

	private static JsonObject Halo(GameState s)
	{
		JsonObject jsonObject = s.info["halo"] as JsonObject;
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["bag"] = new JsonObject(),
				["body"] = -1,
				["haloMoney"] = 0
			};
			s.info["halo"] = jsonObject;
		}
		return jsonObject;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localTenFightV1"] as JsonObject;
		if (s.info["__localTenFightV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s) || S(jsonObject["config"]) != "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" || N(jsonObject["remain"], -1) < 0 || N(jsonObject["revision"], -1) < 0 || !Nonce(S(jsonObject["token"]))))
		{
			throw new InvalidOperationException("Ten fight saved identity/bounds mismatch");
		}
		return jsonObject;
	}

	private static void Changed(JsonObject st)
	{
		st["token"] = Id();
		st["revision"] = checked(N(st["revision"]) + 1);
	}

	private static JsonObject Ensure(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = Row(s, "HaloHelper", 1);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s),
				["config"] = "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b",
				["token"] = Id(),
				["revision"] = 0,
				["day"] = Day(),
				["remain"] = Math.Max(0, N(Halo(s)["haloRewardCnt"], N(jsonObject2["initChallengeNum"])))
			};
			s.info["__localTenFightV1"] = jsonObject;
		}
		int num = N(jsonObject["day"]);
		if (Day() > num)
		{
			if (!DateTime.TryParseExact(num.ToString(CultureInfo.InvariantCulture), "yyyyMMdd", CultureInfo.InvariantCulture, DateTimeStyles.None, out var result))
			{
				throw new InvalidOperationException("Ten fight calendar bounds");
			}
			long num2 = (long)(Today() - result.Date).TotalDays * N(jsonObject2["challengeNumDaily"]);
			int num3 = N(jsonObject["remain"]);
			if (num3 < N(jsonObject2["challengeNumMax"]))
			{
				jsonObject["remain"] = (int)Math.Min(N(jsonObject2["challengeNumMax"]), num3 + num2);
			}
			jsonObject["day"] = Day();
			Changed(jsonObject);
		}
		Halo(s)["haloRewardCnt"] = N(jsonObject["remain"]);
		return jsonObject;
	}

	private static int Stage(GameState s)
	{
		JsonObject jsonObject = Rules(s);
		string[] array = S(Row(s, "HaloHelper", 1)["dayDungeonId"]).Split(';');
		if (array.Length != 70 || !DateTime.TryParseExact(S(jsonObject["rotationAnchor"]), "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out var result))
		{
			throw new InvalidOperationException("Ten fight schedule schema");
		}
		long num = (long)(Today() - result.Date).TotalDays;
		int num2 = (int)((num % array.Length + array.Length) % array.Length);
		int num3 = int.Parse(array[num2], CultureInfo.InvariantCulture);
		if (num3 < 1500101 || num3 > 1500160 || !B(jsonObject["availability"]?[num3.ToString()]?["coreAvailable"]))
		{
			throw new InvalidOperationException("Ten fight selected resources unavailable");
		}
		return num3;
	}

	private static string Gate(GameState s)
	{
		if (Owner(s) == "")
		{
			return "请先进入角色存档";
		}
		return DailyHandlerContract.OpenGate(s, (JsonObject)Rules(s)["gate"]) as string;
	}

	private static string Actor(GameState s, int actor, int did)
	{
		JsonObject jsonObject = s.info["p" + actor] as JsonObject;
		if ((actor != 1 && actor != 2) || jsonObject == null || N(jsonObject["charId"]) <= 0)
		{
			return "出战角色无效";
		}
		JsonObject jsonObject2 = Row(s, "Dungeon", did);
		if (N(jsonObject["level"]) < N(jsonObject2["needLevel"]))
		{
			return "出战角色等级不足";
		}
		JsonObject jsonObject3 = (JsonObject)GiftHandlerContract.Power(s);
		return (N(jsonObject3["p" + actor]) < N(jsonObject2["powerMin2"])) ? "十绝阵需要48万战力" : null;
	}

	private static bool Pending(JsonNode r)
	{
		return S(r?["status"]) == "finished" && N(r?["score"]) > 0 && !B(r?["claimed"]);
	}

	private static JsonObject Snapshot(GameState s, bool bag = false)
	{
		JsonObject jsonObject = Ensure(s);
		JsonObject jsonObject2 = jsonObject["run"] as JsonObject;
		JsonObject jsonObject3 = new JsonObject
		{
			["code"] = 200,
			["dungeonId"] = Stage(s),
			["haloRewardCnt"] = N(jsonObject["remain"]),
			["halo"] = Halo(s).DeepClone(),
			["localDailyFour"] = new JsonObject
			{
				["owner"] = Owner(s),
				["record"] = S(Record(s)["_id"]),
				["config"] = "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b",
				["token"] = S(jsonObject["token"]),
				["revision"] = N(jsonObject["revision"]),
				["stage"] = Stage(s),
				["remain"] = N(jsonObject["remain"]),
				["pending"] = Pending(jsonObject2),
				["run"] = jsonObject2?.DeepClone()
			}
		};
		jsonObject3["ticket"] = (int)s.GetMoney("ticket");
		if (bag)
		{
			JsonObject jsonObject4 = (JsonObject)RecordHandlerContract.Snapshot(s);
			jsonObject3["bag"] = jsonObject4["bag"].DeepClone();
			jsonObject3["localBagCapacity"] = jsonObject4["localBagCapacity"].DeepClone();
		}
		return jsonObject3;
	}

	private static string Stamp(GameState s, JsonObject q)
	{
		JsonObject jsonObject = State(s);
		return (q == null || jsonObject == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" || S(q["localToken"]) != S(jsonObject["token"])) ? "阵位记录已变化，请重新打开十绝阵" : null;
	}

	private static JsonObject GetInfo(GameState s, JsonObject q)
	{
		if (Owner(s) == "" || q == null || S(q["localRecord"]) != S(Record(s)["_id"]))
		{
			return Error("当前存档已经变化，请重新打开十绝阵");
		}
		Rules(s);
		JsonObject jsonObject = Ensure(s);
		if (jsonObject["run"] is JsonObject jsonObject2 && (S(jsonObject2["status"]) == "prepared" || S(jsonObject2["status"]) == "active") && S(q["localLiveAttempt"]) != S(jsonObject2["id"]))
		{
			jsonObject2["status"] = "abandoned";
			Changed(jsonObject);
		}
		s.Save();
		JsonObject jsonObject3 = Snapshot(s, bag: true);
		jsonObject3["localDailyFour"]["gateError"] = Gate(s) ?? "";
		jsonObject3["localDailyFour"]["power"] = GiftHandlerContract.Power(s) as JsonObject;
		JsonObject jsonObject4 = (JsonObject)s.BuildClientEntryInfoBeforeLocalDailyFour();
		jsonObject3["characters"] = new JsonObject
		{
			["p1"] = jsonObject4["p1"]?.DeepClone(),
			["p2"] = jsonObject4["p2"]?.DeepClone()
		};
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
		string text2 = S(q?["localRequest"]);
		JsonObject jsonObject2 = jsonObject["run"] as JsonObject;
		int num = N(q?["localActor"]);
		int num2 = N(q?["localSeat"]);
		int num3 = N(q?["localStage"]);
		if (q != null && S(q["localOwner"]) == Owner(s) && S(q["localConfig"]) == "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" && Nonce(text2) && jsonObject2 != null && S(jsonObject2["request"]) == text2)
		{
			if (N(jsonObject2["actor"]) != num || N(jsonObject2["seat"]) != num2 || N(jsonObject2["stage"]) != num3 || (S(jsonObject2["status"]) != "prepared" && S(jsonObject2["status"]) != "active"))
			{
				return Error("本次开战凭据已结束，请重新打开十绝阵");
			}
			return Snapshot(s);
		}
		if (S(jsonObject["lastCancelled"]) == text2)
		{
			return Error("本次选位已取消，请重新开始");
		}
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		if (!Nonce(text2) || num2 < 0 || num2 > 2 || num3 != Stage(s))
		{
			return Error("阵位或当日关卡无效，请重新打开十绝阵");
		}
		if (s.activeCopy != null)
		{
			return Error("请先退出当前副本");
		}
		if (Pending(jsonObject2))
		{
			return Error("上一场奖励尚未领取，请先补领奖励");
		}
		if (N(jsonObject["remain"]) <= 0)
		{
			return Error("奖励次数不足");
		}
		text = Actor(s, num, num3);
		if (text != null)
		{
			return Error(text);
		}
		jsonObject["run"] = new JsonObject
		{
			["id"] = Id(),
			["request"] = text2,
			["owner"] = Owner(s),
			["actor"] = num,
			["charId"] = N(s.info["p" + num]["charId"]),
			["seat"] = num2,
			["stage"] = num3,
			["status"] = "prepared",
			["prepared"] = Now(),
			["claimed"] = false
		};
		Changed(jsonObject);
		s.Save();
		return Snapshot(s);
	}

	private static string Session(GameState s, JsonObject q, out JsonObject run)
	{
		run = null;
		if (Owner(s) == "")
		{
			return "请先进入角色存档";
		}
		Rules(s);
		Ensure(s);
		run = State(s)?["run"] as JsonObject;
		return (q == null || run == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" || S(q["localAttempt"]) != S(run["id"]) || S(run["owner"]) != Owner(s) || N(q["localActor"]) != N(run["actor"]) || N(q["localStage"]) != N(run["stage"]) || N(q["localSeat"]) != N(run["seat"]) || N(s.info["p" + N(run["actor"])]?["charId"]) != N(run["charId"])) ? "本场十绝阵凭据已经失效" : null;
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
			return Error("本场挑战已经结束");
		}
		text = Gate(s) ?? Actor(s, N(run["actor"]), N(run["stage"]));
		if (text != null)
		{
			return Error(text);
		}
		if (s.activeCopy != null)
		{
			return Error("请先退出当前副本");
		}
		run["status"] = "active";
		run["begun"] = Now();
		Changed(State(s));
		s.Save();
		return Snapshot(s);
	}

	private static JsonArray Rewards(GameState s, JsonObject run)
	{
		int num = N(run["score"]);
		JsonArray jsonArray = new JsonArray();
		if (num == 0)
		{
			return jsonArray;
		}
		JsonObject jsonObject = Row(s, "HaloDrop", N(run["stage"]));
		string[] array = S(jsonObject["integral"]).Split(';');
		string[] array2 = S(jsonObject["rewardIds"]).Split(';');
		if (array.Length != array2.Length)
		{
			throw new InvalidOperationException("Ten fight reward tiers");
		}
		int id = -1;
		for (int i = 1; i < array.Length; i++)
		{
			int num2 = int.Parse(array[i], CultureInfo.InvariantCulture);
			if (num <= num2)
			{
				id = int.Parse(array2[i], CultureInfo.InvariantCulture);
				break;
			}
		}
		JsonObject jsonObject2 = Row(s, "Reward", id);
		if (jsonObject2 == null)
		{
			throw new InvalidOperationException("Ten fight reward row");
		}
		string[] array3 = S(jsonObject2["type"]).Split(';');
		string[] array4 = S(jsonObject2["subType"]).Split(';');
		string[] array5 = S(jsonObject2["count"]).Split(';');
		if (array3.Length != array4.Length || array3.Length != array5.Length)
		{
			throw new InvalidOperationException("Ten fight reward schema");
		}
		for (int j = 0; j < array3.Length; j++)
		{
			string[] array6 = array4[j].Split(',');
			string[] array7 = array5[j].Split(',');
			if (array6.Length != array7.Length)
			{
				throw new InvalidOperationException("Ten fight reward cardinality");
			}
			for (int k = 0; k < array6.Length; k++)
			{
				int num3 = int.Parse(array7[k], CultureInfo.InvariantCulture);
				if (num3 <= 0 || (array3[j] != "item" && (!(array3[j] == "coin") || !(array6[k] == "haloMoney"))))
				{
					throw new InvalidOperationException("Ten fight unsupported reward type");
				}
				jsonArray.Add(new JsonObject
				{
					["type"] = array3[j],
					["subType"] = array6[k],
					["count"] = num3,
					["index"] = 0
				});
			}
		}
		return jsonArray;
	}

	private static JsonObject Claim(GameState s, JsonObject run)
	{
		if (S(run["status"]) != "finished")
		{
			return Error("本场尚未结束");
		}
		if (B(run["claimed"]) || N(run["score"]) == 0)
		{
			return Result(s, run);
		}
		JsonObject jsonObject = Ensure(s);
		if (N(jsonObject["remain"]) <= 0)
		{
			return Error("奖励次数不足，成绩与待领奖励已保留");
		}
		JsonArray jsonArray = Rewards(s, run);
		Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		long num = 0L;
		foreach (JsonObject item in jsonArray)
		{
			int num2 = N(item["count"]);
			if (S(item["type"]) == "coin")
			{
				num += num2;
				continue;
			}
			int num3 = N(item["subType"]);
			if (Row(s, "Prop", num3) == null)
			{
				throw new InvalidOperationException("Ten fight reward item");
			}
			dictionary2.TryGetValue(num3, out var value);
			if (value < 0 || value + num2 > int.MaxValue)
			{
				return PendingResult(s, run, "道具数量已达上限，奖励待领取");
			}
			dictionary2[num3] = value + num2;
		}
		int num4 = N(Halo(s)["haloMoney"], -1);
		if (num4 < 0 || num4 + num > int.MaxValue)
		{
			return PendingResult(s, run, "光环币已达上限，奖励待领取");
		}
		if (AchievementHandlerContract.Capacity(s.info, Table(s, "Prop"), dictionary, dictionary2) is string text)
		{
			return PendingResult(s, run, text + "；已保留待领奖励");
		}
		foreach (JsonObject item2 in jsonArray)
		{
			if (S(item2["type"]) == "item")
			{
				s.ApplyDropGive((JsonObject)item2.DeepClone());
			}
		}
		Halo(s)["haloMoney"] = checked(num4 + (int)num);
		AchievementHandlerContract.VerifyGrant(s.info, dictionary2);
		jsonObject["remain"] = N(jsonObject["remain"]) - 1;
		Halo(s)["haloRewardCnt"] = N(jsonObject["remain"]);
		run["claimed"] = true;
		run["gifts"] = jsonArray.DeepClone();
		Changed(jsonObject);
		s.Save();
		return Result(s, run);
	}

	private static JsonObject PendingResult(GameState s, JsonObject run, string e)
	{
		s.Save();
		JsonObject jsonObject = Result(s, run);
		jsonObject["pendingError"] = e;
		return jsonObject;
	}

	private static JsonObject Result(GameState s, JsonObject run)
	{
		JsonObject jsonObject = Snapshot(s, bag: true);
		jsonObject["message"] = new JsonObject
		{
			["code"] = 200,
			["battleResult"] = (B(run["win"]) ? 5 : 4),
			["score"] = N(run["score"]),
			["drops"] = run["gifts"]?.DeepClone() ?? Rewards(s, run)
		};
		return jsonObject;
	}

	private static JsonObject Finish(GameState s, JsonObject q)
	{
		string text = Session(s, q, out var run);
		if (text != null)
		{
			return Error(text);
		}
		if (S(run["status"]) == "finished")
		{
			return Result(s, run);
		}
		if (S(run["status"]) != "active")
		{
			return Error("本场未确认开战，未结算");
		}
		bool flag = B(q["localCompleted"]);
		bool flag2 = B(q["win"]);
		double num = D(q["remainTime"]);
		double num2 = D(q["remainHpPercent"]);
		double num3 = D(q["frame"]);
		int num4 = N(run["seat"]);
		int num5 = N(Row(s, "Dungeon", N(run["stage"]))["countdown"]);
		if (!flag || !double.IsFinite(num) || num < 0.0 || num > (double)num5 || !double.IsFinite(num2) || num2 < 0.0 || num2 > 1000.0 || num2 != Math.Floor(num2) || !double.IsFinite(num3) || num3 < 0.0 || num3 != Math.Floor(num3) || (double)Now() < D(run["begun"]))
		{
			return Error("原版阵位结果未完整确认，未结算");
		}
		int num6 = (flag2 ? ((int)Math.Min(1000.0, Math.Floor(num4 switch
		{
			1 => num2 / 1000.0 * 800.0 + 200.0, 
			0 => (0.2 + num / (num + 80.0) * 4.0) * 1000.0, 
			_ => num2 / 1000.0 * 600.0 + 400.0, 
		}))) : 0);
		if (N(q["score"], -1) != num6)
		{
			return Error("原版阵位积分不匹配，未结算");
		}
		run["status"] = "finished";
		run["score"] = num6;
		run["win"] = flag2;
		run["ended"] = Now();
		run["remainTime"] = num;
		run["remainHpPercent"] = num2;
		Changed(State(s));
		s.Save();
		return Result(s, run);
	}

	private static JsonObject Buy(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Ensure(s);
		string text2 = S(q?["localRequest"]);
		if (q != null && S(q["localOwner"]) == Owner(s) && S(q["localConfig"]) == "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" && Nonce(text2) && S(jsonObject["lastBuy"]) == text2)
		{
			return Snapshot(s, bag: true);
		}
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		if (!Nonce(text2))
		{
			return Error("购买凭据无效");
		}
		JsonObject jsonObject2 = Row(s, "HaloHelper", 1);
		if (N(jsonObject["remain"]) >= N(jsonObject2["challengeNumMax"]))
		{
			return Error("奖励次数已达上限");
		}
		int num = N(jsonObject2["challengeTicket"]);
		int num2 = (int)s.GetMoney("ticket");
		if (num <= 0 || num2 < num)
		{
			return Error("点券不足");
		}
		s.SetMoney("ticket", num2 - num);
		jsonObject["remain"] = checked(N(jsonObject["remain"]) + 1);
		jsonObject["lastBuy"] = text2;
		Changed(jsonObject);
		Halo(s)["haloRewardCnt"] = N(jsonObject["remain"]);
		s.Save();
		JsonObject jsonObject3 = Snapshot(s, bag: true);
		jsonObject3["ticket"] = num2 - num;
		return jsonObject3;
	}

	private static JsonObject Abandon(GameState s, JsonObject q)
	{
		string text = Session(s, q, out var run);
		if (text != null)
		{
			return Error(text);
		}
		if (S(run["status"]) == "prepared" || S(run["status"]) == "active")
		{
			run["status"] = "abandoned";
			Changed(State(s));
			s.Save();
		}
		return Snapshot(s, bag: true);
	}

	private static JsonObject Cancel(GameState s, JsonObject q)
	{
		if (Owner(s) == "" || q == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" || !Nonce(S(q["localRequest"])))
		{
			return Error("取消开战的存档或凭据无效");
		}
		Rules(s);
		JsonObject jsonObject = Ensure(s);
		string text = S(q["localRequest"]);
		if (S(jsonObject["lastCancelled"]) == text)
		{
			return Snapshot(s, bag: true);
		}
		if (jsonObject["run"] is JsonObject jsonObject2 && S(jsonObject2["request"]) == text && (S(jsonObject2["status"]) == "prepared" || S(jsonObject2["status"]) == "active"))
		{
			jsonObject2["status"] = "abandoned";
		}
		jsonObject["lastCancelled"] = text;
		Changed(jsonObject);
		s.Save();
		return Snapshot(s, bag: true);
	}

	internal static JsonObject Entry(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.BuildClientEntryInfoBeforeLocalDailyFour();
		if (!ConfigFiles.Exists(System.IO.Path.Combine(s.featureConfigRoot, "LocalDailyFourRules.json")))
			return jsonObject;
		if (Owner(s) != "")
		{
			Rules(s);
			Ensure(s);
			jsonObject["halo"] = Halo(s).DeepClone();
		}
		return jsonObject;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		switch (route)
		{
		case "scene.localDailyFourHandler.info":
			return GetInfo(s, q);
		case "scene.localDailyFourHandler.start":
			return Start(s, q);
		case "scene.localDailyFourHandler.begin":
			return Begin(s, q);
		case "scene.localDailyFourHandler.finish":
			return Finish(s, q);
		case "scene.localDailyFourHandler.buy":
			return Buy(s, q);
		case "scene.localDailyFourHandler.abandon":
			return Abandon(s, q);
		case "scene.localDailyFourHandler.cancel":
			return Cancel(s, q);
		case "scene.localDailyFourHandler.claim":
		{
			string text = Session(s, q, out var run);
			return (text != null) ? Error(text) : Claim(s, run);
		}
		default:
			if (route.StartsWith("scene.localDailyFourHandler.", StringComparison.Ordinal))
			{
				return Error("不支持的十绝阵请求");
			}
			if (route.StartsWith("scene.arenaHandler.", StringComparison.Ordinal))
			{
				return Error("竞技场缺少完整角色对手快照，暂不可用");
			}
			if (route.StartsWith("scene.petArenaHandler.", StringComparison.Ordinal))
			{
				return Error("斗宠大会缺少对手宠物编队与属性，暂不可用");
			}
			if (route.StartsWith("scene.worldBossHandler.", StringComparison.Ordinal))
			{
				return Error("世界BOSS缺少全服房间血量、排行与结算服务，暂不可用");
			}
			switch (route)
			{
			default:
				if (!(route == "scene.copyHandler.getHaloReward"))
				{
					if (route.StartsWith("room.waitingRoomHandler.", StringComparison.Ordinal) && S(q?["type"]) == "halo")
					{
						return Error("十绝阵只开放本地单人阵位，联网房间暂不可用");
					}
					if (route == "scene.copyHandler.createSinglePlayerCopy" || route == "scene.copyHandler.canEnterCopy")
					{
						int num = N(q?["mid"]);
						if ((num >= 1500101 && num <= 1500160) || (num >= 1300101 && num <= 1300115) || num == 50020 || num == 50030)
						{
							return Error("请从对应原版活动入口进入；不可用项目暂不能开战");
						}
						JsonNode jsonNode = State(s)?["run"];
						if (route == "scene.copyHandler.createSinglePlayerCopy" && (S(jsonNode?["status"]) == "prepared" || S(jsonNode?["status"]) == "active"))
						{
							jsonNode["status"] = "abandoned";
							Changed(State(s));
							s.Save();
						}
					}
					return (JsonObject)s.HandleCoreBeforeLocalDailyFour(route, q);
				}
				goto case "scene.haloHandler.getDungeonId";
			case "scene.haloHandler.getDungeonId":
			case "scene.haloHandler.buyHaloRewardCnt":
			case "scene.haloHandler.getHaloDungeonLog":
				return Error("请重新打开本地十绝阵；组队及他人记录暂不可用");
			}
		}
	}
}
