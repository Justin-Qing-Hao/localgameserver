using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class StarMazeHandlerContract
{

	private const string Key = "__localStarMazeV1";

	private const string Root = "scene.localStarMazeHandler.";

	private const string Pin = "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98";

	private static readonly string Process = Guid.NewGuid().ToString("N");

	private static JsonObject checkedRules;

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
		return long.TryParse(S(n), out result) ? result : 0;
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
		return DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
	}

	private static string Week()
	{
		DateTime date = DateTime.UtcNow.AddHours(8.0).Date;
		return date.AddDays((0 - (date.DayOfWeek + 6)) % 7).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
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

	private static List<int> Numbers(JsonNode n)
	{
		List<int> list = new List<int>();
		string[] array = S(n).Split(new char[2] { ';', ',' }, StringSplitOptions.RemoveEmptyEntries);
		foreach (string text in array)
		{
			if (int.TryParse(text.Trim(), out var result) && result != -1)
			{
				list.Add(result);
			}
		}
		return list;
	}

	private static int Pick(List<int> ids)
	{
		if (ids.Count == 0)
		{
			throw new InvalidOperationException("Empty native maze pool");
		}
		return ids[RandomNumberGenerator.GetInt32(ids.Count)];
	}

	private static int Weighted(List<int> ids, List<int> weights)
	{
		if (ids.Count != weights.Count)
		{
			throw new InvalidOperationException("Maze weight shape");
		}
		int num = 0;
		foreach (int weight in weights)
		{
			if (weight < 0)
			{
				throw new InvalidOperationException("Negative native weight");
			}
			num = checked(num + weight);
		}
		if (num <= 0)
		{
			throw new InvalidOperationException("Empty weighted maze pool");
		}
		int num2 = RandomNumberGenerator.GetInt32(num);
		for (int i = 0; i < ids.Count; i++)
		{
			num2 -= weights[i];
			if (num2 < 0)
			{
				return ids[i];
			}
		}
		throw new InvalidOperationException("Maze weighted draw");
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalStarMazeRules");
		if (jsonObject == checkedRules)
		{
			return jsonObject;
		}
		if (N(jsonObject["version"]) != 1 || S(jsonObject["pin"]) != "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98" || S(jsonObject["calendar"]) != "beijing-monday-week" || !(jsonObject["manifest"] is JsonArray jsonArray))
		{
			throw new InvalidOperationException("Maze rules schema");
		}
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>();
		StringBuilder stringBuilder = new StringBuilder();
		foreach (JsonArray item in jsonArray)
		{
			string text = S(item[0]);
			string text2 = S(item[1]);
			string text3 = S(item[2]);
			JsonObject jsonObject3;
			switch (text)
			{
			case "$gate":
				jsonObject3 = jsonObject["gate"] as JsonObject;
				break;
			case "$availability":
				jsonObject3 = jsonObject["unavailable"]?[text2] as JsonObject;
				break;
			case "$rewardAvailability":
				jsonObject3 = new JsonObject { ["reason"] = S(jsonObject["unavailableRewards"]?[text2]) };
				break;
			case "$meta":
				jsonObject3 = jsonObject;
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
			if (jsonObject3 == null || V(jsonObject3[text3]) != S(item[3]))
			{
				throw new InvalidOperationException("Maze source mismatch: " + text + "/" + text2 + "/" + text3);
			}
			stringBuilder.Append(text).Append('|').Append(text2)
				.Append('|')
				.Append(text3)
				.Append('|')
				.Append(V(jsonObject3[text3]))
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98")
		{
			throw new InvalidOperationException("Maze fingerprint mismatch");
		}
		checkedRules = jsonObject;
		return jsonObject;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localStarMazeV1"] as JsonObject;
		if (s.info["__localStarMazeV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s) || S(jsonObject["config"]) != "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98" || !Nonce(S(jsonObject["token"])) || N(jsonObject["revision"], -1) < 0 || N(jsonObject["bosses"], -1) < 0 || N(jsonObject["freeClaims"], -1) < 0 || N(jsonObject["freeClaims"]) > 3 || !(jsonObject["earned"] is JsonObject)))
		{
			throw new InvalidOperationException("Maze saved identity/bounds mismatch");
		}
		return jsonObject;
	}

	private static string Gate(GameState s)
	{
		if (Owner(s) == "")
		{
			return "请先进入有效角色存档";
		}
		JsonObject jsonObject = State(s);
		if (jsonObject != null && string.CompareOrdinal(Week(), S(jsonObject["week"])) < 0)
		{
			return "系统日期早于星斗记录，请校准日期";
		}
		return DailyHandlerContract.OpenGate(s, (JsonObject)Rules(s)["gate"]) as string;
	}

	private static void Rotate(JsonObject st)
	{
		st["token"] = Id();
		st["revision"] = checked(N(st["revision"]) + 1);
	}

	private static int Career(GameState s, int index)
	{
		if (index < 0 || index > 1 || !(s.info["p" + (index + 1)] is JsonObject jsonObject))
		{
			throw new InvalidOperationException("Maze selected actor missing");
		}
		int num = N(jsonObject["charId"]) % 10;
		if (num == 2)
		{
			return 3;
		}
		if (num == 3)
		{
			return 2;
		}
		if (num < 1 || num > 8)
		{
			throw new InvalidOperationException("Maze career unsupported");
		}
		return num;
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
				["config"] = "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98",
				["token"] = Id(),
				["revision"] = 0,
				["week"] = Week(),
				["bosses"] = 0,
				["freeClaims"] = 0,
				["earned"] = new JsonObject()
			};
			s.info["__localStarMazeV1"] = jsonObject;
		}
		if (S(jsonObject["week"]) != Week())
		{
			jsonObject["week"] = Week();
			jsonObject["bosses"] = 0;
			jsonObject["freeClaims"] = 0;
			jsonObject["earned"] = new JsonObject();
			jsonObject.Remove("receipt");
			Rotate(jsonObject);
		}
		if (jsonObject["run"] == null)
		{
			jsonObject["run"] = NewRun(s, 1, Career(s, 0), null);
		}
		ValidateRun(s, (JsonObject)jsonObject["run"]);
		if (jsonObject["run"]?["battle"] is JsonObject jsonObject2 && S(jsonObject2["status"]) == "active" && S(jsonObject2["process"]) != Process)
		{
			SpendBuffs(s, (JsonObject)jsonObject["run"]);
			jsonObject2["status"] = "interrupted";
			Rotate(jsonObject);
		}
		return jsonObject;
	}

	private static void ValidateRun(GameState s, JsonObject run)
	{
		if (run == null || !Nonce(S(run["id"])) || N(run["chapter"]) < 1 || N(run["chapter"]) > 3 || N(run["career"]) < 1 || N(run["career"]) > 8 || N(run["coin"], -1) < 0 || N(run["strength"], -1) < 0 || !(run["map"] is JsonArray jsonArray) || !(run["event"] is JsonArray jsonArray2) || !(run["actual"] is JsonArray jsonArray3) || jsonArray.Count != jsonArray2.Count || jsonArray.Count != jsonArray3.Count || !(run["items"] is JsonArray) || !(run["posHistory"] is JsonArray))
		{
			throw new InvalidOperationException("Maze run bounds");
		}
		foreach (JsonObject item in (JsonArray)run["items"])
		{
			JsonObject jsonObject2 = Row(s, "MazeProp", N(item["id"]));
			if (jsonObject2 == null || N(item["count"]) < 1 || N(item["time"], -1) < 0 || (N(jsonObject2["type"]) != 3 && N(jsonObject2["type"]) != 4) || (N(jsonObject2["lvMax"]) > 0 && N(item["count"]) > N(jsonObject2["lvMax"])))
			{
				throw new InvalidOperationException("Maze temporary item bounds");
			}
		}
		if (run["pos"] is JsonObject jsonObject3)
		{
			int num = N(jsonObject3["x"], -1);
			int num2 = N(jsonObject3["y"], -1);
			if (num < 0 || num >= jsonArray.Count || num2 < 0 || num2 >= jsonArray[num].AsArray().Count || N(jsonObject3["status"], -1) < 0 || N(jsonObject3["status"]) > 1)
			{
				throw new InvalidOperationException("Maze saved position bounds");
			}
		}
	}

	private static JsonObject Deploy(GameState s, JsonObject run)
	{
		return Row(s, "MazeDeploy", N(run["chapter"]));
	}

	private static JsonArray Pair(int a, int b)
	{
		return new JsonArray(new JsonNode[2] { a, b });
	}

	private static JsonObject NewRun(GameState s, int chapter, int career, JsonObject previous)
	{
		JsonArray jsonArray = new JsonArray();
		JsonArray jsonArray2 = new JsonArray();
		JsonArray jsonArray3 = new JsonArray();
		SortedDictionary<int, JsonObject> sortedDictionary = new SortedDictionary<int, JsonObject>();
		foreach (KeyValuePair<string, JsonNode> item in Table(s, "MazeGenerate"))
		{
			JsonObject jsonObject = (JsonObject)item.Value;
			if (N(jsonObject["chapter"]) == chapter)
			{
				sortedDictionary.Add(N(jsonObject["level"]), jsonObject);
			}
		}
		int val = Numbers(Row(s, "MazeDeploy", chapter)["mazePointMax"])[0];
		foreach (KeyValuePair<int, JsonObject> item2 in sortedDictionary)
		{
			JsonObject value = item2.Value;
			List<int> list = Numbers(value["type"]);
			List<int> list2 = Numbers(value["weights"]);
			List<int> list3 = Numbers(value["max"]);
			int num = 0;
			foreach (int item3 in list3)
			{
				num += item3;
			}
			int num2 = Math.Min(val, num);
			JsonArray jsonArray4 = new JsonArray();
			JsonArray jsonArray5 = new JsonArray();
			JsonArray jsonArray6 = new JsonArray();
			for (int i = 0; i < num2; i++)
			{
				List<int> list4 = new List<int>();
				List<int> list5 = new List<int>();
				for (int j = 0; j < list.Count; j++)
				{
					if (list3[j] > 0)
					{
						list4.Add(j);
						list5.Add(list2[j]);
					}
				}
				int index = Weighted(list4, list5);
				int num3 = list[index];
				list3[index]--;
				int num4 = Pick(Numbers(value["event_" + num3]));
				bool flag = num3 == 0;
				if (flag)
				{
					JsonObject jsonObject2 = Row(s, "MazeEventType", num4);
					num3 = N(jsonObject2["type"]);
					num4 = Pick(Numbers(jsonObject2["deploy_id"]));
				}
				jsonArray4.Add(new JsonArray());
				jsonArray5.Add(Pair((!flag) ? num3 : 0, (!flag) ? num4 : 0));
				jsonArray6.Add(Pair(num3, num4));
			}
			jsonArray.Add(jsonArray4);
			jsonArray2.Add(jsonArray5);
			jsonArray3.Add(jsonArray6);
		}
		for (int k = 0; k < jsonArray.Count - 1; k++)
		{
			int count = jsonArray[k].AsArray().Count;
			int count2 = jsonArray[k + 1].AsArray().Count;
			for (int l = 0; l < count; l++)
			{
				JsonArray jsonArray7 = (JsonArray)jsonArray[k][l];
				int num5 = ((count == 1) ? (count2 / 2) : ((int)Math.Round((double)l * (double)(count2 - 1) / (double)(count - 1))));
				jsonArray7.Add(num5);
				if (count2 > 1 && RandomNumberGenerator.GetInt32(2) == 1)
				{
					int value2 = num5 + ((num5 + 1 < count2) ? 1 : (-1));
					jsonArray7.Add(value2);
				}
			}
			for (int m = 0; m < count2; m++)
			{
				bool flag2 = false;
				for (int n = 0; n < count; n++)
				{
					foreach (JsonNode item4 in jsonArray[k][n].AsArray())
					{
						if (N(item4) == m)
						{
							flag2 = true;
						}
					}
				}
				if (!flag2)
				{
					int index2 = ((count2 != 1) ? ((int)Math.Round((double)m * (double)(count - 1) / (double)(count2 - 1))) : 0);
					jsonArray[k][index2].AsArray().Add(m);
				}
			}
		}
		JsonObject jsonObject3 = new JsonObject
		{
			["id"] = Id(),
			["chapter"] = chapter,
			["career"] = career,
			["createTime"] = previous?["createTime"]?.DeepClone() ?? JsonValue.Create(Now()),
			["map"] = jsonArray,
			["event"] = jsonArray2,
			["actual"] = jsonArray3,
			["pos"] = null,
			["posHistory"] = new JsonArray(),
			["chapterPassed"] = false,
			["items"] = previous?["items"]?.DeepClone() ?? new JsonArray(),
			["coin"] = previous?["coin"]?.DeepClone() ?? JsonValue.Create(0),
			["strength"] = previous?["strength"]?.DeepClone() ?? JsonValue.Create(0)
		};
		JsonObject jsonObject4 = Row(s, "MazeDeploy", chapter);
		string[] array = S(jsonObject4["initialize"]).Split(';');
		foreach (string text in array)
		{
			string[] array2 = text.Split(',');
			Add(s, jsonObject3, int.Parse(array2[0]), int.Parse(array2[1]));
		}
		return jsonObject3;
	}

	private static JsonObject NativeWeek(GameState s)
	{
		JsonObject jsonObject = (s.info["everyWeekSetting"]?.DeepClone() as JsonObject) ?? new JsonObject();
		JsonObject jsonObject2 = State(s);
		jsonObject["mazeCnt"] = N(jsonObject2?["bosses"]);
		jsonObject["rewardMazeCnt"] = N(jsonObject2?["freeClaims"]);
		jsonObject["mazeReward"] = jsonObject2?["earned"]?.DeepClone() ?? new JsonObject();
		foreach (int item in Numbers(JsonValue.Create("5094;5137;5270")))
		{
			if (jsonObject["mazeReward"]?[item.ToString()] == null)
			{
				jsonObject["mazeReward"][item.ToString()] = 0;
			}
		}
		return jsonObject;
	}

	private static JsonObject NativeMap(GameState s)
	{
		JsonObject jsonObject = (JsonObject)State(s)["run"];
		JsonArray jsonArray = new JsonArray();
		JsonArray jsonArray2 = new JsonArray();
		jsonArray.Add(new JsonObject
		{
			["id"] = 100,
			["count"] = N(jsonObject["coin"])
		});
		jsonArray.Add(new JsonObject
		{
			["id"] = 101,
			["count"] = N(jsonObject["strength"])
		});
		foreach (JsonObject item in (JsonArray)jsonObject["items"])
		{
			if (N(Row(s, "MazeProp", N(item["id"]))["type"]) == 4)
			{
				for (int i = 0; i < N(item["count"]); i++)
				{
					jsonArray2.Add(new JsonObject
					{
						["id"] = N(item["id"]),
						["time"] = N(item["time"])
					});
				}
			}
			else
			{
				jsonArray.Add(new JsonObject
				{
					["id"] = N(item["id"]),
					["count"] = N(item["count"])
				});
			}
		}
		return new JsonObject
		{
			["career"] = N(jsonObject["career"]),
			["map"] = jsonObject["map"].DeepClone(),
			["event"] = jsonObject["event"].DeepClone(),
			["createTime"] = L(jsonObject["createTime"]),
			["serverTime"] = Now(),
			["chapter"] = N(jsonObject["chapter"]),
			["chapterPassed"] = B(jsonObject["chapterPassed"]),
			["pos"] = jsonObject["pos"]?.DeepClone(),
			["status"] = N(jsonObject["pos"]?["status"]),
			["posHistory"] = jsonObject["posHistory"].DeepClone(),
			["mazeItem"] = jsonArray,
			["mazeBuff"] = jsonArray2
		};
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = State(s);
		JsonObject jsonObject2 = (JsonObject)jsonObject["run"];
		JsonObject jsonObject3 = new JsonObject();
		jsonObject3["code"] = 200;
		jsonObject3["data"] = NativeMap(s);
		jsonObject3["pos"] = jsonObject2["pos"]?.DeepClone();
		jsonObject3["chapterPassed"] = B(jsonObject2["chapterPassed"]);
		jsonObject3["everyWeekSetting"] = NativeWeek(s);
		jsonObject3["ticket"] = (int)s.GetMoney("ticket");
		jsonObject3["give"] = new JsonArray();
		jsonObject3["consume"] = new JsonArray();
		jsonObject3["localStarMaze"] = new JsonObject
		{
			["record"] = S(Record(s)["_id"]),
			["owner"] = Owner(s),
			["config"] = "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98",
			["token"] = S(jsonObject["token"]),
			["week"] = S(jsonObject["week"]),
			["revision"] = N(jsonObject["revision"]),
			["runId"] = S(jsonObject2["id"]),
			["coin"] = N(jsonObject2["coin"]),
			["strength"] = N(jsonObject2["strength"]),
			["chapter"] = N(jsonObject2["chapter"]),
			["chapterPassed"] = B(jsonObject2["chapterPassed"]),
			["pos"] = jsonObject2["pos"]?.DeepClone(),
			["items"] = jsonObject2["items"].DeepClone(),
			["unavailableRewards"] = Rules(s)["unavailableRewards"].DeepClone(),
			["battle"] = jsonObject2["battle"]?.DeepClone()
		};
		return jsonObject3;
	}

	private static bool Identity(GameState s, JsonObject q)
	{
		return q != null && S(q["localRecord"]) == S(Record(s)?["_id"]);
	}

	private static string Stamp(GameState s, JsonObject q)
	{
		JsonObject jsonObject = State(s);
		return (!Identity(s, q) || jsonObject == null || S(q?["localOwner"]) != Owner(s) || S(q["localConfig"]) != "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98" || S(q["localToken"]) != S(jsonObject["token"]) || S(q["localWeek"]) != Week() || S(q["localRun"]) != S(jsonObject["run"]?["id"]) || !Nonce(S(q["localRequest"]))) ? "星斗记录已变化，请关闭后重开；本次未扣费" : null;
	}

	private static string Parameter(JsonObject q)
	{
		JsonArray jsonArray = new JsonArray();
		string[] array = new string[10] { "x", "y", "index", "rewardId", "itemId", "win", "time", "localBattle", "localLevel", "localRun" };
		foreach (string propertyName in array)
		{
			jsonArray.Add(q?[propertyName]?.DeepClone());
		}
		return jsonArray.ToJsonString();
	}

	private static JsonObject Replay(GameState s, JsonObject q, string op)
	{
		if (!Identity(s, q) || S(q?["localOwner"]) != Owner(s) || S(q?["localConfig"]) != "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98" || !Nonce(S(q?["localRequest"])))
		{
			return null;
		}
		if (!(State(s)?["receipt"] is JsonObject jsonObject) || S(jsonObject["nonce"]) != S(q["localRequest"]))
		{
			return null;
		}
		if (S(jsonObject["op"]) != op || S(jsonObject["parameter"]) != Parameter(q))
		{
			return Error("星斗请求凭据不能用于不同操作");
		}
		JsonObject jsonObject2 = Snapshot(s);
		foreach (KeyValuePair<string, JsonNode> item in jsonObject["extra"].AsObject())
		{
			jsonObject2[item.Key] = item.Value?.DeepClone();
		}
		jsonObject2["replayed"] = true;
		return jsonObject2;
	}

	private static JsonObject ReplayFinish(GameState s, JsonObject q)
	{
		if (!Identity(s, q) || S(q?["localOwner"]) != Owner(s) || S(q?["localConfig"]) != "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98" || !Nonce(S(q?["localRequest"])))
		{
			return null;
		}
		JsonObject jsonObject = State(s)?["run"] as JsonObject;
		if (!(jsonObject?["battle"] is JsonObject jsonObject2) || S(q["localRun"]) != S(jsonObject["id"]) || S(q["localBattle"]) != S(jsonObject2["id"]) || N(q["localLevel"]) != N(jsonObject2["level"]) || S(jsonObject2["finishNonce"]) != S(q["localRequest"]) || (S(jsonObject2["status"]) != "won" && S(jsonObject2["status"]) != "lost"))
		{
			return null;
		}
		if (S(jsonObject2["finishParameter"]) != Parameter(q))
		{
			return Error("本场结算凭据不能改写结果");
		}
		JsonObject jsonObject3 = Snapshot(s);
		jsonObject3["replayed"] = true;
		jsonObject3["win"] = S(jsonObject2["status"]) == "won";
		jsonObject3["localMazeGifts"] = jsonObject2["displayGive"]?.DeepClone() ?? new JsonArray();
		jsonObject3["localMazeConsume"] = jsonObject2["displayConsume"]?.DeepClone() ?? new JsonArray();
		return jsonObject3;
	}

	private static JsonObject Seal(GameState s, JsonObject q, string op, JsonObject extra)
	{
		JsonObject jsonObject = State(s);
		ValidateRun(s, (JsonObject)jsonObject["run"]);
		Rotate(jsonObject);
		jsonObject["receipt"] = new JsonObject
		{
			["nonce"] = S(q["localRequest"]),
			["op"] = op,
			["parameter"] = Parameter(q),
			["extra"] = extra.DeepClone()
		};
		s.info["everyWeekSetting"] = NativeWeek(s);
		s.Save();
		JsonObject jsonObject2 = Snapshot(s);
		foreach (KeyValuePair<string, JsonNode> item in extra)
		{
			jsonObject2[item.Key] = item.Value?.DeepClone();
		}
		return jsonObject2;
	}

	private static JsonObject Query(GameState s, JsonObject q)
	{
		if (!Identity(s, q))
		{
			return Error("当前存档已变化，请重开星斗幻境");
		}
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Ensure(s);
		JsonObject jsonObject2 = (JsonObject)jsonObject["run"];
		if (jsonObject2["battle"] is JsonObject jsonObject3 && S(jsonObject3["status"]) == "active" && S(q["localLiveBattle"]) != S(jsonObject3["id"]))
		{
			SpendBuffs(s, jsonObject2);
			jsonObject3["status"] = "interrupted";
			Rotate(jsonObject);
		}
		s.info["everyWeekSetting"] = NativeWeek(s);
		s.Save();
		return Snapshot(s);
	}

	private static JsonObject Current(JsonObject run)
	{
		JsonNode jsonNode = run["pos"];
		return (jsonNode == null) ? null : new JsonObject
		{
			["type"] = run["actual"][N(jsonNode["x"])][N(jsonNode["y"])][0]?.DeepClone(),
			["id"] = run["actual"][N(jsonNode["x"])][N(jsonNode["y"])][1]?.DeepClone()
		};
	}

	private static int Amount(JsonObject run, int id)
	{
		int num = 0;
		foreach (JsonObject item in run["items"].AsArray())
		{
			if (N(item["id"]) == id)
			{
				num = checked(num + N(item["count"]));
			}
		}
		return num;
	}

	private static void Currency(JsonObject run, int id, int count)
	{
		string propertyName = id switch
		{
			101 => "strength", 
			100 => "coin", 
			_ => throw new InvalidOperationException("Maze currency id"), 
		};
		long num = (long)N(run[propertyName]) + (long)count;
		if (num > int.MaxValue)
		{
			throw new InvalidOperationException("Maze currency overflow");
		}
		run[propertyName] = (int)Math.Max(0L, num);
	}

	private static JsonObject Gift(int id, int n)
	{
		return new JsonObject
		{
			["type"] = "mazeProp",
			["subType"] = id,
			["count"] = n
		};
	}

	private static JsonArray Add(GameState s, JsonObject run, int id, int count)
	{
		JsonArray jsonArray = new JsonArray();
		if (count <= 0)
		{
			throw new InvalidOperationException("Maze grant count");
		}
		JsonObject jsonObject = Row(s, "MazeProp", id) ?? throw new InvalidOperationException("Missing maze prop");
		if (!Supported(s, id))
		{
			throw new InvalidOperationException("Maze prop effect unavailable: " + id);
		}
		if (id == 100 || id == 101)
		{
			Currency(run, id, count);
			jsonArray.Add(Gift(id, count));
			return jsonArray;
		}
		if (N(jsonObject["career"]) > 0 && N(jsonObject["career"]) != N(run["career"]))
		{
			throw new InvalidOperationException("Wrong career maze reward");
		}
		int num;
		int num2;
		checked
		{
			if (N(jsonObject["type"]) == 5 && S(jsonObject["effect"]) == "MazeProp")
			{
				Currency(run, N(jsonObject["dataType"]), N(jsonObject["number"]) * count);
				jsonArray.Add(Gift(id, count));
				return jsonArray;
			}
			num = Amount(run, id);
			num2 = N(jsonObject["lvMax"]);
			if (num2 > 0 && (num >= num2 || (id == 20083 && num > 0)))
			{
				List<int> list = Numbers(Deploy(s, run)["exchangeMoney"]);
				Currency(run, list[0], list[1] * count);
				jsonArray.Add(Gift(list[0], list[1] * count));
				return jsonArray;
			}
			if (S(jsonObject["effect"]) == "Revive")
			{
				count *= N(jsonObject["number"]);
			}
		}
		if (num2 > 0 && num + count > num2)
		{
			throw new InvalidOperationException("Maze prop level overflow");
		}
		JsonArray jsonArray2 = run["items"].AsArray();
		if (N(jsonObject["type"]) == 4)
		{
			for (int i = 0; i < count; i++)
			{
				jsonArray2.Add(new JsonObject
				{
					["id"] = id,
					["count"] = 1,
					["time"] = N(jsonObject["time"])
				});
			}
		}
		else
		{
			JsonObject jsonObject2 = null;
			foreach (JsonObject item in jsonArray2)
			{
				if (N(item["id"]) == id)
				{
					jsonObject2 = item;
				}
			}
			if (jsonObject2 == null)
			{
				jsonArray2.Add(new JsonObject
				{
					["id"] = id,
					["count"] = count,
					["time"] = 0
				});
			}
			else
			{
				jsonObject2["count"] = checked(num + count);
			}
		}
		jsonArray.Add(Gift(id, count));
		return jsonArray;
	}

	private static void SpendBuffs(GameState s, JsonObject run)
	{
		JsonArray jsonArray = run["items"].AsArray();
		for (int num = jsonArray.Count - 1; num >= 0; num--)
		{
			if (N(Row(s, "MazeProp", N(jsonArray[num]["id"]))["type"]) == 4)
			{
				int num2 = N(jsonArray[num]["time"]) - 1;
				if (num2 <= 0)
				{
					jsonArray.RemoveAt(num);
				}
				else
				{
					jsonArray[num]["time"] = num2;
				}
			}
		}
	}

	private static bool Supported(GameState s, int id)
	{
		return Rules(s)["unavailable"]?[id.ToString()] == null;
	}

	private static JsonArray Offers(GameState s, JsonObject run, int id)
	{
		JsonObject jsonObject = Row(s, "MazeReward", id) ?? throw new InvalidOperationException("Missing maze reward");
		List<int> list = Numbers(jsonObject["public_reward"]);
		List<int> list2 = Numbers(jsonObject["appear"]);
		List<int> list3 = Numbers(jsonObject["max"]);
		for (int num = list.Count - 1; num >= 0; num--)
		{
			if (!Supported(s, list[num]))
			{
				list.RemoveAt(num);
				list2.RemoveAt(num);
			}
		}
		JsonArray jsonArray = new JsonArray();
		for (int i = 0; i < list3[0]; i++)
		{
			if (list.Count <= 0)
			{
				break;
			}
			int num2 = Weighted(list, list2);
			int index = list.IndexOf(num2);
			jsonArray.Add(Gift(num2, 1));
			list.RemoveAt(index);
			list2.RemoveAt(index);
		}
		list = Numbers(jsonObject["career_" + N(run["career"])]);
		for (int num3 = list.Count - 1; num3 >= 0; num3--)
		{
			if (!Supported(s, list[num3]))
			{
				list.RemoveAt(num3);
			}
		}
		for (int j = 0; j < list3[1]; j++)
		{
			int num4 = Pick(list);
			list.Remove(num4);
			jsonArray.Add(Gift(num4, 1));
		}
		return jsonArray;
	}

	private static JsonArray AutoReward(GameState s, JsonObject run, int id)
	{
		JsonObject jsonObject = Row(s, "MazeReward", id);
		JsonArray jsonArray = new JsonArray();
		List<int> list = Numbers(jsonObject["must"]);
		if (list.Count == 2)
		{
			foreach (JsonNode item in Add(s, run, list[0], list[1]))
			{
				jsonArray.Add(item?.DeepClone());
			}
		}
		JsonArray jsonArray2 = Offers(s, run, id);
		foreach (JsonObject item2 in jsonArray2)
		{
			foreach (JsonNode item3 in Add(s, run, N(item2["subType"]), N(item2["count"])))
			{
				jsonArray.Add(item3?.DeepClone());
			}
		}
		return jsonArray;
	}

	private static JsonArray Shop(GameState s, JsonObject run, int id)
	{
		JsonObject jsonObject = Row(s, "MazeShop", id);
		List<int> list = Numbers(jsonObject["max"]);
		List<int> list2 = new List<int>();
		for (int i = 1; i <= 6; i++)
		{
			List<int> list3 = Numbers(jsonObject["public_" + i]);
			for (int num = list3.Count - 1; num >= 0; num--)
			{
				if (!Supported(s, N(Row(s, "MazeGoods", list3[num])["deploy_id"])))
				{
					list3.RemoveAt(num);
				}
			}
			list2.Add(Pick(list3));
		}
		JsonArray jsonArray = new JsonArray();
		for (int j = 0; j < list[0]; j++)
		{
			int num2 = Pick(list2);
			list2.Remove(num2);
			jsonArray.Add(new JsonObject
			{
				["id"] = num2,
				["count"] = 0
			});
		}
		list2 = Numbers(jsonObject["career_" + N(run["career"])]);
		for (int num3 = list2.Count - 1; num3 >= 0; num3--)
		{
			if (!Supported(s, N(Row(s, "MazeGoods", list2[num3])["deploy_id"])))
			{
				list2.RemoveAt(num3);
			}
		}
		for (int k = 0; k < list[1]; k++)
		{
			int num4 = Pick(list2);
			list2.Remove(num4);
			jsonArray.Add(new JsonObject
			{
				["id"] = num4,
				["count"] = 0
			});
		}
		if (jsonArray.Count != 6)
		{
			throw new InvalidOperationException("Native shop requires six slots");
		}
		return jsonArray;
	}

	private static JsonObject Move(GameState s, JsonObject q, JsonObject run)
	{
		int num = N(q["x"], -1);
		int num2 = N(q["y"], -1);
		JsonArray jsonArray = run["map"].AsArray();
		if (num < 0 || num >= jsonArray.Count || num2 < 0 || num2 >= jsonArray[num].AsArray().Count)
		{
			return Error("无效星斗节点");
		}
		JsonObject jsonObject = run["pos"] as JsonObject;
		bool flag = jsonObject != null && N(jsonObject["x"]) == num && N(jsonObject["y"]) == num2;
		JsonObject jsonObject2 = Current(run);
		if (run["battle"] is JsonObject jsonObject3 && S(jsonObject3["status"]) == "active")
		{
			return Error("当前星斗战斗尚未结束");
		}
		if (!flag)
		{
			if (jsonObject == null)
			{
				if (num != 0)
				{
					return Error("请从首列节点开始探索");
				}
			}
			else
			{
				if (!B(jsonObject["status"]) || num != N(jsonObject["x"]) + 1)
				{
					return Error("请先完成当前节点");
				}
				bool flag2 = false;
				foreach (JsonNode item in jsonArray[N(jsonObject["x"])][N(jsonObject["y"])].AsArray())
				{
					if (N(item) == num2)
					{
						flag2 = true;
					}
				}
				if (!flag2)
				{
					return Error("该节点与当前路线不相连");
				}
			}
			List<int> list = Numbers(Deploy(s, run)["depleteSupply"]);
			if (list.Count != 2 || list[0] != 101 || N(run["strength"]) < list[1])
			{
				return Error("探索体力不足");
			}
			Currency(run, 101, -list[1]);
			jsonObject = (JsonObject)(run["pos"] = new JsonObject
			{
				["x"] = num,
				["y"] = num2,
				["status"] = 0
			});
			run["posHistory"].AsArray().Add(Pair(num, num2));
			run.Remove("offers");
			run.Remove("shop");
			run.Remove("battle");
			JsonNode jsonNode2 = run["actual"][num][num2];
			run["event"][num][num2] = jsonNode2.DeepClone();
			int num3 = N(jsonNode2[0]);
			int num4 = N(jsonNode2[1]);
			switch (num3)
			{
			case 301:
				run["shop"] = Shop(s, run, num4);
				jsonObject["status"] = 1;
				break;
			case 501:
				run["offers"] = Offers(s, run, num4);
				if (run["offers"].AsArray().Count == 0)
				{
					jsonObject["status"] = 1;
				}
				break;
			case 401:
			{
				JsonArray value = AutoReward(s, run, num4);
				jsonObject["status"] = 1;
				jsonObject["event"] = 401;
				return Seal(s, q, "goto", new JsonObject
				{
					["event"] = 401,
					["param"] = num4,
					["localMazeGifts"] = value
				});
			}
			}
		}
		JsonObject jsonObject4 = Current(run);
		int num5 = N(jsonObject4["type"]);
		if (flag && N(jsonObject["status"]) == 1 && num5 != 301)
		{
			return Error("当前节点已完成，请选择相连的下一节点");
		}
		if (run["offers"] is JsonArray { Count: >0 } && N(jsonObject["status"]) == 0)
		{
			num5 = 500;
		}
		jsonObject["event"] = num5;
		return Seal(s, q, "goto", new JsonObject
		{
			["event"] = num5,
			["param"] = N(jsonObject4["id"])
		});
	}

	private static JsonObject RealGift(GameState s, int id, int count)
	{
		JsonObject jsonObject = Row(s, "Prop", id);
		if (jsonObject == null || count <= 0 || S(jsonObject["type"]) != "item")
		{
			throw new InvalidOperationException("Maze weekly reward schema");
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
		Dictionary<int, long> dictionary = (Dictionary<int, long>)AchievementHandlerContract.Quantities(s.info);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		foreach (JsonObject gift in gifts)
		{
			int key = N(gift["subType"]);
			dictionary2.TryGetValue(key, out var value);
			if (value < 0 || value + N(gift["count"]) > int.MaxValue)
			{
				return "道具数量已达上限，奖励资格已保留";
			}
			dictionary2[key] = value + N(gift["count"]);
		}
		return AchievementHandlerContract.Capacity(s.info, Table(s, "Prop"), dictionary, dictionary2) as string;
	}

	private static void Grant(GameState s, JsonArray gifts)
	{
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

	private static void Debit(GameState s, int cost)
	{
		int num = (int)s.GetMoney("ticket");
		if (cost <= 0 || num < cost)
		{
			throw new InvalidOperationException("Maze insufficient ticket");
		}
		s.SetMoney("ticket", checked(num - cost));
		if ((int)s.GetMoney("ticket") != num - cost)
		{
			throw new InvalidOperationException("Maze ticket debit mismatch");
		}
	}

	private static JsonObject Change(GameState s, string op, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		Ensure(s);
		JsonObject jsonObject = Replay(s, q, op);
		if (jsonObject == null && op == "finish")
		{
			jsonObject = ReplayFinish(s, q);
		}
		if (jsonObject != null)
		{
			return jsonObject;
		}
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = State(s);
		JsonObject jsonObject3 = (JsonObject)jsonObject2["run"];
		JsonObject jsonObject4 = Current(jsonObject3);
		JsonObject jsonObject5 = jsonObject3["pos"] as JsonObject;
		JsonObject jsonObject6 = jsonObject3["battle"] as JsonObject;
		JsonObject jsonObject7 = new JsonObject();
		int num = N(jsonObject4?["type"]);
		int num2 = N(q?["index"], -1);
		if (op == "goto")
		{
			return Move(s, q, jsonObject3);
		}
		if (op == "shop" || op == "rewards")
		{
			if (op == "shop" && (num != 301 || !(jsonObject3["shop"] is JsonArray)))
			{
				return Error("当前节点没有商店");
			}
			JsonObject jsonObject8 = Snapshot(s);
			jsonObject8[(op == "shop") ? "shop" : "rewardList"] = ((op == "shop") ? jsonObject3["shop"] : jsonObject3["offers"])?.DeepClone() ?? new JsonArray();
			if (op == "rewards" && S(jsonObject6?["status"]) == "won")
			{
				jsonObject8["give"] = jsonObject6["displayGive"]?.DeepClone() ?? new JsonArray();
				jsonObject8["consume"] = jsonObject6["displayConsume"]?.DeepClone() ?? new JsonArray();
			}
			return jsonObject8;
		}
		if (op == "enter")
		{
			if (num < 201 || num > 203 || jsonObject5 == null || N(jsonObject5["status"]) != 0 || jsonObject3["offers"] is JsonArray { Count: >0 })
			{
				return Error("该节点不能开始战斗");
			}
			if (jsonObject6 != null && S(jsonObject6["status"]) == "active")
			{
				return Error("当前节点战斗已经开始");
			}
			int num3 = N(jsonObject4["id"]);
			if (Row(s, "MazeDungeon", num3) == null)
			{
				return Error("该星斗关卡资源暂不可用");
			}
			jsonObject3["battle"] = new JsonObject
			{
				["id"] = Id(),
				["level"] = num3,
				["x"] = N(jsonObject5["x"]),
				["y"] = N(jsonObject5["y"]),
				["status"] = "active",
				["process"] = Process,
				["startedAt"] = Now()
			};
		}
		else if (op == "finish" || op == "leave")
		{
			if (jsonObject6 == null || S(q["localBattle"]) != S(jsonObject6["id"]) || N(q["localLevel"]) != N(jsonObject6["level"]))
			{
				return Error("当前战斗记录不匹配，未发放奖励");
			}
			checked
			{
				if (op == "finish")
				{
					if (S(jsonObject6["status"]) != "active" || S(jsonObject6["process"]) != Process || N(q["time"], -1) < 0 || (S(q["win"]) != "true" && S(q["win"]) != "false"))
					{
						return Error("本场星斗结果已处理或已中断");
					}
					jsonObject6["finishNonce"] = S(q["localRequest"]);
					jsonObject6["finishParameter"] = Parameter(q);
					jsonObject6["status"] = (B(q["win"]) ? "won" : "lost");
					SpendBuffs(s, jsonObject3);
					if (B(q["win"]))
					{
						JsonObject jsonObject9 = Row(s, "MazeDungeon", N(jsonObject6["level"]));
						List<int> list = Numbers(jsonObject9["rewardRnd"]);
						int @int = RandomNumberGenerator.GetInt32(list[0], list[1] + 1);
						jsonObject7["localMazeGifts"] = Add(s, jsonObject3, N(jsonObject9["rewardId"]), @int);
						jsonObject6["displayGive"] = jsonObject7["localMazeGifts"].DeepClone();
						List<int> list2 = Numbers(Deploy(s, jsonObject3)["depleteSupply"]);
						jsonObject6["displayConsume"] = new JsonArray(Gift(list2[0], list2[1]));
						jsonObject7["localMazeConsume"] = jsonObject6["displayConsume"].DeepClone();
						jsonObject3["offers"] = Offers(s, jsonObject3, N(jsonObject9["rewardInteract"]));
						jsonObject5["status"] = ((jsonObject3["offers"].AsArray().Count <= 0) ? 1 : 0);
						jsonObject5["event"] = 500;
						if (N(jsonObject9["isEnd"]) == 1)
						{
							jsonObject3["chapterPassed"] = true;
							int num4 = N(jsonObject9["mazeEndReward"]);
							if (num4 != 5094 && num4 != 5137 && num4 != 5270)
							{
								throw new InvalidOperationException("Maze boss reward id");
							}
							jsonObject2["bosses"] = N(jsonObject2["bosses"]) + 1;
							jsonObject2["earned"][num4.ToString()] = N(jsonObject2["earned"]?[num4.ToString()]) + 1;
						}
					}
				}
				else if (S(jsonObject6["status"]) == "active")
				{
					SpendBuffs(s, jsonObject3);
					jsonObject6["status"] = "abandoned";
				}
				jsonObject7["win"] = S(jsonObject6["status"]) == "won";
			}
		}
		else
		{
			switch (op)
			{
			case "event":
			{
				JsonObject jsonObject16 = ((num == 101) ? Row(s, "MazeEvent", N(jsonObject4["id"])) : null);
				if (jsonObject16 == null || N(jsonObject5["status"]) != 0 || num2 < 1 || num2 > N(jsonObject16["textNum"]))
				{
					return Error("事件选项无效或已处理");
				}
				int num13 = N(jsonObject16["reward_" + num2]);
				if (Rules(s)["unavailableRewards"]?[num13.ToString()] != null)
				{
					return Error(S(Rules(s)["unavailableRewards"][num13.ToString()]));
				}
				if (num13 > 0)
				{
					jsonObject7["localMazeGifts"] = AutoReward(s, jsonObject3, num13);
				}
				jsonObject5["status"] = 1;
				jsonObject5["event"] = 101;
				break;
			}
			case "choose":
			{
				JsonArray jsonArray5 = jsonObject3["offers"] as JsonArray;
				if (jsonObject5 == null || N(jsonObject5["status"]) != 0 || jsonArray5 == null || num2 < 0 || num2 >= jsonArray5.Count)
				{
					return Error("秘宝选项已处理或无效");
				}
				jsonObject7["localMazeGifts"] = Add(s, jsonObject3, N(jsonArray5[num2]["subType"]), N(jsonArray5[num2]["count"]));
				jsonObject3.Remove("offers");
				jsonObject5["status"] = 1;
				jsonObject5["event"] = num;
				break;
			}
			case "buy":
			{
				JsonArray jsonArray4 = jsonObject3["shop"] as JsonArray;
				if (num != 301 || jsonArray4 == null || num2 < 0 || num2 >= jsonArray4.Count)
				{
					return Error("当前商店商品无效");
				}
				JsonObject jsonObject14 = (JsonObject)jsonArray4[num2];
				JsonObject jsonObject15 = Row(s, "MazeGoods", N(jsonObject14["id"]));
				int num11 = N(jsonObject15["max"]);
				int num12 = N(jsonObject15["price"]);
				if (num11 == 0 || (num11 > 0 && N(jsonObject14["count"]) >= num11))
				{
					return Error("该商品已售罄");
				}
				if (N(jsonObject15["consume"]) != 100 || num12 <= 0 || N(jsonObject3["coin"]) < num12)
				{
					return Error("星币不足，未购买");
				}
				Currency(jsonObject3, 100, -num12);
				jsonObject7["localMazeGifts"] = Add(s, jsonObject3, N(jsonObject15["deploy_id"]), 1);
				jsonObject14["count"] = checked(N(jsonObject14["count"]) + 1);
				jsonObject7["shop"] = jsonArray4.DeepClone();
				break;
			}
			case "reset":
			{
				if (jsonObject6 != null && S(jsonObject6["status"]) == "active")
				{
					return Error("战斗中不能重置星斗幻境");
				}
				if (Now() < L(jsonObject3["createTime"]) + (long)N(Deploy(s, jsonObject3)["resetTime"]) * 1000L)
				{
					return Error("星斗重置冷却尚未结束");
				}
				int career = (q.ContainsKey("index") ? Career(s, num2) : N(jsonObject3["career"]));
				jsonObject2["run"] = NewRun(s, 1, career, null);
				break;
			}
			case "next":
				if (!B(jsonObject3["chapterPassed"]) || N(jsonObject3["chapter"]) >= N(Rules(s)["chapterMax"]) || jsonObject5 == null || N(jsonObject5["status"]) != 1 || jsonObject3["offers"] is JsonArray { Count: >0 })
				{
					return Error("请先击败本层首领并领取节点秘宝");
				}
				jsonObject2["run"] = NewRun(s, N(jsonObject3["chapter"]) + 1, N(jsonObject3["career"]), jsonObject3);
				break;
			default:
				if (!(op == "paid"))
				{
					if (op == "revive")
					{
						int num5 = N(q["itemId"]);
						JsonObject jsonObject10 = Row(s, "MazeProp", num5);
						if (jsonObject6 == null || S(jsonObject6["status"]) != "active" || S(q["localBattle"]) != S(jsonObject6["id"]) || N(q["localLevel"]) != N(jsonObject6["level"]) || S(jsonObject6["process"]) != Process || jsonObject10 == null || S(jsonObject10["effect"]) != "Revive" || N(jsonObject10["career"]) != N(jsonObject3["career"]) || Amount(jsonObject3, num5) < 1)
						{
							return Error("当前战斗无可用复活秘宝");
						}
						JsonArray jsonArray2 = jsonObject3["items"].AsArray();
						for (int num6 = jsonArray2.Count - 1; num6 >= 0; num6--)
						{
							if (N(jsonArray2[num6]["id"]) == num5)
							{
								int num7 = N(jsonArray2[num6]["count"]) - 1;
								if (num7 == 0)
								{
									jsonArray2.RemoveAt(num6);
								}
								else
								{
									jsonArray2[num6]["count"] = num7;
								}
								break;
							}
						}
					}
					else
					{
						if (!(op == "strength"))
						{
							return Error("不支持的星斗操作");
						}
						JsonObject jsonObject11 = Row(s, "Shop", 99001);
						int num8 = N(jsonObject11["consume_count"]);
						if ((int)s.GetMoney("ticket") < num8)
						{
							return Error("点券不足，未扣款");
						}
						jsonObject7["localMazeGifts"] = Add(s, jsonObject3, N(jsonObject11["sell_subType"]), N(jsonObject11["sell_count"]));
						Debit(s, num8);
					}
					break;
				}
				goto case "free";
			case "free":
			{
				int num9 = N(q["rewardId"]);
				if ((num9 != 5094 && num9 != 5137 && num9 != 5270) || N(jsonObject2["earned"]?[num9.ToString()]) <= 0)
				{
					return Error("没有本档已击败首领的奖励资格");
				}
				if (op == "free" && N(jsonObject2["freeClaims"]) >= N(Deploy(s, jsonObject3)["RewardMax"]))
				{
					return Error("本周免费开启次数已用完");
				}
				if (op == "paid" && N(jsonObject2["freeClaims"]) < N(Deploy(s, jsonObject3)["RewardMax"]))
				{
					return Error("请先使用本周免费开启次数");
				}
				int num10 = ((op == "paid") ? Numbers(Deploy(s, jsonObject3)["rewardTicket"])[num9 switch
				{
					5137 => 1, 
					5094 => 0, 
					_ => 2, 
				}] : 0);
				if (num10 > 0 && (int)s.GetMoney("ticket") < num10)
				{
					return Error("点券不足，未扣款");
				}
				JsonObject jsonObject12 = Row(s, "Reward", num9);
				List<int> list3 = Numbers(jsonObject12["subType"]);
				List<int> list4 = Numbers(jsonObject12["count"]);
				JsonArray jsonArray3 = new JsonArray();
				for (int i = 0; i < list3.Count; i++)
				{
					jsonArray3.Add(RealGift(s, list3[i], list4[i]));
				}
				text = Preflight(s, jsonArray3);
				if (text != null)
				{
					return Error(text);
				}
				Grant(s, jsonArray3);
				if (num10 > 0)
				{
					Debit(s, num10);
				}
				else
				{
					jsonObject2["freeClaims"] = checked(N(jsonObject2["freeClaims"]) + 1);
				}
				jsonObject2["earned"][num9.ToString()] = N(jsonObject2["earned"][num9.ToString()]) - 1;
				jsonObject7["localGifts"] = jsonArray3;
				JsonObject jsonObject13 = (JsonObject)RecordHandlerContract.Snapshot(s);
				jsonObject7["bag"] = jsonObject13["bag"].DeepClone();
				jsonObject7["localBagCapacity"] = jsonObject13["localBagCapacity"].DeepClone();
				break;
			}
			}
		}
		return Seal(s, q, op, jsonObject7);
	}

	internal static JsonObject Entry(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.BuildClientEntryInfoBeforeLocalStarMaze();
		if (!ConfigFiles.Exists(System.IO.Path.Combine(s.featureConfigRoot, "LocalStarMazeRules.json")))
			return jsonObject;
		if (Owner(s) != "" && s.info["__localStarMazeV1"] != null)
		{
			try
			{
				jsonObject["everyWeekSetting"] = NativeWeek(s);
			}
			catch
			{
			}
		}
		return jsonObject;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		if (route == "scene.localStarMazeHandler.info")
		{
			return Query(s, q);
		}
		if (route.StartsWith("scene.localStarMazeHandler.", StringComparison.Ordinal))
		{
			return Change(s, route.Substring("scene.localStarMazeHandler.".Length), q);
		}
		if (route.StartsWith("scene.mazeHandler.", StringComparison.Ordinal) || (route == "scene.shopHandler.buy" && N(q?["shopId"], N(q?["id"])) == 99001))
		{
			return Error("请从本地星斗幻境入口操作，旧接口暂不接受交易");
		}
		return (JsonObject)s.HandleCoreBeforeLocalStarMaze(route, q);
	}
}
