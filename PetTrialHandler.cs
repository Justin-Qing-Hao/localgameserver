using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class PetTrialHandlerContract
{

	private const string Key = "__localPetTrialV1";

	private const string Pin = "99e411c0b6057839323a984a9e213a5443f7324e41890874ed59cd5b8dfec7d3";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static long L(JsonNode n)
	{
		long result;
		return long.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : 0;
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

	private static string Day()
	{
		return DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static string Week()
	{
		DateTime date = DateTime.UtcNow.AddHours(8.0).Date;
		return date.AddDays((0 - (date.DayOfWeek + 6)) % 7).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
	}

	private static JsonArray EmptyTeam()
	{
		return new JsonArray("-1", "-1", "-1");
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localPetTrialV1"] as JsonObject;
		if (s.info["__localPetTrialV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || Owner(s) == "" || S(jsonObject["owner"]) != Owner(s)))
		{
			throw new InvalidOperationException("Pet trial owner/version mismatch");
		}
		return jsonObject;
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalPetTrialRules");
		JsonObject jsonObject2 = Table(s, "PetChallengeLayer");
		JsonObject jsonObject3 = Table(s, "PetChallengDungeon");
		if (N(jsonObject["version"]) != 1 || jsonObject2.Count != 20 || jsonObject3.Count != 120)
		{
			throw new InvalidOperationException("Pet trial original table shape");
		}
		StringBuilder stringBuilder = new StringBuilder();
		string[] array = new string[4] { "PetChallengeLayer", "PetChallengDungeon", "Reward", "Shop" };
		string[] array2 = new string[4] { "id,startId,passId,resetNumber,resetTicket,powerLimit,maxPetLevel,returnCD", "id,layerId,dungeonId,prevId,nextId,dailyCountMax,rewardId,monsterId,elfid", "id,type,subType,count", "id,type,sell_type,sell_subType,sell_count,consume_type,consume_subType,consume_count,showLevel,roleConditions,PetChallengeLayer,visibleAfterDungeonId,purchaseMaxNum,dayPurchaseMaxNum,weekPurchaseMaxNum" };
		for (int i = 0; i < 4; i++)
		{
			int num;
			switch (i)
			{
			default:
				num = 24001;
				break;
			case 2:
				num = 10901;
				break;
			case 0:
			case 1:
				num = 1;
				break;
			}
			int num2 = num;
			int num3 = i switch
			{
				2 => 10921, 
				1 => 120, 
				0 => 20, 
				_ => 24024, 
			};
			JsonObject jsonObject4 = i switch
			{
				1 => jsonObject3, 
				0 => jsonObject2, 
				_ => Table(s, array[i]), 
			};
			for (int j = num2; j <= num3; j++)
			{
				if (!(jsonObject4[j.ToString()] is JsonObject jsonObject5) || N(jsonObject5["id"]) != j)
				{
					throw new InvalidOperationException("Pet trial table ID");
				}
				stringBuilder.Append(array[i]);
				string[] array3 = array2[i].Split(',');
				foreach (string propertyName in array3)
				{
					stringBuilder.Append('|').Append(S(jsonObject5[propertyName]));
				}
				stringBuilder.Append('\n');
			}
		}
		for (int l = 1; l <= 120; l++)
		{
			if (!(jsonObject["safeCandidates"]?[l.ToString()] is JsonArray jsonArray))
			{
				throw new InvalidOperationException("Missing candidate audit");
			}
			stringBuilder.Append(l).Append('|');
			for (int m = 0; m < jsonArray.Count; m++)
			{
				if (m > 0)
				{
					stringBuilder.Append(',');
				}
				stringBuilder.Append(N(jsonArray[m], -1));
			}
			stringBuilder.Append('\n');
		}
		string[] array4 = new string[2] { "gate", "dailyGate" };
		foreach (string text in array4)
		{
			stringBuilder.Append(text);
			string[] array5 = new string[5] { "level", "dungeonId", "taskId", "roleConditions", "hideAfterDungeonId" };
			foreach (string propertyName2 in array5)
			{
				stringBuilder.Append('|').Append(S(jsonObject[text]?[propertyName2]));
			}
			stringBuilder.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "99e411c0b6057839323a984a9e213a5443f7324e41890874ed59cd5b8dfec7d3")
		{
			throw new InvalidOperationException("Pet trial original configuration fingerprint");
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
		string[] array = new string[2] { "dailyGate", "gate" };
		foreach (string propertyName in array)
		{
			if (DailyHandlerContract.OpenGate(s, (JsonObject)jsonObject[propertyName]) is string result)
			{
				return result;
			}
		}
		string text = S(State(s)?["day"]);
		return (text != "" && string.CompareOrdinal(Day(), text) < 0) ? "系统日期早于本档记录，请校准日期" : null;
	}

	private static Dictionary<string, JsonObject> Pets(GameState s)
	{
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>(StringComparer.Ordinal);
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (s.info[propertyName]?["equipments"]?["pet"] is JsonObject jsonObject && S(jsonObject["entityId"]) != "")
			{
				dictionary[S(jsonObject["entityId"])] = jsonObject;
			}
		}
		if (s.info["bag"]?["pet"] is JsonObject jsonObject2)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				if (item.Value is JsonObject jsonObject3)
				{
					string text = S(jsonObject3["entityId"]);
					if (text == "")
					{
						text = item.Key;
					}
					if (!dictionary.ContainsKey(text))
					{
						dictionary[text] = jsonObject3;
					}
				}
			}
		}
		return dictionary;
	}

	private static string TeamCheck(GameState s, JsonArray a, bool requirePet)
	{
		if (a == null || a.Count != 3)
		{
			return "阵容必须保留原来的三个位置";
		}
		Dictionary<string, JsonObject> dictionary = Pets(s);
		HashSet<string> hashSet = new HashSet<string>();
		int num = 0;
		foreach (JsonNode item in a)
		{
			string text = S(item);
			if (!(text == "-1"))
			{
				if (text == "" || !hashSet.Add(text) || !dictionary.TryGetValue(text, out var value) || N(value["id"]) <= 0 || N(value["level"]) < 1)
				{
					return "阵容含重复、已离开或不属于当前存档的灵宠，请重新布阵";
				}
				num++;
			}
		}
		return (requirePet && num == 0) ? "请至少上阵一只灵宠" : null;
	}

	private static JsonObject Writable(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s),
				["token"] = Guid.NewGuid().ToString("N"),
				["layerId"] = 1,
				["history"] = new JsonObject(),
				["team"] = EmptyTeam(),
				["choices"] = new JsonObject(),
				["shopCounts"] = new JsonObject(),
				["resetCnt"] = 0,
				["day"] = Day()
			};
			s.info["__localPetTrialV1"] = jsonObject;
			if (s.info["petDungeonTeam"] is JsonArray jsonArray && TeamCheck(s, jsonArray, requirePet: false) == null)
			{
				jsonObject["team"] = jsonArray.DeepClone();
			}
			if (s.info["petDungeonSetting"] is JsonObject jsonObject2)
			{
				int num = N(jsonObject2["layerId"], 1);
				if (num >= 1 && num <= 20)
				{
					jsonObject["layerId"] = num;
				}
				if (jsonObject2["dungeonHistory"] is JsonObject jsonObject3)
				{
					foreach (KeyValuePair<string, JsonNode> item in jsonObject3)
					{
						if (int.TryParse(item.Key, out var result) && result >= 1 && result <= 120 && N(item.Value?["dailyCnt"]) > 0)
						{
							((JsonObject)jsonObject["history"])[item.Key] = new JsonObject { ["dailyCnt"] = 1 };
						}
					}
				}
			}
		}
		if (S(jsonObject["day"]) != Day())
		{
			if (string.CompareOrdinal(Day(), S(jsonObject["day"])) < 0)
			{
				throw new InvalidOperationException("Pet trial clock rollback");
			}
			jsonObject["day"] = Day();
			jsonObject["resetCnt"] = 0;
			jsonObject["token"] = Guid.NewGuid().ToString("N");
		}
		if (N(jsonObject["layerId"]) < 1 || N(jsonObject["layerId"]) > 20 || !(jsonObject["history"] is JsonObject) || !(jsonObject["choices"] is JsonObject) || !(jsonObject["shopCounts"] is JsonObject))
		{
			throw new InvalidOperationException("Invalid pet trial state");
		}
		if (TeamCheck(s, jsonObject["team"] as JsonArray, requirePet: false) != null)
		{
			jsonObject["team"] = EmptyTeam();
			jsonObject["token"] = Guid.NewGuid().ToString("N");
			jsonObject.Remove("session");
		}
		JsonObject jsonObject4 = Rules(s);
		JsonObject jsonObject5 = Row(s, "PetChallengeLayer", N(jsonObject["layerId"]));
		for (int i = N(jsonObject5["startId"]); i <= N(jsonObject5["passId"]); i++)
		{
			JsonArray jsonArray2 = (JsonArray)jsonObject4["safeCandidates"][i.ToString()];
			JsonObject jsonObject6 = (JsonObject)jsonObject["choices"];
			int num2 = N(jsonObject6[i.ToString()], -2);
			bool flag = false;
			foreach (JsonNode item2 in jsonArray2)
			{
				if (N(item2) == num2)
				{
					flag = true;
				}
			}
			if (!flag)
			{
				jsonObject6[i.ToString()] = ((jsonArray2.Count == 0) ? (-1) : N(jsonArray2[RandomNumberGenerator.GetInt32(jsonArray2.Count)]));
			}
		}
		Sync(s);
		return jsonObject;
	}

	private static JsonObject Setting(GameState s)
	{
		JsonObject jsonObject = State(s);
		return new JsonObject
		{
			["layerId"] = N(jsonObject["layerId"]),
			["dungeonHistory"] = jsonObject["history"].DeepClone(),
			["trialStone"] = Money(s, "trialStone"),
			["lingyu"] = Money(s, "lingyu"),
			["returnTime"] = L(jsonObject["retreatUntil"])
		};
	}

	private static void Sync(GameState s)
	{
		JsonObject jsonObject = State(s);
		s.info["petDungeonTeam"] = jsonObject["team"].DeepClone();
		s.info["petDungeonSetting"] = Setting(s);
		if (!(s.info["everyDaySetting"] is JsonObject))
		{
			s.info["everyDaySetting"] = new JsonObject();
		}
		s.info["everyDaySetting"]["petDungeonResetCnt"] = N(jsonObject["resetCnt"]);
	}

	internal static int Money(GameState s, string kind)
	{
		if (kind != "trialStone" && kind != "lingyu")
		{
			return (int)s.GetMoneyBeforeLocalPetTrial(kind);
		}
		JsonNode jsonNode = s.info[kind] ?? s.info["petDungeonSetting"]?[kind] ?? s.info["p1"]?[kind];
		int num = N(jsonNode, -1);
		if (jsonNode == null)
		{
			return 0;
		}
		if (num < 0)
		{
			throw new InvalidOperationException("Pet trial currency invalid");
		}
		return num;
	}

	internal static void SetMoney(GameState s, string kind, int n)
	{
		if (kind != "trialStone" && kind != "lingyu")
		{
			s.SetMoneyBeforeLocalPetTrial(kind, n);
			return;
		}
		if (n < 0)
		{
			throw new InvalidOperationException("Negative pet trial currency");
		}
		s.info[kind] = n;
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (s.info[propertyName] is JsonObject jsonObject)
			{
				jsonObject[kind] = n;
			}
		}
		if (s.info["petDungeonSetting"] is JsonObject jsonObject2)
		{
			jsonObject2[kind] = n;
		}
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = Rules(s);
		JsonObject jsonObject3 = new JsonObject();
		JsonObject jsonObject4 = new JsonObject();
		for (int i = 1; i <= 120; i++)
		{
			JsonArray jsonArray = (JsonArray)jsonObject2["safeCandidates"][i.ToString()];
			if (jsonArray.Count == 0)
			{
				jsonObject4[i.ToString()] = "缺少原版技能4108321，本关暂不可用";
			}
			if (jsonObject["choices"]?[i.ToString()] != null)
			{
				jsonObject3[i.ToString()] = jsonObject["choices"][i.ToString()].DeepClone();
			}
		}
		return new JsonObject
		{
			["code"] = 200,
			["petDungeonTeam"] = jsonObject["team"].DeepClone(),
			["petDungeonSetting"] = Setting(s),
			["everyDaySetting"] = s.info["everyDaySetting"].DeepClone(),
			["localPetTrial"] = new JsonObject
			{
				["owner"] = Owner(s),
				["record"] = S(Record(s)["_id"]),
				["token"] = S(jsonObject["token"]),
				["day"] = Day(),
				["config"] = "99e411c0b6057839323a984a9e213a5443f7324e41890874ed59cd5b8dfec7d3",
				["layerMax"] = 20,
				["choices"] = jsonObject3,
				["locked"] = jsonObject4,
				["retreatUntil"] = L(jsonObject["retreatUntil"]),
				["now"] = Now(),
				["visualNotice"] = "部分Buff原版特效文件缺失，效果逻辑保留"
			}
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
		return (jsonObject == null || q == null || S(q["localOwner"]) != Owner(s) || S(q["localToken"]).Length != 32 || S(q["localToken"]) != S(jsonObject["token"]) || S(q["localConfig"]) != "99e411c0b6057839323a984a9e213a5443f7324e41890874ed59cd5b8dfec7d3" || S(q["localDay"]) != Day() || S(jsonObject["day"]) != Day()) ? "存档或挑战记录已变化，请重新打开宠物试练" : null;
	}

	private static bool Passed(JsonObject st, int id)
	{
		return N(st["history"]?[id.ToString()]?["dailyCnt"]) > 0;
	}

	private static int Current(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = Row(s, "PetChallengeLayer", N(jsonObject["layerId"]));
		for (int i = N(jsonObject2["startId"]); i <= N(jsonObject2["passId"]); i++)
		{
			if (!Passed(jsonObject, i))
			{
				return i;
			}
		}
		return 0;
	}

	private static JsonObject SaveResult(GameState s)
	{
		Sync(s);
		s.Save();
		return Snapshot(s);
	}

	private static void Rotate(JsonObject st)
	{
		st["token"] = Guid.NewGuid().ToString("N");
	}

	private static JsonObject Team(GameState s, JsonObject q)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonArray jsonArray = q["pets"] as JsonArray;
		text = TeamCheck(s, jsonArray, requirePet: false);
		if (text != null)
		{
			return Error(text);
		}
		if (State(s)["session"]?["status"]?.ToString() == "active")
		{
			return Error("请先退出正在进行的宠物试练");
		}
		State(s)["team"] = jsonArray.DeepClone();
		Rotate(State(s));
		JsonObject jsonObject = SaveResult(s);
		jsonObject["pets"] = jsonArray.DeepClone();
		return jsonObject;
	}

	private static JsonObject Begin(GameState s, JsonObject q)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		text = TeamCheck(s, jsonObject["team"] as JsonArray, requirePet: true);
		if (text != null)
		{
			return Error(text);
		}
		if (s.activeCopy != null)
		{
			return Error("请先退出当前副本");
		}
		int num = N(q["petDungeonId"]);
		if (num <= 0 || num != Current(s))
		{
			return Error("请按原版顺序挑战当前关卡");
		}
		int num2 = N(jsonObject["choices"]?[num.ToString()], -1);
		if (num2 < 0)
		{
			return Error("缺少原版技能4108321，本关暂不可用，未扣除次数");
		}
		JsonObject jsonObject2 = Row(s, "PetChallengDungeon", num);
		string[] array = S(jsonObject2["monsterId"]).Split(';');
		if (num2 >= array.Length)
		{
			throw new InvalidOperationException("Enemy candidate mismatch");
		}
		jsonObject["session"] = new JsonObject
		{
			["token"] = Guid.NewGuid().ToString("N"),
			["owner"] = Owner(s),
			["status"] = "active",
			["petDungeonId"] = num,
			["mid"] = N(jsonObject2["dungeonId"]),
			["candidate"] = num2,
			["team"] = jsonObject["team"].DeepClone(),
			["started"] = Now()
		};
		Rotate(jsonObject);
		JsonObject jsonObject3 = SaveResult(s);
		jsonObject3["localPetTrialSession"] = jsonObject["session"].DeepClone();
		return jsonObject3;
	}

	private static JsonArray Reward(GameState s, int id)
	{
		JsonObject jsonObject = Row(s, "PetChallengDungeon", id);
		JsonObject jsonObject2 = Row(s, "Reward", N(jsonObject["rewardId"]));
		string[] array = S(jsonObject2["subType"]).Split(',');
		string[] array2 = S(jsonObject2["count"]).Split(',');
		if (S(jsonObject2["type"]) != "coin" || array.Length != array2.Length)
		{
			throw new InvalidOperationException("Pet trial original reward shape");
		}
		JsonArray jsonArray = new JsonArray();
		for (int i = 0; i < array.Length; i++)
		{
			int num = int.Parse(array2[i], CultureInfo.InvariantCulture);
			if ((array[i] != "trialStone" && array[i] != "lingyu") || num < 1)
			{
				throw new InvalidOperationException("Pet trial reward currency");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = array[i],
				["count"] = num
			});
		}
		return jsonArray;
	}

	private static JsonObject Finish(GameState s, JsonObject q, bool abandon)
	{
		if (Owner(s) == "")
		{
			return Error("请先进入角色存档");
		}
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = jsonObject?["session"] as JsonObject;
		if (q == null || jsonObject2 == null || S(q["localOwner"]) != Owner(s) || S(jsonObject2["owner"]) != Owner(s) || S(q["localSession"]).Length != 32 || S(q["localSession"]) != S(jsonObject2["token"]) || N(q["petDungeonId"]) != N(jsonObject2["petDungeonId"]) || N(q["mid"]) != N(jsonObject2["mid"]))
		{
			return Error("宠物试练战斗记录不匹配，未结算奖励");
		}
		if (string.CompareOrdinal(Day(), S(jsonObject["day"])) < 0)
		{
			return Error("系统日期早于本档记录，请校准日期");
		}
		if (S(jsonObject["day"]) != Day())
		{
			jsonObject["day"] = Day();
			jsonObject["resetCnt"] = 0;
			Rotate(jsonObject);
		}
		if (S(jsonObject2["status"]) != "active")
		{
			if (!(jsonObject["receipt"] is JsonObject jsonObject3) || S(jsonObject3["session"]) != S(jsonObject2["token"]))
			{
				return Error("本场挑战已经结束");
			}
			JsonObject jsonObject4 = SaveResult(s);
			jsonObject4["give"] = jsonObject3["give"].DeepClone();
			jsonObject4["win"] = S(jsonObject3["win"]) == "true";
			jsonObject4["replayed"] = true;
			return jsonObject4;
		}
		int num = N(jsonObject2["petDungeonId"]);
		if (num != Current(s) || !JsonNode.DeepEquals(jsonObject2["team"], jsonObject["team"]) || N(jsonObject2["candidate"]) != N(jsonObject["choices"]?[num.ToString()], -1))
		{
			return Error("本场挑战数据已变化，请重新挑战");
		}
		bool flag = !abandon && (S(q["win"]) == "true" || N(q["win"]) == 1);
		JsonArray jsonArray = (flag ? Reward(s, num) : new JsonArray());
		foreach (JsonNode item in jsonArray)
		{
			if ((long)Money(s, S(item["subType"])) + (long)N(item["count"]) > int.MaxValue)
			{
				return Error("试炼货币已达上限，请先消耗后重新结算");
			}
		}
		foreach (JsonNode item2 in jsonArray)
		{
			SetMoney(s, S(item2["subType"]), checked(Money(s, S(item2["subType"])) + N(item2["count"])));
		}
		if (flag)
		{
			((JsonObject)jsonObject["history"])[num.ToString()] = new JsonObject { ["dailyCnt"] = 1 };
		}
		JsonObject jsonObject5 = jsonObject2;
		string text;
		if (abandon)
		{
			text = "abandoned";
		}
		else
		{
			text = (flag ? "won" : "lost");
		}
		jsonObject5["status"] = text;
		jsonObject["receipt"] = new JsonObject
		{
			["session"] = S(jsonObject2["token"]),
			["win"] = flag,
			["give"] = jsonArray.DeepClone()
		};
		Rotate(jsonObject);
		JsonObject jsonObject6 = SaveResult(s);
		jsonObject6["give"] = jsonArray;
		jsonObject6["win"] = flag;
		return jsonObject6;
	}

	private static long Power(JsonObject pet)
	{
		checked
		{
			long num = N(pet["hpMax"]) + 20L * unchecked((long)N(pet["atk"])) + 10L * unchecked((long)N(pet["phyDef"]));
			if (pet["equipments"] is JsonObject jsonObject)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject)
				{
					if (item.Value is JsonObject jsonObject2)
					{
						num = num + N(jsonObject2["hpMax"]) + 20L * unchecked((long)N(jsonObject2["atk"])) + 10L * unchecked((long)N(jsonObject2["phyDef"]));
					}
				}
			}
			if (num < 0)
			{
				throw new InvalidOperationException("Negative pet power");
			}
			return num;
		}
	}

	private static JsonObject Move(GameState s, JsonObject q, bool previous)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		if (S(jsonObject["session"]?["status"]) == "active")
		{
			return Error("请先退出正在进行的宠物试练");
		}
		if (Now() < L(jsonObject["retreatUntil"]))
		{
			return Error("返回上一周天后24小时内不能再次进退周天");
		}
		int num = N(jsonObject["layerId"]);
		JsonObject jsonObject2 = Row(s, "PetChallengeLayer", num);
		if (previous)
		{
			if (num <= 1)
			{
				return Error("已经是第一周天");
			}
			jsonObject["layerId"] = num - 1;
			checked
			{
				jsonObject["retreatUntil"] = Now() + unchecked((long)N(jsonObject2["returnCD"])) * 86400L;
			}
		}
		else
		{
			if (num >= 20)
			{
				return Error("已经是原版最后一周天");
			}
			if (Current(s) != 0)
			{
				return Error("请先通过当前周天全部六关");
			}
			text = TeamCheck(s, jsonObject["team"] as JsonArray, requirePet: true);
			if (text != null)
			{
				return Error(text);
			}
			long num2 = 0L;
			int num3 = 0;
			Dictionary<string, JsonObject> dictionary = Pets(s);
			foreach (JsonNode item in (JsonArray)jsonObject["team"])
			{
				string text2 = S(item);
				if (!(text2 == "-1"))
				{
					JsonObject jsonObject3 = dictionary[text2];
					num2 = checked(num2 + Power(jsonObject3));
					num3 = Math.Max(num3, N(jsonObject3["level"]));
				}
			}
			if (num2 < N(jsonObject2["powerLimit"]) || num3 < N(jsonObject2["maxPetLevel"]))
			{
				return Error("上阵灵宠的总战力或最高等级未达到原版要求");
			}
			jsonObject["layerId"] = num + 1;
		}
		jsonObject.Remove("session");
		jsonObject.Remove("receipt");
		Rotate(jsonObject);
		Writable(s);
		return SaveResult(s);
	}

	private static JsonObject Reset(GameState s, JsonObject q)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		if (S(jsonObject["session"]?["status"]) == "active")
		{
			return Error("请先退出正在进行的宠物试练");
		}
		JsonObject jsonObject2 = Row(s, "PetChallengeLayer", N(jsonObject["layerId"]));
		int num = N(jsonObject["resetCnt"]);
		int num2 = ((num >= N(jsonObject2["resetNumber"])) ? N(jsonObject2["resetTicket"]) : 0);
		if (num2 > 0 && N(q["localResetCost"], -1) != num2)
		{
			return Error("免费重置已用完，请重新确认点券重置");
		}
		if (Money(s, "ticket") < num2)
		{
			return Error("点券不足，未重置");
		}
		if (num2 > 0)
		{
			SetMoney(s, "ticket", Money(s, "ticket") - num2);
		}
		for (int i = N(jsonObject2["startId"]); i <= N(jsonObject2["passId"]); i++)
		{
			((JsonObject)jsonObject["history"]).Remove(i.ToString());
			((JsonObject)jsonObject["choices"]).Remove(i.ToString());
		}
		jsonObject["resetCnt"] = checked(num + 1);
		jsonObject.Remove("session");
		jsonObject.Remove("receipt");
		Rotate(jsonObject);
		Writable(s);
		JsonObject jsonObject3 = SaveResult(s);
		jsonObject3["consume"] = ((num2 > 0) ? new JsonArray(new JsonObject
		{
			["type"] = "coin",
			["subType"] = "ticket",
			["count"] = num2
		}) : new JsonArray());
		return jsonObject3;
	}

	private static JsonObject Buy(GameState s, JsonObject q)
	{
		string text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		int id = N(q["shopId"]);
		int num = N(q["count"], -1);
		JsonObject jsonObject = Row(s, "Shop", id);
		if (jsonObject == null || N(jsonObject["type"]) != 24 || num < 1 || num > 999)
		{
			return Error("试炼商品或数量无效");
		}
		JsonObject jsonObject2 = State(s);
		if (N(jsonObject2["layerId"]) < N(jsonObject["PetChallengeLayer"]))
		{
			return Error("尚未达到该试炼商品要求的周天");
		}
		if (S(jsonObject["sell_type"]) != "item" || S(jsonObject["consume_type"]) != "coin" || N(jsonObject["roleConditions"]) != 0 || N(s.info["p1"]?["level"]) < N(jsonObject["showLevel"]))
		{
			return Error("不满足该商品的原版购买条件");
		}
		int num2 = N(jsonObject["visibleAfterDungeonId"]);
		if (num2 > 0 && !(bool)FullMallContract.Passed(s, num2))
		{
			return Error("尚未通过该商品要求的关卡");
		}
		int num3 = N(jsonObject["consume_count"], -1);
		int num4 = N(jsonObject["sell_count"], -1);
		int num5 = N(jsonObject["sell_subType"]);
		string text2 = S(jsonObject["consume_subType"]);
		if (num3 <= 0 || num4 <= 0 || num5 <= 0 || (text2 != "trialStone" && text2 != "lingyu"))
		{
			throw new InvalidOperationException("Original shop24 shape");
		}
		checked
		{
			int num6 = num3 * num;
			int num7 = num4 * num;
			if (q["money"] != null && N(q["money"], -1) != num3)
			{
				return Error("商品价格已变化，请重开商店");
			}
			if (Money(s, text2) < num6)
			{
				return Error("试炼货币不足，未购买");
			}
			JsonObject jsonObject3 = (JsonObject)jsonObject2["shopCounts"];
			JsonObject jsonObject4 = jsonObject3[id.ToString()] as JsonObject;
			int num8 = N(jsonObject4?["all"]);
			int num9 = ((S(jsonObject4?["day"]) == Day()) ? N(jsonObject4?["daily"]) : 0);
			int num10 = ((S(jsonObject4?["week"]) == Week()) ? N(jsonObject4?["weekly"]) : 0);
			if (unchecked((N(jsonObject["purchaseMaxNum"], -1) >= 0 && (long)num8 + (long)num > N(jsonObject["purchaseMaxNum"])) || (N(jsonObject["dayPurchaseMaxNum"], -1) >= 0 && (long)num9 + (long)num > N(jsonObject["dayPurchaseMaxNum"])) || (N(jsonObject["weekPurchaseMaxNum"], -1) >= 0 && (long)num10 + (long)num > N(jsonObject["weekPurchaseMaxNum"]))))
			{
				return Error("该商品已达到原版限购次数");
			}
			Dictionary<int, long> dictionary = AchievementHandlerContract.Quantities(s.info) as Dictionary<int, long>;
			dictionary.TryGetValue(num5, out var value);
			Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
			dictionary2[num5] = value + num7;
			if (dictionary2[num5] > int.MaxValue)
			{
				return Error("道具数量已达上限");
			}
			if (AchievementHandlerContract.Capacity(s.info, Table(s, "Prop"), dictionary, dictionary2) is string t)
			{
				return Error(t);
			}
			JsonObject jsonObject5 = new JsonObject
			{
				["type"] = "item",
				["subType"] = num5,
				["count"] = num7
			};
			SetMoney(s, text2, unchecked(Money(s, text2) - num6));
			s.AddGiveToBag(jsonObject5);
			AchievementHandlerContract.VerifyGrant(s.info, dictionary2);
			jsonObject3[id.ToString()] = new JsonObject
			{
				["all"] = num8 + num,
				["day"] = Day(),
				["daily"] = num9 + num,
				["week"] = Week(),
				["weekly"] = num10 + num
			};
			Rotate(jsonObject2);
			JsonObject jsonObject6 = SaveResult(s);
			jsonObject6["give"] = new JsonArray(jsonObject5);
			jsonObject6["consume"] = new JsonArray(new JsonObject
			{
				["type"] = "coin",
				["subType"] = text2,
				["count"] = num6
			});
			return jsonObject6;
		}
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		switch (route)
		{
		case "scene.petHandler.getLocalPetTrial":
		{
			string text = Gate(s);
			if (text != null)
			{
				return Error(text);
			}
			Writable(s);
			return SaveResult(s);
		}
		case "scene.petHandler.savePetDungeonTeam":
			return Team(s, q);
		case "scene.petHandler.beginChallengeDungeon":
			return Begin(s, q);
		default:
			if (!(route == "scene.petHandler.finishLocalPetTrial"))
			{
				switch (route)
				{
				case "scene.petHandler.abandonLocalPetTrial":
					return Finish(s, q, abandon: true);
				case "scene.petHandler.resetPetChallengeDungeon":
					return Reset(s, q);
				case "scene.petHandler.toNextLayer":
					return Move(s, q, previous: false);
				case "scene.petHandler.resetPreLayer":
					return Move(s, q, previous: true);
				case "scene.shopHandler.buy":
				case "scene.shopHandler.buyMall":
					if (N(q?["shopId"]) >= 24001 && N(q?["shopId"]) <= 24024)
					{
						return Buy(s, q);
					}
					break;
				}
				if (route == "scene.copyHandler.createSinglePlayerCopy" || route == "scene.copyHandler.canEnterCopy")
				{
					int num = N(q?["mid"]);
					if (num >= 900101 && num <= 900112)
					{
						return Error("请从宠物试练原版入口开始挑战");
					}
					if (S(State(s)?["session"]?["status"]) == "active")
					{
						return Error("请先退出正在进行的宠物试练");
					}
				}
				JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalPetTrial(route, q);
				if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && Owner(s) != ""
					&& ConfigFiles.Exists(System.IO.Path.Combine(s.featureConfigRoot, "LocalPetTrialRules.json")))
				{
					Rules(s);
					JsonObject jsonObject2 = Writable(s);
					jsonObject2.Remove("session");
					jsonObject2.Remove("receipt");
					Rotate(jsonObject2);
					Sync(s);
					s.Save();
					if (jsonObject["info"] is JsonObject jsonObject3)
					{
						jsonObject3["petDungeonTeam"] = jsonObject2["team"].DeepClone();
						jsonObject3["petDungeonSetting"] = Setting(s);
						if (!(jsonObject3["everyDaySetting"] is JsonObject))
						{
							jsonObject3["everyDaySetting"] = new JsonObject();
						}
						jsonObject3["everyDaySetting"]["petDungeonResetCnt"] = N(jsonObject2["resetCnt"]);
					}
				}
				return jsonObject;
			}
			goto case "scene.petHandler.endChallengeDugeon";
		case "scene.petHandler.endChallengeDugeon":
			return Finish(s, q, abandon: false);
		}
	}
}
