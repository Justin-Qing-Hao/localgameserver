using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class HolidayHandlerContract
{

	private const string Key = "__localHolidayV1";

	private const string Root = "scene.localHolidayHandler.";

	private const string Pin = "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10";

	private static readonly string Process = Guid.NewGuid().ToString("N");

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : d;
	}

	private static long L(JsonNode n)
	{
		long result;
		return long.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : 0;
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

	private static string Day()
	{
		return DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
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
		JsonObject jsonObject = Table(s, "LocalHolidayRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["pin"]) != "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10" || S(jsonObject["calendar"]) != "permanent-single-season-beijing-daily" || !(jsonObject["manifest"] is JsonArray jsonArray))
		{
			throw new InvalidOperationException("Holiday rules schema mismatch");
		}
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>(StringComparer.Ordinal);
		StringBuilder stringBuilder = new StringBuilder();
		foreach (JsonNode item in jsonArray)
		{
			JsonArray jsonArray2 = (JsonArray)item;
			string text = S(jsonArray2[0]);
			string text2 = S(jsonArray2[1]);
			string text3 = S(jsonArray2[2]);
			JsonObject jsonObject3;
			switch (text)
			{
			case "$gate":
				jsonObject3 = jsonObject["gate"] as JsonObject;
				break;
			case "$task":
				jsonObject3 = jsonObject["tasks"]?[text2] as JsonObject;
				break;
			case "$difficulty":
				jsonObject3 = jsonObject["difficultyStages"]?[text2] as JsonObject;
				break;
			default:
			{
				if (!dictionary.TryGetValue(text, out var value))
				{
					value = (dictionary[text] = Table(s, text));
				}
				jsonObject3 = value[text2] as JsonObject;
				break;
			}
			}
			if (jsonObject3 == null || V(jsonObject3[text3]) != S(jsonArray2[3]))
			{
				throw new InvalidOperationException("Holiday source mismatch: " + text + "/" + text2 + "/" + text3);
			}
			stringBuilder.Append(text).Append('|').Append(text2)
				.Append('|')
				.Append(text3)
				.Append('|')
				.Append(V(jsonObject3[text3]))
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10")
		{
			throw new InvalidOperationException("Holiday configuration fingerprint mismatch");
		}
		return jsonObject;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localHolidayV1"] as JsonObject;
		if (s.info["__localHolidayV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s) || S(jsonObject["config"]) != "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10" || !Nonce(S(jsonObject["token"])) || N(jsonObject["points"], -1) < 0 || !(jsonObject["progress"] is JsonObject) || !(jsonObject["claims"] is JsonObject) || !(jsonObject["rewards"] is JsonObject) || N(jsonObject["revision"], -1) < 0))
		{
			throw new InvalidOperationException("Holiday saved identity/bounds mismatch");
		}
		return jsonObject;
	}

	private static string Gate(GameState s)
	{
		if (Owner(s) == "")
		{
			return "请先进入有效角色存档";
		}
		string text = S(State(s)?["day"]);
		if (text != "" && string.CompareOrdinal(Day(), text) < 0)
		{
			return "系统日期早于清禾记录，请校准日期";
		}
		return DailyHandlerContract.OpenGate(s, (JsonObject)Rules(s)["gate"]) as string;
	}

	private static void Rotate(JsonObject st)
	{
		st["token"] = Id();
		st["revision"] = checked(N(st["revision"]) + 1);
	}

	private static JsonObject Ensure(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			JsonObject jsonObject2 = s.info["holidayWelfare"] as JsonObject;
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = Owner(s),
				["config"] = "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10",
				["token"] = Id(),
				["revision"] = 0,
				["day"] = Day(),
				["points"] = Math.Max(0, N(jsonObject2?["holidayMoney"])),
				["progress"] = new JsonObject(),
				["claims"] = new JsonObject(),
				["rewards"] = new JsonObject(),
				["premium"] = false
			};
			if (jsonObject2?["rewardHistory"] is JsonObject jsonObject3)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject3)
				{
					if (Table(s, "HolidayWelfare")[item.Key] != null)
					{
						jsonObject["rewards"][item.Key] = true;
					}
				}
			}
			if (jsonObject2?["open"] is JsonObject jsonObject4 && jsonObject4.ContainsKey("2"))
			{
				jsonObject["premium"] = true;
			}
			s.info["__localHolidayV1"] = jsonObject;
		}
		if (S(jsonObject["day"]) != Day())
		{
			if (string.CompareOrdinal(Day(), S(jsonObject["day"])) < 0)
			{
				throw new InvalidOperationException("Holiday clock rollback");
			}
			foreach (KeyValuePair<string, JsonNode> item2 in (JsonObject)Rules(s)["tasks"])
			{
				if (B(item2.Value["daily"]))
				{
					jsonObject["progress"].AsObject().Remove(item2.Key);
					jsonObject["claims"].AsObject().Remove(item2.Key);
				}
			}
			jsonObject["day"] = Day();
			jsonObject.Remove("process");
			jsonObject.Remove("seenAt");
			Rotate(jsonObject);
		}
		JsonNode jsonNode = Rules(s)["tasks"];
		foreach (KeyValuePair<string, JsonNode> item3 in jsonObject["progress"].AsObject())
		{
			JsonNode jsonNode2 = jsonNode?[item3.Key];
			if (jsonNode2 == null || N(item3.Value, -1) < 0 || N(item3.Value) > N(jsonNode2["target"]))
			{
				throw new InvalidOperationException("Holiday progress bounds");
			}
		}
		return jsonObject;
	}

	private static JsonObject Native(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = new JsonObject { ["1"] = 1 };
		if (B(jsonObject?["premium"]))
		{
			jsonObject2["2"] = 1;
		}
		return new JsonObject
		{
			["holidayMoney"] = N(jsonObject?["points"]),
			["rewardHistory"] = jsonObject?["rewards"]?.DeepClone() ?? new JsonObject(),
			["open"] = jsonObject2
		};
	}

	private static bool Claimed(JsonObject st, string id)
	{
		return B(st["claims"]?[id]);
	}

	private static bool Eligible(GameState s, JsonObject row)
	{
		if (N(s.info["p1"]?["level"]) < N(row["level"]))
		{
			return false;
		}
		int num = N(row["dungeonId"]);
		if (num <= 0)
		{
			return true;
		}
		if (s.info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == num && N(item?["passNum"]) > 0)
				{
					return true;
				}
			}
		}
		return false;
	}

	private static bool Ready(GameState s, string id, JsonObject meta)
	{
		JsonObject jsonObject = State(s);
		int num = N(meta["previous"]);
		return B(meta["enabled"]) && !Claimed(jsonObject, id) && (num == 0 || Claimed(jsonObject, num.ToString(CultureInfo.InvariantCulture))) && Eligible(s, Row(s, "HolidayWelfareTask", N(meta["id"]))) && N(jsonObject["progress"]?[id]) >= N(meta["target"]);
	}

	private static JsonArray Tasks(GameState s)
	{
		JsonArray jsonArray = new JsonArray();
		JsonObject jsonObject = State(s);
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["tasks"])
		{
			JsonObject jsonObject2 = (JsonObject)item.Value;
			JsonObject jsonObject3 = new JsonObject();
			string[] array = S(jsonObject2["targets"]).Split(';');
			foreach (string propertyName in array)
			{
				jsonObject3[propertyName] = Math.Min(N(jsonObject2["target"]), N(jsonObject["progress"]?[item.Key]));
			}
			jsonArray.Add(new JsonObject
			{
				["id"] = N(jsonObject2["id"]),
				["taskClass"] = 95,
				["status"] = (Claimed(jsonObject, item.Key) ? 3 : ((!Ready(s, item.Key, jsonObject2)) ? 1 : 2)),
				["progress"] = jsonObject3,
				["enabled"] = B(jsonObject2["enabled"]),
				["reason"] = S(jsonObject2["reason"])
			});
		}
		return jsonArray;
	}

	private static JsonObject Snapshot(GameState s, bool bag = false)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = new JsonObject();
		jsonObject2["code"] = 200;
		jsonObject2["holidayWelfare"] = Native(s);
		jsonObject2["ticket"] = (int)s.GetMoney("ticket");
		jsonObject2["localHoliday"] = new JsonObject
		{
			["owner"] = Owner(s),
			["record"] = S(Record(s)["_id"]),
			["config"] = "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10",
			["token"] = S(jsonObject["token"]),
			["day"] = S(jsonObject["day"]),
			["revision"] = N(jsonObject["revision"]),
			["policy"] = S(Rules(s)["policy"]),
			["tasks"] = Tasks(s),
			["claimed"] = jsonObject["claims"].DeepClone()
		};
		JsonObject jsonObject3 = jsonObject2;
		if (bag)
		{
			JsonObject jsonObject4 = (JsonObject)RecordHandlerContract.Snapshot(s);
			jsonObject3["bag"] = jsonObject4["bag"].DeepClone();
			jsonObject3["localBagCapacity"] = jsonObject4["localBagCapacity"].DeepClone();
		}
		return jsonObject3;
	}

	private static bool AddEvent(GameState s, string kind, int target, int count)
	{
		bool flag = false;
		if (count <= 0)
		{
			return false;
		}
		JsonObject jsonObject = State(s);
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["tasks"])
		{
			JsonObject jsonObject2 = (JsonObject)item.Value;
			if (!B(jsonObject2["enabled"]) || S(jsonObject2["event"]) != kind || Claimed(jsonObject, item.Key) || !Eligible(s, Row(s, "HolidayWelfareTask", N(jsonObject2["id"]))))
			{
				continue;
			}
			bool flag2 = kind != "copy" && kind != "copyDifficulty" && kind != "consumeBattleItem";
			if (!flag2)
			{
				string[] array = S(jsonObject2["targets"]).Split(';');
				foreach (string s2 in array)
				{
					if (int.Parse(s2, CultureInfo.InvariantCulture) == target)
					{
						flag2 = true;
						break;
					}
				}
			}
			if (flag2)
			{
				int num = N(jsonObject["progress"]?[item.Key]);
				int num2 = (int)Math.Min(N(jsonObject2["target"]), (long)num + (long)count);
				if (num2 != num)
				{
					jsonObject["progress"][item.Key] = num2;
					flag = true;
				}
			}
		}
		if (flag)
		{
			jsonObject["revision"] = checked(N(jsonObject["revision"]) + 1);
		}
		return flag;
	}

	private static bool Tick(GameState s, bool reconnect)
	{
		JsonObject jsonObject = State(s);
		long num = Now();
		long num2 = L(jsonObject["seenAt"]);
		if (!reconnect && S(jsonObject["process"]) == Process && num >= num2 && num - num2 <= N(Rules(s)["onlineMaxGapSeconds"]) && num > num2)
		{
			AddEvent(s, "online", 0, (int)(num - num2));
		}
		jsonObject["process"] = Process;
		jsonObject["seenAt"] = num;
		return true;
	}

	private static bool Identity(GameState s, JsonObject q)
	{
		return q != null && S(q["localRecord"]) == S(Record(s)?["_id"]);
	}

	private static JsonObject Query(GameState s, JsonObject q, bool pulse)
	{
		if (!Identity(s, q))
		{
			return pulse ? new JsonObject { ["code"] = 200 } : Error("当前存档已变化，请重开清禾盛典");
		}
		string text = Gate(s);
		if (text != null)
		{
			return pulse ? new JsonObject { ["code"] = 200 } : Error(text);
		}
		Ensure(s);
		Tick(s, reconnect: false);
		s.info["holidayWelfare"] = Native(s);
		s.Save();
		return Snapshot(s, !pulse);
	}

	private static string Stamp(GameState s, JsonObject q)
	{
		JsonObject jsonObject = State(s);
		return (!Identity(s, q) || q == null || jsonObject == null || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10" || S(q["localToken"]) != S(jsonObject["token"]) || S(q["localDay"]) != Day() || !Nonce(S(q["localRequest"]))) ? "清禾记录已变化、跨日或请求已处理，请刷新后再操作" : null;
	}

	private static JsonObject Replay(GameState s, JsonObject q, string op, string parameter)
	{
		if (!Identity(s, q) || S(q?["localOwner"]) != Owner(s) || S(q?["localConfig"]) != "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10" || !Nonce(S(q?["localRequest"])))
		{
			return null;
		}
		if (!(State(s)?["receipt"] is JsonObject jsonObject) || S(jsonObject["nonce"]) != S(q["localRequest"]))
		{
			return null;
		}
		if (S(jsonObject["op"]) != op || S(jsonObject["parameter"]) != parameter)
		{
			return Error("同一请求凭据不能用于不同清禾操作");
		}
		JsonObject jsonObject2 = Snapshot(s, bag: true);
		jsonObject2["replayed"] = true;
		jsonObject2["localMessage"] = S(jsonObject["message"]);
		return jsonObject2;
	}

	private static JsonObject Seal(GameState s, JsonObject q, string op, string parameter, string message, JsonArray gifts)
	{
		JsonObject jsonObject = State(s);
		Rotate(jsonObject);
		jsonObject["receipt"] = new JsonObject
		{
			["nonce"] = S(q["localRequest"]),
			["op"] = op,
			["parameter"] = parameter,
			["message"] = message
		};
		s.info["holidayWelfare"] = Native(s);
		s.Save();
		JsonObject jsonObject2 = Snapshot(s, bag: true);
		jsonObject2["localGifts"] = gifts.DeepClone();
		jsonObject2["localMessage"] = message;
		return jsonObject2;
	}

	private static JsonObject Gift(GameState s, int id, int count)
	{
		JsonObject jsonObject = Row(s, "Prop", id);
		if (jsonObject == null || count <= 0 || S(jsonObject["type"]) != "item")
		{
			throw new InvalidOperationException("Holiday item grant schema");
		}
		return new JsonObject
		{
			["type"] = "item",
			["subType"] = id,
			["count"] = count,
			["isConsume"] = N(jsonObject["isConsume"]),
			["index"] = 0
		};
	}

	private static string Preflight(GameState s, JsonArray gifts)
	{
		if (gifts.Count == 0)
		{
			return null;
		}
		Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		foreach (JsonObject gift in gifts)
		{
			int key = N(gift["subType"]);
			int num = N(gift["count"]);
			dictionary2.TryGetValue(key, out var value);
			if (value < 0 || value + num > int.MaxValue)
			{
				return "道具数量已达上限，尚未领取";
			}
			dictionary2[key] = value + num;
		}
		return AchievementHandlerContract.Capacity(s.info, Table(s, "Prop"), dictionary, dictionary2) as string;
	}

	private static void Grant(GameState s, JsonArray gifts)
	{
		if (gifts.Count == 0)
		{
			return;
		}
		Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
		foreach (JsonObject gift in gifts)
		{
			int key = N(gift["subType"]);
			dictionary.TryGetValue(key, out var value);
			dictionary[key] = checked(value + N(gift["count"]));
			s.ApplyDropGive((JsonObject)gift.DeepClone());
		}
		AchievementHandlerContract.VerifyGrant(s.info, dictionary);
	}

	private static JsonObject Claim(GameState s, JsonObject q, bool tasks, bool all)
	{
		string op = (tasks ? "task" : "reward");
		string text = (all ? "all" : S(q?["id"]));
		JsonObject jsonObject = Replay(s, q, op, text);
		if (jsonObject != null)
		{
			return jsonObject;
		}
		string text2 = Gate(s);
		if (text2 != null)
		{
			return Error(text2);
		}
		Ensure(s);
		text2 = Stamp(s, q);
		if (text2 != null)
		{
			return Error(text2);
		}
		JsonObject jsonObject2 = State(s);
		List<string> list = new List<string>();
		JsonArray jsonArray = new JsonArray();
		long num = 0L;
		if (tasks)
		{
			foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["tasks"])
			{
				if (!all && item.Key != text)
				{
					continue;
				}
				JsonObject jsonObject3 = (JsonObject)item.Value;
				bool flag = Ready(s, item.Key, jsonObject3);
				if ((!flag & all) && N(jsonObject3["previous"]) > 0 && list.Contains(S(jsonObject3["previous"])) && B(jsonObject3["enabled"]) && !Claimed(jsonObject2, item.Key) && Eligible(s, Row(s, "HolidayWelfareTask", N(jsonObject3["id"]))) && N(jsonObject2["progress"]?[item.Key]) >= N(jsonObject3["target"]))
				{
					flag = true;
				}
				if (!flag)
				{
					if (!all)
					{
						string e = ((!B(jsonObject3["enabled"])) ? S(jsonObject3["reason"]) : (Claimed(jsonObject2, item.Key) ? "本任务积分已领取" : "任务条件或前一阶段尚未完成"));
						return Error(e);
					}
					continue;
				}
				JsonObject jsonObject4 = Row(s, "Reward", N(Row(s, "HolidayWelfareTask", N(jsonObject3["id"]))["rewardId"]));
				if (S(jsonObject4["type"]) != "coin" || S(jsonObject4["subType"]) != "holidayMoney" || N(jsonObject4["count"]) <= 0)
				{
					throw new InvalidOperationException("Holiday task reward schema");
				}
				num += N(jsonObject4["count"]);
				list.Add(item.Key);
			}
		}
		else
		{
			foreach (KeyValuePair<string, JsonNode> item2 in Table(s, "HolidayWelfare"))
			{
				if (!all && item2.Key != text)
				{
					continue;
				}
				JsonObject jsonObject5 = (JsonObject)item2.Value;
				if (B(jsonObject2["rewards"]?[item2.Key]))
				{
					if (!all)
					{
						return Error("本档奖励已领取");
					}
				}
				else if (N(jsonObject2["points"]) < N(jsonObject5["holidayMoney"]) || (N(jsonObject5["levelType"]) == 2 && !B(jsonObject2["premium"])))
				{
					if (!all)
					{
						return Error((N(jsonObject5["levelType"]) == 2 && !B(jsonObject2["premium"])) ? "需先按原规则开通高级权益" : "尚未达到原积分门槛");
					}
				}
				else
				{
					jsonArray.Add(Gift(s, N(jsonObject5["subType"]), N(jsonObject5["count"])));
					list.Add(item2.Key);
				}
			}
		}
		if (list.Count == 0)
		{
			return Error("暂无符合条件的清禾奖励");
		}
		if (N(jsonObject2["points"]) + num > int.MaxValue)
		{
			return Error("清禾积分已达上限");
		}
		text2 = Preflight(s, jsonArray);
		if (text2 != null)
		{
			return Error(text2);
		}
		Grant(s, jsonArray);
		foreach (string item3 in list)
		{
			jsonObject2[tasks ? "claims" : "rewards"][item3] = true;
		}
		jsonObject2["points"] = checked(N(jsonObject2["points"]) + (int)num);
		return Seal(s, q, op, text, tasks ? ("已领取任务积分 +" + num) : ("已领取 " + list.Count + " 档清禾奖励"), jsonArray);
	}

	private static JsonObject Buy(GameState s, JsonObject q, bool premium)
	{
		string op = (premium ? "premium" : "levels");
		string parameter = (premium ? "2" : S(q?["count"]));
		JsonObject jsonObject = Replay(s, q, op, parameter);
		if (jsonObject != null)
		{
			return jsonObject;
		}
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		Ensure(s);
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = State(s);
		JsonObject jsonObject3 = Row(s, "HolidayWelfareHelper", 1);
		int num = N(q?["count"]);
		int num2 = (int)s.GetMoney("ticket");
		long num3 = 0L;
		JsonArray jsonArray = new JsonArray();
		long num4;
		if (premium)
		{
			if (B(jsonObject2["premium"]))
			{
				return Error("本存档高级权益已开通，无需重复购买");
			}
			num4 = N(jsonObject3["open2_ticket"]);
			string[] array = S(jsonObject3["open2_type"]).Split(';');
			string[] array2 = S(jsonObject3["open2_subType"]).Split(';');
			string[] array3 = S(jsonObject3["open2_count"]).Split(';');
			if (array.Length != array2.Length || array.Length != array3.Length)
			{
				throw new InvalidOperationException("Holiday premium shape");
			}
			for (int i = 0; i < array.Length; i++)
			{
				string[] array4 = array2[i].Split(',');
				string[] array5 = array3[i].Split(',');
				if (array4.Length != array5.Length)
				{
					throw new InvalidOperationException("Holiday premium cardinality");
				}
				for (int j = 0; j < array4.Length; j++)
				{
					int num5 = int.Parse(array5[j], CultureInfo.InvariantCulture);
					if (array[i] == "item")
					{
						jsonArray.Add(Gift(s, int.Parse(array4[j], CultureInfo.InvariantCulture), num5));
						continue;
					}
					if (array[i] == "coin" && array4[j] == "holidayMoney" && num5 > 0)
					{
						num3 += num5;
						continue;
					}
					throw new InvalidOperationException("Holiday premium type");
				}
			}
		}
		else
		{
			int num6 = Math.Min(N(jsonObject3["levelMax"]), N(jsonObject2["points"]) / N(jsonObject3["oneHolidayMoney"]) + 1);
			if (num < 1 || num > N(jsonObject3["levelMax"]) - num6)
			{
				return Error("购买档数无效或已满档");
			}
			num4 = (long)num * (long)N(jsonObject3["holidayMoneyTicket"]);
			num3 = (long)num * (long)N(jsonObject3["oneHolidayMoney"]);
		}
		if (num4 <= 0 || num4 > int.MaxValue || num2 < num4)
		{
			return Error("点券不足，未扣款");
		}
		if (N(jsonObject2["points"]) + num3 > int.MaxValue)
		{
			return Error("清禾积分已达上限，未扣款");
		}
		text = Preflight(s, jsonArray);
		if (text != null)
		{
			return Error(text + "，未扣款");
		}
		Grant(s, jsonArray);
		s.SetMoney("ticket", checked(num2 - (int)num4));
		if ((int)s.GetMoney("ticket") != num2 - num4)
		{
			throw new InvalidOperationException("Holiday ticket debit mismatch");
		}
		jsonObject2["points"] = checked(N(jsonObject2["points"]) + (int)num3);
		if (premium)
		{
			jsonObject2["premium"] = true;
		}
		return Seal(s, q, op, parameter, premium ? "已按原规则开通高级权益" : ("已购买 " + num + " 档积分"), jsonArray);
	}

	private static JsonObject Capture(GameState s, string route)
	{
		JsonObject jsonObject = new JsonObject();
		jsonObject["owner"] = Owner(s);
		jsonObject["copyMid"] = N((s.activeCopy as JsonObject)?["mid"]);
		jsonObject["energy"] = N(s.info["energy"]);
		JsonObject jsonObject2 = jsonObject;
		jsonObject2["passes"] = Pass(s, N(jsonObject2["copyMid"]));
		string[] array = new string[3] { "__localPetTrialV1", "__localDemonTowerV1", "__localTenFightV1" };
		foreach (string text in array)
		{
			JsonNode jsonNode = s.info[text];
			jsonObject2[text] = ((text == "__localPetTrialV1") ? jsonNode?["session"] : jsonNode?["run"])?.DeepClone();
		}
		if (route == "scene.itemHandler.useItem")
		{
			Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
			JsonObject jsonObject3 = new JsonObject();
			foreach (KeyValuePair<int, long> item in dictionary)
			{
				jsonObject3[item.Key.ToString(CultureInfo.InvariantCulture)] = item.Value;
			}
			jsonObject2["quantities"] = jsonObject3;
		}
		return jsonObject2;
	}

	private static int Pass(GameState s, int mid)
	{
		if (s.info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == mid)
				{
					return N(item?["passNum"]);
				}
			}
		}
		return 0;
	}

	private static bool Won(JsonObject r)
	{
		return B(r?["win"]) || B(r?["isWin"]);
	}

	private static void Observe(GameState s, string route, JsonObject r, JsonObject before)
	{
		if (N(r?["code"]) != 200 || Owner(s) == "" || S(before?["owner"]) != Owner(s) || Gate(s) != null)
		{
			return;
		}
		Ensure(s);
		Tick(s, route == "connector.entryHandler.entry");
		int num = N(before["copyMid"]);
		if (route == "scene.copyHandler.finishSingleCopy" && num > 0 && Won(r) && Pass(s, num) > N(before["passes"]))
		{
			AddEvent(s, "copy", num, 1);
			int num2 = N(Rules(s)["difficultyStages"]?[num.ToString(CultureInfo.InvariantCulture)]?["difficult"]);
			if (num2 > 0)
			{
				AddEvent(s, "copyDifficulty", num2, 1);
			}
		}
		if (route == "scene.dailyHandler.exchangeLocalCount" && N(before["energy"]) > N(s.info["energy"]) && r["consume"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (S(item?["type"]) == "coin" && S(item?["subType"]) == "energy" && N(item?["count"]) > 0)
				{
					AddEvent(s, "energyExchange", 0, 1);
					break;
				}
			}
		}
		JsonNode jsonNode = before["__localPetTrialV1"];
		JsonNode jsonNode2 = s.info["__localPetTrialV1"]?["session"];
		if (S(jsonNode?["status"]) == "active" && S(jsonNode2?["status"]) == "won" && S(jsonNode?["token"]) == S(jsonNode2?["token"]))
		{
			AddEvent(s, "petTrial", 0, 1);
		}
		jsonNode = before["__localDemonTowerV1"];
		jsonNode2 = s.info["__localDemonTowerV1"]?["run"];
		if (S(jsonNode?["status"]) == "active" && S(jsonNode2?["status"]) == "completed" && S(jsonNode?["id"]) == S(jsonNode2?["id"]))
		{
			AddEvent(s, "demonTower", 0, 1);
		}
		jsonNode = before["__localTenFightV1"];
		jsonNode2 = s.info["__localTenFightV1"]?["run"];
		if (S(jsonNode?["status"]) == "active" && S(jsonNode2?["status"]) == "finished" && B(jsonNode2?["win"]) && N(jsonNode2?["score"]) > 0 && S(jsonNode?["id"]) == S(jsonNode2?["id"]))
		{
			AddEvent(s, "tenFight", 0, 1);
		}
		if (route == "scene.itemHandler.useItem" && before["quantities"] is JsonObject jsonObject && r["consume"] is JsonArray jsonArray2)
		{
			Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
			foreach (JsonNode item2 in jsonArray2)
			{
				if (!(S(item2?["type"]) != "item") && N(item2?["count"]) > 0)
				{
					int num3 = N(item2["subType"]);
					dictionary.TryGetValue(num3, out var value);
					long num4 = Math.Min(N(item2["count"]), L(jsonObject[num3.ToString(CultureInfo.InvariantCulture)]) - value);
					if (num4 > 0)
					{
						AddEvent(s, "consumeBattleItem", N(Row(s, "Prop", num3)?["propType"]), (int)Math.Min(2147483647L, num4));
					}
				}
			}
		}
		s.info["holidayWelfare"] = Native(s);
		s.Save();
	}

	internal static JsonObject Entry(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.BuildClientEntryInfoBeforeLocalHoliday();
		if (!ConfigFiles.Exists(System.IO.Path.Combine(s.featureConfigRoot, "LocalHolidayRules.json")))
			return jsonObject;
		if (Owner(s) != "")
		{
			try
			{
				jsonObject["holidayWelfare"] = Native(s);
			}
			catch
			{
				jsonObject["holidayWelfare"] = new JsonObject
				{
					["holidayMoney"] = 0,
					["rewardHistory"] = new JsonObject(),
					["open"] = new JsonObject { ["1"] = 1 }
				};
			}
		}
		return jsonObject;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		if (!ConfigFiles.Exists(System.IO.Path.Combine(s.featureConfigRoot, "LocalHolidayRules.json")))
			return route.StartsWith("scene.localHolidayHandler.", StringComparison.Ordinal)
				? GameState.Error(400, "本地节日活动配置缺失") : s.HandleCoreBeforeLocalHoliday(route, q);
		switch (route)
		{
		case "scene.localHolidayHandler.info":
			return Query(s, q, pulse: false);
		case "scene.localHolidayHandler.pulse":
			return Query(s, q, pulse: true);
		case "scene.localHolidayHandler.task":
			return Claim(s, q, tasks: true, all: false);
		case "scene.localHolidayHandler.reward":
			return Claim(s, q, tasks: false, all: false);
		case "scene.localHolidayHandler.tasks":
			return Claim(s, q, tasks: true, all: true);
		case "scene.localHolidayHandler.rewards":
			return Claim(s, q, tasks: false, all: true);
		case "scene.localHolidayHandler.premium":
			return Buy(s, q, premium: true);
		case "scene.localHolidayHandler.levels":
			return Buy(s, q, premium: false);
		default:
		{
			if (route.StartsWith("scene.localHolidayHandler.", StringComparison.Ordinal))
			{
				return Error("不支持的清禾请求");
			}
			int num = N(q?["qId"], N(q?["id"]));
			switch (route)
			{
			default:
				if (!route.StartsWith("scene.questHandler.", StringComparison.Ordinal) || num < 9500000 || num >= 9600000)
				{
					break;
				}
				goto case "scene.activityHandler.getHolidayWelfare";
			case "scene.activityHandler.getHolidayWelfare":
			case "scene.activityHandler.buyHolidayMoney":
			case "scene.activityHandler.buyHolidayWelfare":
				return Error("请从本地清禾盛典操作；旧接口不能改写任务积分");
			}
			int num2;
			switch (route)
			{
			default:
				if (!(route == "scene.localDailyFourHandler.finish"))
				{
					num2 = 0;
					break;
				}
				goto case "scene.copyHandler.finishSingleCopy";
			case "scene.copyHandler.finishSingleCopy":
			case "scene.dailyHandler.exchangeLocalCount":
			case "scene.itemHandler.useItem":
			case "scene.petHandler.endChallengeDugeon":
			case "scene.petHandler.finishLocalPetTrial":
			case "scene.demonTowerHandler.endChallenge":
				num2 = ((Owner(s) != "") ? 1 : 0);
				break;
			}
			bool flag = (byte)num2 != 0;
			JsonObject jsonObject = null;
			if (flag)
			{
				try
				{
					jsonObject = Capture(s, route);
				}
				catch
				{
					flag = false;
				}
			}
			JsonObject jsonObject2 = (JsonObject)s.HandleCoreBeforeLocalHoliday(route, q);
			if (route == "connector.entryHandler.entry" && N(jsonObject2?["code"]) == 200 && Owner(s) != "")
			{
				try
				{
					if (Gate(s) == null)
					{
						Ensure(s);
						Tick(s, reconnect: true);
						s.Save();
					}
				}
				catch
				{
				}
			}
			if (flag && N(jsonObject2?["code"]) == 200 && S(jsonObject["owner"]) == Owner(s))
			{
				JsonNode value = s.info["__localHolidayV1"]?.DeepClone();
				JsonNode value2 = s.info["holidayWelfare"]?.DeepClone();
				try
				{
					Observe(s, route, jsonObject2, jsonObject);
				}
				catch (Exception ex)
				{
					s.info["__localHolidayV1"] = value;
					s.info["holidayWelfare"] = value2;
					try
					{
						DiagnosticLog.Write("[holiday] observation skipped: " + ex.GetType().Name);
					}
					catch
					{
					}
				}
			}
			return jsonObject2;
		}
		}
	}
}
