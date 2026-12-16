using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class DemonTowerHandlerContract
{

	private const string Key = "__localDemonTowerV1";

	private const string Pin = "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && result == decimal.Truncate(result)) ? ((int)result) : d;
	}

	private static double D(JsonNode n, double d = 0.0)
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

	private static string Day()
	{
		return DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static long Now()
	{
		return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
	}

	private static JsonObject Error(string s)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = s,
			["msg"] = s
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

	private static int Money(GameState s)
	{
		return (int)s.GetMoney("ticket");
	}

	private static int Stones(GameState s)
	{
		return (int)s.GetBagItemCount(101022046);
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalDemonTowerRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["pin"]) != "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674" || !(jsonObject["manifest"] is JsonArray jsonArray))
		{
			throw new InvalidOperationException("Tower rules schema");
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
			case "$dungeons":
				jsonObject3 = jsonObject["dungeons"]?[text2] as JsonObject;
				break;
			case "$common":
				jsonObject3 = jsonObject["common"] as JsonObject;
				break;
			case "$gate":
				jsonObject3 = jsonObject["gate"] as JsonObject;
				break;
			case "$vip":
				jsonObject3 = jsonObject["vip"]?[text2] as JsonObject;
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
			string value2;
			if (jsonObject3 == null || (value2 = V(jsonObject3[text3])) != S(jsonArray2[3]))
			{
				throw new InvalidOperationException("Tower original config mismatch: " + text + "/" + text2 + "/" + text3);
			}
			stringBuilder.Append(text).Append('|').Append(text2)
				.Append('|')
				.Append(text3)
				.Append('|')
				.Append(value2)
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674" || Table(s, "DemonTowerChallenge").Count != 16 || Table(s, "DungeonTower").Count != 246)
		{
			throw new InvalidOperationException("Tower original config fingerprint");
		}
		return jsonObject;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localDemonTowerV1"] as JsonObject;
		if (s.info["__localDemonTowerV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || Owner(s) == "" || S(jsonObject["owner"]) != Owner(s)))
		{
			throw new InvalidOperationException("Tower save owner/version mismatch");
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
		if (DailyHandlerContract.OpenGate(s, (JsonObject)jsonObject["gate"]) is string result)
		{
			return result;
		}
		JsonObject jsonObject2 = State(s);
		return (jsonObject2 != null && string.CompareOrdinal(Day(), S(jsonObject2["day"])) < 0) ? "系统日期早于本档记录，请校准日期" : null;
	}

	private static JsonArray Generate(GameState s, int group)
	{
		JsonObject jsonObject = Row(s, "DemonTowerChallenge", group);
		string[] array = S(jsonObject["towerId_0"]).Split(';');
		if (array.Length != 4)
		{
			throw new InvalidOperationException("Tower native segment count");
		}
		JsonArray jsonArray = new JsonArray();
		string[] array2 = array;
		foreach (string text in array2)
		{
			string[] array3 = text.Split(',');
			jsonArray.Add(int.Parse(array3[RandomNumberGenerator.GetInt32(array3.Length)], CultureInfo.InvariantCulture));
		}
		jsonArray.Add(N(jsonObject["towerId_4"]));
		return jsonArray;
	}

	private static void Choice(GameState s, int group)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = (JsonObject)jsonObject["choices"];
		if (!(jsonObject2[group.ToString()] is JsonArray { Count: 5 }))
		{
			jsonObject2[group.ToString()] = Generate(s, group);
		}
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
				["token"] = Id(),
				["day"] = Day(),
				["count"] = 1,
				["group"] = 1,
				["unlocked"] = 1,
				["bestGroup"] = 1,
				["bestRoom"] = 0,
				["choices"] = new JsonObject()
			};
			s.info["__localDemonTowerV1"] = jsonObject;
		}
		DateTime dateTime = DateTime.ParseExact(S(jsonObject["day"]), "yyyyMMdd", CultureInfo.InvariantCulture);
		DateTime dateTime2 = DateTime.ParseExact(Day(), "yyyyMMdd", CultureInfo.InvariantCulture);
		int days = (dateTime2 - dateTime).Days;
		if (days < 0)
		{
			throw new InvalidOperationException("Tower clock rollback");
		}
		if (days > 0)
		{
			jsonObject["count"] = (int)Math.Min(5L, (long)N(jsonObject["count"]) + (long)days);
			jsonObject["day"] = Day();
			jsonObject["token"] = Id();
		}
		if (N(jsonObject["count"], -1) < 0 || N(jsonObject["count"]) > 5 || N(jsonObject["group"]) < 1 || N(jsonObject["group"]) > N(jsonObject["unlocked"]) || N(jsonObject["unlocked"]) > 16 || !(jsonObject["choices"] is JsonObject))
		{
			throw new InvalidOperationException("Tower state bounds");
		}
		Choice(s, N(jsonObject["group"]));
		return jsonObject;
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = jsonObject["run"] as JsonObject;
		return new JsonObject
		{
			["code"] = 200,
			["demonTower"] = new JsonObject
			{
				["cur"] = new JsonObject
				{
					["layer"] = N(jsonObject["group"]),
					["towerIds"] = jsonObject["choices"][S(jsonObject["group"])].DeepClone()
				},
				["bestRecord"] = new JsonObject
				{
					["layer"] = N(jsonObject["bestGroup"]),
					["index"] = N(jsonObject["bestRoom"]) - 1
				},
				["count"] = N(jsonObject["count"])
			},
			["localDemonTower"] = new JsonObject
			{
				["owner"] = Owner(s),
				["record"] = S(Record(s)["_id"]),
				["token"] = S(jsonObject["token"]),
				["config"] = "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674",
				["day"] = Day(),
				["unlockedGroup"] = N(jsonObject["unlocked"]),
				["run"] = jsonObject2?.DeepClone(),
				["ticket"] = Money(s),
				["stones"] = Stones(s)
			}
		};
	}

	private static JsonObject SaveResult(GameState s)
	{
		s.Save();
		return Snapshot(s);
	}

	private static string MutationGate(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return text;
		}
		JsonObject jsonObject = State(s);
		return (jsonObject == null || q == null || S(q["localOwner"]) != Owner(s) || S(q["localToken"]) != S(jsonObject["token"]) || S(q["localConfig"]) != "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674" || S(q["localDay"]) != Day()) ? "镇妖塔记录已变化，请重新打开面板" : null;
	}

	private static JsonObject Switch(GameState s, JsonObject q)
	{
		if (Owner(s) == "" || q == null || S(q["localRecord"]) != S(Record(s)["_id"]))
		{
			return Error("当前角色存档已变化，请重新打开镇妖塔");
		}
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Writable(s);
		int num = N(q["layer"]);
		if (num == 0)
		{
			num = N(jsonObject["group"]);
		}
		if (num < 1 || num > N(jsonObject["unlocked"]))
		{
			return Error("请先通关前一组镇妖塔");
		}
		if (jsonObject["run"] is JsonObject jsonObject2 && (S(jsonObject2["status"]) == "active" || S(jsonObject2["status"]) == "prepared") && S(q?["localLiveRun"]) != S(jsonObject2["id"]))
		{
			jsonObject2["status"] = "failed";
			jsonObject2["ended"] = Now();
			jsonObject["token"] = Id();
		}
		jsonObject["group"] = num;
		Choice(s, num);
		return SaveResult(s);
	}

	private static int Vip(GameState s)
	{
		int num = Math.Max(0, N(((JsonObject)s.user)["rechargeMoney"]));
		int num2 = 0;
		foreach (KeyValuePair<string, JsonNode> item in Table(s, "VIP"))
		{
			if (int.TryParse(item.Key, out var result) && result >= 0 && result <= 8 && num >= N(item.Value?["vipExp"]))
			{
				num2 = Math.Max(num2, result);
			}
		}
		return num2;
	}

	private static string StartCheck(GameState s, JsonObject q)
	{
		JsonObject jsonObject = State(s);
		int num = N(q["type"], -1);
		int num2 = N(q["addCnt"], -1);
		int num3 = N(q["localRole"]);
		if (num < 0 || num > 1 || num2 < 0 || num2 > 4 || num3 < 1 || num3 > 2 || !(s.info["p" + num3] is JsonObject jsonObject2) || N(jsonObject2["charId"]) <= 0)
		{
			return "镇妖塔挑战参数无效";
		}
		JsonObject jsonObject3 = (JsonObject)GiftHandlerContract.Power(s);
		if (N(jsonObject3["p" + num3]) <= N(Row(s, "DemonTowerChallenge", N(jsonObject["group"]))["needPower"]))
		{
			return "当前角色战力尚未超过本组要求";
		}
		if (num == 1)
		{
			string result = ((Vip(s) < 6) ? "极品挑战需要VIP6权限" : ((num2 != 0) ? "极品挑战不使用额外奖励" : ((Money(s) < 1500) ? "点券不足，本次未扣款" : null)));
			return result;
		}
		string result2;
		if (N(jsonObject["count"]) < 1)
		{
			result2 = "剩余挑战次数不足";
		}
		else
		{
			result2 = ((num2 > Math.Min(4, Math.Min(Stones(s), N(jsonObject["count"]) - 1))) ? "额外次数或炼妖石不足" : null);
		}
		return result2;
	}

	private static JsonObject Start(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			return Error("请先读取镇妖塔记录");
		}
		JsonObject jsonObject2 = jsonObject["run"] as JsonObject;
		if (q != null && S(q["localOwner"]) == Owner(s) && S(q["localRequest"]).Length == 32 && jsonObject2 != null && S(jsonObject2["request"]) == S(q["localRequest"]))
		{
			return Snapshot(s);
		}
		text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		Writable(s);
		if (N(q["localGroup"]) != N(jsonObject["group"]))
		{
			return Error("所选组数已变化，请刷新镇妖塔面板");
		}
		if (s.activeCopy != null)
		{
			return Error("请先退出当前副本");
		}
		if (jsonObject2 != null && (S(jsonObject2["status"]) == "active" || S(jsonObject2["status"]) == "prepared"))
		{
			return Error("请先退出正在进行的镇妖塔");
		}
		text = StartCheck(s, q);
		if (text != null)
		{
			return Error(text);
		}
		if (S(q["localRequest"]).Length != 32)
		{
			return Error("镇妖塔开始凭据无效");
		}
		jsonObject["choices"][S(jsonObject["group"])] = Generate(s, N(jsonObject["group"]));
		jsonObject["run"] = new JsonObject
		{
			["id"] = Id(),
			["request"] = S(q["localRequest"]),
			["owner"] = Owner(s),
			["group"] = N(jsonObject["group"]),
			["ids"] = jsonObject["choices"][S(jsonObject["group"])].DeepClone(),
			["type"] = N(q["type"]),
			["extra"] = N(q["addCnt"]),
			["role"] = N(q["localRole"]),
			["status"] = "prepared",
			["started"] = Now(),
			["rooms"] = new JsonObject()
		};
		jsonObject["token"] = Id();
		return SaveResult(s);
	}

	private static string SessionGate(GameState s, JsonObject q, out JsonObject run, out JsonObject attempt)
	{
		run = null;
		attempt = null;
		if (Owner(s) == "")
		{
			return "请先进入角色存档";
		}
		Rules(s);
		JsonObject jsonObject = State(s);
		run = jsonObject?["run"] as JsonObject;
		if (q == null || run == null || S(q["localOwner"]) != Owner(s) || S(run["owner"]) != Owner(s) || S(q["localRun"]).Length != 32 || S(q["localRun"]) != S(run["id"]) || S(q["localConfig"]) != "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674")
		{
			return "镇妖塔战斗记录不匹配，请从原入口重开";
		}
		int num = N(q["localRoom"]);
		if (num < 1 || num > 5 || N(q["localTower"]) != N(run["ids"]?[num - 1]))
		{
			return "镇妖塔场次或模板不匹配";
		}
		JsonObject jsonObject2 = Row(s, "DungeonTower", N(q["localTower"]));
		if (jsonObject2 == null || N(q["mid"]) != N(jsonObject2["dungeonID"]))
		{
			return "镇妖塔地图不匹配";
		}
		attempt = run["rooms"]?[num.ToString()] as JsonObject;
		if (string.CompareOrdinal(Day(), S(jsonObject["day"])) < 0)
		{
			return "系统日期早于本档记录，请校准日期";
		}
		return null;
	}

	private static bool Births(JsonObject dungeon, JsonNode actual)
	{
		if (!(actual is JsonObject jsonObject))
		{
			return false;
		}
		string text = S(dungeon["preloadMonsterRes"]);
		if (text == "")
		{
			return jsonObject.Count == 0;
		}
		if (!(JsonNode.Parse(text) is JsonArray jsonArray))
		{
			return false;
		}
		int num = 0;
		foreach (JsonNode item in jsonArray)
		{
			string propertyName = S(item["birthId"]);
			JsonArray jsonArray2 = item["mIds"] as JsonArray;
			JsonArray jsonArray3 = item["mNums"] as JsonArray;
			JsonArray jsonArray4 = jsonObject[propertyName] as JsonArray;
			int num2 = N(item["mRandom"]);
			if (jsonArray2 == null || jsonArray3 == null || jsonArray4 == null || num2 < 1 || num2 > jsonArray2.Count || jsonArray3.Count < jsonArray2.Count)
			{
				return false;
			}
			Dictionary<int, int> dictionary = new Dictionary<int, int>();
			for (int i = 0; i < jsonArray2.Count; i++)
			{
				dictionary[N(jsonArray2[i])] = N(jsonArray3[i]);
			}
			Dictionary<int, int> dictionary2 = new Dictionary<int, int>();
			foreach (JsonNode item2 in jsonArray4)
			{
				int key = N(item2);
				if (!dictionary.ContainsKey(key))
				{
					return false;
				}
				dictionary2.TryGetValue(key, out var value);
				dictionary2[key] = value + 1;
			}
			if (dictionary2.Count != num2)
			{
				return false;
			}
			foreach (KeyValuePair<int, int> item3 in dictionary2)
			{
				if (item3.Value != dictionary[item3.Key])
				{
					return false;
				}
			}
			num++;
		}
		return jsonObject.Count == num;
	}

	private static JsonObject Begin(GameState s, JsonObject q)
	{
		string text = SessionGate(s, q, out var run, out var attempt);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q["localRoom"]);
		JsonObject jsonObject = State(s);
		if (attempt != null)
		{
			if (S(run["status"]) != "active" || S(attempt["status"]) != "active" || S(q["localBegin"]) != S(attempt["begin"]))
			{
				return Error("本场已经结束或创建，请返回镇妖塔面板");
			}
			JsonObject jsonObject2 = Snapshot(s);
			jsonObject2["localTowerAttempt"] = PublicAttempt(run, attempt);
			jsonObject2["consume"] = attempt["entryConsume"]?.DeepClone() ?? new JsonArray();
			jsonObject2["localCostReceipt"] = S(run["id"]) + "/entry";
			return jsonObject2;
		}
		if (S(run["status"]) != "prepared" && S(run["status"]) != "active")
		{
			return Error("本组挑战已经结束，请从面板重开");
		}
		if (num > 1 && S(run["rooms"]?[(num - 1).ToString()]?["status"]) != "won")
		{
			return Error("请先完成上一场镇妖塔");
		}
		if (N(q["type"], -1) != N(run["type"]) || S(q["localBegin"]).Length != 32)
		{
			return Error("本场开战凭据无效");
		}
		JsonObject dungeon = (JsonObject)Rules(s)["dungeons"][S(q["mid"])];
		if (!Births(dungeon, q["localBirths"]))
		{
			return Error("随机刷怪队列与原版配置不一致，未开始挑战");
		}
		Writable(s);
		JsonArray jsonArray = new JsonArray();
		if (num == 1)
		{
			JsonObject q2 = new JsonObject
			{
				["type"] = N(run["type"]),
				["addCnt"] = N(run["extra"]),
				["localRole"] = N(run["role"])
			};
			text = StartCheck(s, q2);
			if (text != null)
			{
				return Error(text);
			}
			if (N(run["type"]) == 0)
			{
				jsonObject["count"] = N(jsonObject["count"]) - 1;
			}
			else
			{
				s.SetMoney("ticket", Money(s) - 1500);
				jsonArray.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "ticket",
					["count"] = 1500
				});
			}
		}
		attempt = new JsonObject
		{
			["id"] = Id(),
			["begin"] = S(q["localBegin"]),
			["room"] = num,
			["tower"] = N(q["localTower"]),
			["mid"] = N(q["mid"]),
			["status"] = "active",
			["started"] = Now(),
			["births"] = q["localBirths"].DeepClone(),
			["drops"] = new JsonArray(),
			["extraBoxes"] = new JsonObject(),
			["entryConsume"] = jsonArray.DeepClone()
		};
		run["rooms"][num.ToString()] = attempt;
		run["status"] = "active";
		jsonObject["token"] = Id();
		JsonObject jsonObject3 = SaveResult(s);
		jsonObject3["localTowerAttempt"] = PublicAttempt(run, attempt);
		jsonObject3["consume"] = jsonArray;
		jsonObject3["localCostReceipt"] = S(run["id"]) + "/entry";
		return jsonObject3;
	}

	private static JsonObject PublicAttempt(JsonObject run, JsonObject a)
	{
		return new JsonObject
		{
			["owner"] = S(run["owner"]),
			["run"] = S(run["id"]),
			["id"] = S(a["id"]),
			["room"] = N(a["room"]),
			["tower"] = N(a["tower"]),
			["mid"] = N(a["mid"]),
			["status"] = S(a["status"])
		};
	}

	private static string AttemptGate(GameState s, JsonObject q, out JsonObject run, out JsonObject a)
	{
		string text = SessionGate(s, q, out run, out a);
		return text ?? ((a == null || S(q["localAttempt"]).Length != 32 || S(q["localAttempt"]) != S(a["id"])) ? "本场镇妖塔凭据已经失效" : null);
	}

	private static double Fortune(GameState s)
	{
		return Math.Max(0.0, Convert.ToDouble(BlessingRewards.Bonus(s, 101), CultureInfo.InvariantCulture));
	}

	private static int Draw(string rawIds, string rawWeights)
	{
		string[] array = rawIds.Split(';');
		string[] array2 = rawWeights.Split(';');
		if (array.Length != array2.Length)
		{
			throw new InvalidOperationException("Tower drop weights");
		}
		double num = 0.0;
		double[] array3 = new double[array2.Length];
		for (int i = 0; i < array2.Length; i++)
		{
			if (!double.TryParse(array2[i], NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || !double.IsFinite(result) || result < 0.0)
			{
				throw new InvalidOperationException("Tower drop weight");
			}
			array3[i] = result;
			num += result;
		}
		if (num <= 0.0)
		{
			throw new InvalidOperationException("Tower zero drop mass");
		}
		double num2 = (double)RandomNumberGenerator.GetInt32(int.MaxValue) / 2147483647.0 * num;
		for (int j = 0; j < array3.Length; j++)
		{
			num2 -= array3[j];
			if (num2 < 0.0)
			{
				return int.Parse(array[j], CultureInfo.InvariantCulture);
			}
		}
		return int.Parse(array[^1], CultureInfo.InvariantCulture);
	}

	private static JsonObject RuneValues(GameState s, int id)
	{
		JsonObject jsonObject = Row(s, "Rune", id);
		string[] array = S(jsonObject["attributes"]).Split(';');
		if (array.Length < 1)
		{
			throw new InvalidOperationException("Tower rune attrs");
		}
		string[] array2 = S(jsonObject[array[0]]).Split(';');
		int num = int.Parse(array2[0], CultureInfo.InvariantCulture);
		int num2 = int.Parse(array2[1], CultureInfo.InvariantCulture);
		if (num < array.Length || num2 < num || num2 == int.MaxValue)
		{
			throw new InvalidOperationException("Tower rune total budget");
		}
		int num3 = RandomNumberGenerator.GetInt32(num, num2 + 1);
		JsonObject jsonObject2 = new JsonObject();
		for (int i = 0; i < array.Length; i++)
		{
			if (S(jsonObject[array[i]]) != S(jsonObject[array[0]]))
			{
				throw new InvalidOperationException("Tower rune shared total range");
			}
			int num4 = ((i == array.Length - 1) ? num3 : RandomNumberGenerator.GetInt32(1, num3 - (array.Length - i - 1) + 1));
			jsonObject2[array[i]] = num4;
			num3 -= num4;
		}
		return jsonObject2;
	}

	private static JsonArray Roll(GameState s, JsonObject a, string list)
	{
		JsonArray jsonArray = (JsonArray)a["drops"];
		JsonArray jsonArray2 = new JsonArray();
		string[] array = list.Split(new char[2] { ',', ';' }, StringSplitOptions.RemoveEmptyEntries);
		foreach (string s2 in array)
		{
			JsonObject jsonObject = Row(s, "DropSvr", int.Parse(s2, CultureInfo.InvariantCulture));
			if (jsonObject == null)
			{
				throw new InvalidOperationException("Tower missing drop table");
			}
			int num = N(jsonObject["runeMaxNum"]);
			for (int j = 0; j < num; j++)
			{
				int num2 = Draw(S(jsonObject["runeId"]), S(jsonObject["runeProbability"]));
				if (num2 > 0)
				{
					JsonObject jsonObject2 = new JsonObject
					{
						["type"] = "rune",
						["subType"] = num2,
						["count"] = 1,
						["index"] = 0,
						["dropIndex"] = jsonArray.Count,
						["runeValues"] = RuneValues(s, num2)
					};
					jsonArray.Add(jsonObject2);
					jsonArray2.Add(Ground(jsonObject2));
				}
			}
			num = N(jsonObject["itemMaxNum"]);
			for (int k = 0; k < num; k++)
			{
				double num3 = D(jsonObject["itemProbability"]);
				if (num3 < 0.0 || num3 > 1.0)
				{
					throw new InvalidOperationException("Tower item probability");
				}
				num3 = Math.Min(1.0, num3 * (1.0 + Fortune(s)));
				if ((double)RandomNumberGenerator.GetInt32(int.MaxValue) / 2147483647.0 < num3)
				{
					int num4 = N(jsonObject["itemId"]);
					if (num4 <= 0)
					{
						throw new InvalidOperationException("Tower item ID");
					}
					JsonObject jsonObject3 = new JsonObject
					{
						["type"] = "item",
						["subType"] = num4,
						["count"] = 1,
						["index"] = 0,
						["dropIndex"] = jsonArray.Count
					};
					jsonArray.Add(jsonObject3);
					jsonArray2.Add(Ground(jsonObject3));
				}
			}
		}
		return jsonArray2;
	}

	private static JsonObject Ground(JsonObject d)
	{
		return new JsonObject
		{
			["type"] = S(d["type"]),
			["subType"] = N(d["subType"]),
			["count"] = N(d["count"]),
			["index"] = N(d["index"]),
			["dropIndex"] = N(d["dropIndex"])
		};
	}

	private static bool Goal(GameState s, JsonObject q, JsonObject a)
	{
		int num = N(Rules(s)["dungeons"]?[S(a["mid"])]?["countdownMode"]);
		if (!B(q["localAlive"]) || B(q["localOver"]))
		{
			return false;
		}
		double num2 = D(q["localTime"], double.NaN);
		if (!double.IsFinite(num2))
		{
			return false;
		}
		return num switch
		{
			1 => num2 <= 0.0, 
			2 => num2 >= 0.0 && (B(q["localAllDead"]) || B(q["localWin"])), 
			3 => num2 >= 0.0 && N(q["localOpponentCount"]) > 0 && B(q["localOpponentsDead"]), 
			_ => false, 
		};
	}

	private static JsonObject Finish(GameState s, JsonObject q)
	{
		string text = AttemptGate(s, q, out var run, out var a);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q["win"], -1);
		if (num != 0 && num != 1)
		{
			return Error("镇妖塔胜负参数无效");
		}
		JsonObject jsonObject = State(s);
		if (S(a["status"]) == "won")
		{
			JsonObject jsonObject2 = Snapshot(s);
			jsonObject2["win"] = 1;
			jsonObject2["give"] = a["baseGive"].DeepClone();
			jsonObject2["localTowerAttempt"] = PublicAttempt(run, a);
			return jsonObject2;
		}
		if (S(a["status"]) != "active")
		{
			JsonObject jsonObject3 = Snapshot(s);
			jsonObject3["win"] = 0;
			jsonObject3["give"] = new JsonArray();
			jsonObject3["localTowerAttempt"] = PublicAttempt(run, a);
			return jsonObject3;
		}
		if (S(run["status"]) != "active")
		{
			return Error("本组挑战已结束");
		}
		if (num == 1 && !Goal(s, q, a))
		{
			return Error("未满足本场原版目标，未提交通关奖励");
		}
		if (num == 1)
		{
			int num2 = N(a["room"]);
			int num3 = N(run["group"]);
			JsonObject jsonObject4 = Row(s, "DemonTowerChallenge", num3);
			string[] array = S(jsonObject4[(N(run["type"]) == 1) ? "towerDropId_Vip" : "towerDropId"]).Split(';');
			if (array.Length != 5)
			{
				throw new InvalidOperationException("Tower five drop rooms");
			}
			a["baseGive"] = Roll(s, a, array[num2 - 1]);
			a["status"] = "won";
			if (num3 > N(jsonObject["bestGroup"]) || (num3 == N(jsonObject["bestGroup"]) && num2 > N(jsonObject["bestRoom"])))
			{
				jsonObject["bestGroup"] = num3;
				jsonObject["bestRoom"] = num2;
			}
			if (num2 == 5)
			{
				run["status"] = "completed";
				jsonObject["unlocked"] = Math.Max(N(jsonObject["unlocked"]), Math.Min(16, num3 + 1));
			}
		}
		else
		{
			a["status"] = "failed";
			a["baseGive"] = new JsonArray();
			run["status"] = "failed";
		}
		a["ended"] = Now();
		jsonObject["token"] = Id();
		JsonObject jsonObject5 = SaveResult(s);
		jsonObject5["win"] = num;
		jsonObject5["give"] = a["baseGive"].DeepClone();
		jsonObject5["localTowerAttempt"] = PublicAttempt(run, a);
		return jsonObject5;
	}

	private static JsonObject OpenChest(GameState s, JsonObject q)
	{
		string text = AttemptGate(s, q, out var run, out var a);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q["localBox"]);
		if (N(a["room"]) != 5 || S(a["status"]) != "won" || N(run["type"]) != 0 || num < 1 || num > N(run["extra"]))
		{
			return Error("本场没有可领取的额外宝箱");
		}
		JsonObject jsonObject = (JsonObject)a["extraBoxes"];
		if (jsonObject[num.ToString()] is JsonObject jsonObject2)
		{
			JsonObject jsonObject3 = Snapshot(s);
			jsonObject3["give"] = jsonObject2["give"].DeepClone();
			jsonObject3["consume"] = jsonObject2["consume"].DeepClone();
			jsonObject3["localCostReceipt"] = S(run["id"]) + "/box/" + num;
			return jsonObject3;
		}
		Writable(s);
		JsonObject jsonObject4 = State(s);
		if (N(jsonObject4["count"]) < 1 || Stones(s) < 1)
		{
			return Error("额外挑战次数或炼妖石不足，本箱未扣除");
		}
		int num2 = Stones(s);
		JsonArray jsonArray = Roll(s, a, S(Row(s, "DemonTowerChallenge", N(run["group"]))["treasureDropId"]));
		JsonArray jsonArray2 = new JsonArray(new JsonObject
		{
			["type"] = "item",
			["subType"] = 101022046,
			["count"] = 1
		});
		s.ConsumeBagItem(101022046, 1);
		if (Stones(s) != num2 - 1)
		{
			throw new InvalidOperationException("Tower stone debit mismatch");
		}
		jsonObject4["count"] = N(jsonObject4["count"]) - 1;
		jsonObject[num.ToString()] = new JsonObject
		{
			["give"] = jsonArray.DeepClone(),
			["consume"] = jsonArray2.DeepClone()
		};
		jsonObject4["token"] = Id();
		JsonObject jsonObject5 = SaveResult(s);
		jsonObject5["give"] = jsonArray;
		jsonObject5["consume"] = jsonArray2;
		jsonObject5["localCostReceipt"] = S(run["id"]) + "/box/" + num;
		return jsonObject5;
	}

	private static string Capacity(GameState s, JsonObject drop)
	{
		if (S(drop["type"]) == "rune")
		{
			if (ExtraEquipmentGrants.CanGrant(s, "rune", N(drop["subType"])) is string result)
			{
				return result;
			}
			if (!(s.info["bag"] is JsonObject jsonObject))
			{
				return "背包数据异常，奖励尚未领取";
			}
			int num = (jsonObject["rune"] as JsonObject)?.Count ?? 0;
			int num2 = Math.Min(96, 24 + Math.Max(0, N(jsonObject["runeBagMax"])));
			return (num >= num2) ? "灵符背包已满，请清理后再拾取" : null;
		}
		Dictionary<int, long> dictionary = AchievementHandlerContract.Quantities(s.info) as Dictionary<int, long>;
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		int key = N(drop["subType"]);
		dictionary.TryGetValue(key, out var value);
		if (value >= int.MaxValue)
		{
			return "道具数量已达上限";
		}
		dictionary2[key] = value + 1;
		return AchievementHandlerContract.Capacity(s.info, Table(s, "Prop"), dictionary, dictionary2) as string;
	}

	private static JsonObject Claim(GameState s, JsonObject q)
	{
		string text = AttemptGate(s, q, out var _, out var a);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q["index"], -1);
		JsonArray jsonArray = (JsonArray)a["drops"];
		if (S(a["status"]) != "won" || num < 0 || num >= jsonArray.Count)
		{
			return Error("本场没有此项待拾取奖励");
		}
		JsonObject jsonObject = (JsonObject)jsonArray[num];
		if (jsonObject["claimed"] is JsonObject jsonObject2)
		{
			JsonObject jsonObject3 = Snapshot(s);
			jsonObject3["give"] = new JsonArray(jsonObject2.DeepClone());
			jsonObject3["localClaimReceipt"] = S(a["id"]) + "/" + num;
			return jsonObject3;
		}
		text = Capacity(s, jsonObject);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject4;
		if (S(jsonObject["type"]) == "rune")
		{
			jsonObject4 = (JsonObject)ExtraEquipmentGrants.Grant(s, "rune", N(jsonObject["subType"]));
			JsonObject jsonObject5 = (JsonObject)s.info["bag"]["rune"][S(jsonObject4["entityId"])];
			foreach (KeyValuePair<string, JsonNode> item in (JsonObject)jsonObject["runeValues"])
			{
				jsonObject5[item.Key] = item.Value.DeepClone();
			}
			jsonObject4["data"] = jsonObject5.DeepClone();
		}
		else
		{
			Dictionary<int, long> dictionary = AchievementHandlerContract.Quantities(s.info) as Dictionary<int, long>;
			int key = N(jsonObject["subType"]);
			dictionary.TryGetValue(key, out var value);
			dictionary[key] = checked(value + N(jsonObject["count"]));
			jsonObject4 = (JsonObject)s.ApplyDropGive(Ground(jsonObject));
			AchievementHandlerContract.VerifyGrant(s.info, dictionary);
		}
		jsonObject["claimed"] = jsonObject4.DeepClone();
		JsonObject jsonObject6 = SaveResult(s);
		jsonObject6["give"] = new JsonArray(jsonObject4);
		jsonObject6["localClaimReceipt"] = S(a["id"]) + "/" + num;
		return jsonObject6;
	}

	private static JsonObject Buy(GameState s, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = State(s);
		string text2 = S(q?["localRequest"]);
		if (q != null && S(q["localOwner"]) == Owner(s) && text2.Length == 32 && text2 == S(jsonObject?["buyReceipt"]?["request"]))
		{
			JsonObject jsonObject2 = Snapshot(s);
			jsonObject2["consume"] = jsonObject["buyReceipt"]["consume"].DeepClone();
			jsonObject2["localCostReceipt"] = text2;
			return jsonObject2;
		}
		text = MutationGate(s, q);
		if (text != null)
		{
			return Error(text);
		}
		Writable(s);
		int num = N(q["buyNum"]);
		int num2 = checked(num * 500);
		if (num < 1 || num > 5 - N(jsonObject["count"]) || text2.Length != 32)
		{
			return Error("购买后次数不能超过5次");
		}
		if (Money(s) < num2)
		{
			return Error("点券不足，本次未扣款");
		}
		s.SetMoney("ticket", Money(s) - num2);
		jsonObject["count"] = N(jsonObject["count"]) + num;
		JsonArray jsonArray = new JsonArray(new JsonObject
		{
			["type"] = "coin",
			["subType"] = "ticket",
			["count"] = num2
		});
		jsonObject["buyReceipt"] = new JsonObject
		{
			["request"] = text2,
			["consume"] = jsonArray.DeepClone()
		};
		jsonObject["token"] = Id();
		JsonObject jsonObject3 = SaveResult(s);
		jsonObject3["consume"] = jsonArray;
		jsonObject3["localCostReceipt"] = text2;
		return jsonObject3;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		switch (route)
		{
		case "scene.demonTowerHandler.switchToLayer":
			return Switch(s, q);
		case "scene.demonTowerHandler.startLocalRun":
			return Start(s, q);
		case "scene.demonTowerHandler.beginChallenge":
			return Begin(s, q);
		case "scene.demonTowerHandler.endChallenge":
			return Finish(s, q);
		case "scene.demonTowerHandler.getReward":
			return Claim(s, q);
		case "scene.demonTowerHandler.openTreasureDrop":
			return OpenChest(s, q);
		case "scene.demonTowerHandler.buyChallengeNum":
			return Buy(s, q);
		default:
		{
			if (route.StartsWith("scene.demonTowerHandler.", StringComparison.Ordinal))
			{
				return Error("本地镇妖塔不支持此操作");
			}
			if (route == "scene.copyHandler.createSinglePlayerCopy" || route == "scene.copyHandler.canEnterCopy")
			{
				int num = N(q?["mid"]);
				if (num >= 1000101 && num <= 1000816)
				{
					return Error("请从日常挑战的镇妖塔原版入口开始");
				}
				JsonNode jsonNode = State(s)?["run"];
				if (S(jsonNode?["status"]) == "active" || S(jsonNode?["status"]) == "prepared")
				{
					return Error("请先退出正在进行的镇妖塔");
				}
			}
			JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalDemonTower(route, q);
			if (route == "scene.dailyHandler.getLocalDaily" && N(jsonObject?["code"]) == 200 && jsonObject["unsupported"] is JsonArray jsonArray)
			{
				for (int num2 = jsonArray.Count - 1; num2 >= 0; num2--)
				{
					if (S(jsonArray[num2]) == "镇妖塔")
					{
						jsonArray.RemoveAt(num2);
					}
				}
			}
			return jsonObject;
		}
		}
	}
}
