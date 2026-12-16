using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Security.Cryptography;
using System.Text.Json.Nodes;

internal static class ThreeHitHandlerContract
{

	private const string Key = "__localThreeHit";

	private static object Mall(GameState s, string n, object[] args)
	{
		return s.GetType().Assembly.GetType("FullMallContract").GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, args);
	}

	private static bool Story(GameState s)
	{
		return (bool)s.GetType().Assembly.GetType("StoryPrototype").GetMethod("IsStory", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { s });
	}

	private static JsonObject O(JsonNode n)
	{
		return n as JsonObject;
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : fallback;
	}

	private static long L(JsonNode n)
	{
		long result;
		return long.TryParse(S(n), out result) ? result : 0;
	}

	private static string K(int n)
	{
		return n.ToString(CultureInfo.InvariantCulture);
	}

	private static string Day(long now)
	{
		return DateTimeOffset.FromUnixTimeMilliseconds(now).ToOffset(TimeSpan.FromHours(8.0)).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static string Token()
	{
		return Guid.NewGuid().ToString("N");
	}

	private static JsonObject Error(string message)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = message,
			["msg"] = message
		};
	}

	private static JsonObject Rules(GameState s)
	{
		string path = (string)s.featureConfigRoot;
		string text = Path.Combine(path, "LocalThreeHitRules.json");
		string text2 = Path.Combine(path, "game-config", "LocalThreeHitRules.json");
		if (!File.Exists(text) && File.Exists(text2))
		{
			text = text2;
		}
		JsonObject jsonObject = JsonNode.Parse((string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })).AsObject();
		if (N(jsonObject["version"]) != 1 || S(jsonObject["boardRule"]) != "orthogonal-triples-bottom-left-horizontal-first" || S(jsonObject["scoreRule"]) != "final-board-energy")
		{
			throw new InvalidDataException("Invalid three-hit rules");
		}
		JsonNode jsonNode = jsonObject["helper"];
		if (N(jsonNode?["gridMaxNum"]) != 27 || N(jsonNode?["round"]) != 20 || N(jsonNode?["time"]) != 81 || N(jsonNode?["challengeNum"]) != 1 || N(jsonNode?["challengeTicket"]) != 200 || N(jsonNode?["bossHpMax"]) != 8100)
		{
			throw new InvalidDataException("Unexpected three-hit configuration");
		}
		return jsonObject;
	}

	private static bool Active(GameState s)
	{
		JsonObject jsonObject = (JsonObject)s.user;
		int num = N(jsonObject["__activeSlot"], -1);
		return jsonObject["records"] is JsonArray jsonArray && num >= 0 && num < jsonArray.Count && N(jsonArray[num]?["status"]) != 0 && O(s.info["p1"]) != null;
	}

	private static string Gate(GameState s, JsonObject rules)
	{
		if (!Active(s))
		{
			return "请先进入有效存档";
		}
		JsonObject jsonObject = s.info;
		JsonNode jsonNode = rules["functionOpen"];
		if (Math.Max(N(jsonObject["p1"]?["level"]), N(jsonObject["p2"]?["level"])) < N(jsonNode?["level"]))
		{
			return "角色达到20级后可挑战三打白骨精";
		}
		bool flag = !Story(s);
		if (jsonObject["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == 1 && N(item?["passNum"]) > 0)
				{
					flag = true;
				}
			}
		}
		if (!flag)
		{
			return "请先通关碧玉径";
		}
		JsonArray jsonArray2 = (JsonArray)s.BuildClientQuestSnapshot();
		if (jsonArray2 != null)
		{
			foreach (JsonNode item2 in jsonArray2)
			{
				if (N(item2?["id"]) == 1 && N(item2?["status"]) == 3)
				{
					return null;
				}
			}
		}
		return "请先完成并提交前置主线任务";
	}

	private static int[] Numbers(JsonNode n)
	{
		string[] array = S(n).Split(';');
		int[] array2 = new int[array.Length];
		for (int i = 0; i < array2.Length; i++)
		{
			if (!int.TryParse(array[i], out array2[i]) || array2[i] < 0)
			{
				throw new InvalidDataException("Invalid three-hit list");
			}
		}
		return array2;
	}

	private static JsonObject Prepared(GameState s, long now)
	{
		JsonObject jsonObject = O(s.info["__localThreeHit"]);
		if (jsonObject != null)
		{
			if (N(jsonObject["version"]) != 1 || !(jsonObject["reward"] is JsonArray) || S(jsonObject["token"]).Length != 32)
			{
				throw new InvalidDataException("Invalid three-hit state");
			}
			return (JsonObject)jsonObject.DeepClone();
		}
		if (s.info["__localThreeHit"] != null)
		{
			throw new InvalidDataException("Invalid three-hit state");
		}
		JsonObject jsonObject2 = (JsonObject)s.user;
		JsonArray jsonArray = (JsonArray)jsonObject2["records"];
		string text = S(jsonArray[N(jsonObject2["__activeSlot"])]?["_id"]);
		JsonObject jsonObject3 = new JsonObject();
		jsonObject3["version"] = 1;
		jsonObject3["recordId"] = text;
		jsonObject3["revision"] = 0;
		jsonObject3["token"] = Token();
		jsonObject3["day"] = Day(now);
		jsonObject3["count"] = 0;
		jsonObject3["totalHit"] = 0;
		jsonObject3["maxHite"] = 0;
		jsonObject3["reward"] = new JsonArray(new JsonNode[3] { 0, 0, 0 });
		JsonObject jsonObject4 = jsonObject3;
		JsonObject jsonObject5 = O(s.info["eliminateAct"]);
		if (jsonObject5 != null && jsonObject5.Count > 0)
		{
			jsonObject4["legacySnapshot"] = jsonObject5.DeepClone();
			int num = N(jsonObject5["totalHit"]);
			int num2 = N(jsonObject5["maxHite"]);
			if (num >= 0 && num <= 8100)
			{
				jsonObject4["totalHit"] = num;
			}
			if (num2 >= 0 && num2 <= 2160)
			{
				jsonObject4["maxHite"] = num2;
			}
			if (jsonObject5["reward"] is JsonArray { Count: 3 } jsonArray2)
			{
				for (int i = 0; i < 3; i++)
				{
					if (N(jsonArray2[i]) == 1)
					{
						jsonObject4["reward"][i] = 1;
					}
				}
			}
			if (S(jsonObject5["day"]) == Day(now) && N(jsonObject5["count"]) >= 0)
			{
				jsonObject4["count"] = N(jsonObject5["count"]);
			}
		}
		return jsonObject4;
	}

	private static JsonObject Projection(JsonObject state, long now)
	{
		JsonObject jsonObject = O(state["session"]);
		return new JsonObject
		{
			["count"] = ((S(state["day"]) == Day(now)) ? N(state["count"]) : 0),
			["totalHit"] = N(state["totalHit"]),
			["maxHite"] = N(state["maxHite"]),
			["reward"] = state["reward"].DeepClone(),
			["localToken"] = S(state["token"]),
			["localSession"] = S(jsonObject?["id"]),
			["localSeq"] = N(jsonObject?["seq"]),
			["localPending"] = jsonObject != null && N(jsonObject["done"]) == 0,
			["localRecord"] = S(state["recordId"]),
			["localRevision"] = N(state["revision"]),
			["localDay"] = Day(now),
			["localScope"] = "record"
		};
	}

	private static string CheckClock(JsonObject state, long now)
	{
		if (S(state["lastDay"]).Length > 0 && string.CompareOrdinal(Day(now), S(state["lastDay"])) < 0)
		{
			return "系统日期早于本档三打记录，请校准日期，未扣款";
		}
		JsonObject jsonObject = O(state["session"]);
		if (jsonObject != null && N(jsonObject["done"]) == 0 && now < L(jsonObject["startedAt"]))
		{
			return "系统时间早于本轮开始时间，请校准时间";
		}
		return null;
	}

	private static string CheckToken(JsonObject state, JsonObject q)
	{
		return (S(q?["localToken"]) != S(state["token"])) ? "请求已处理或存档已切换，请重新打开三打白骨精" : null;
	}

	private static void Commit(GameState s, JsonObject state, long now)
	{
		state["lastDay"] = Day(now);
		state["revision"] = checked(N(state["revision"]) + 1);
		s.info["__localThreeHit"] = state;
		s.info["eliminateAct"] = Projection(state, now);
		s.Save();
	}

	internal static int GetMoney(GameState s, string type)
	{
		if (type != "gutou")
		{
			return (int)s.GetMoneyBeforeLocalThreeHit(type);
		}
		return Math.Max(0, N(s.info["gutou"], N(s.info["p1"]?["gutou"])));
	}

	internal static void SetMoney(GameState s, string type, int value)
	{
		if (type != "gutou")
		{
			s.SetMoneyBeforeLocalThreeHit(type, value);
			return;
		}
		if (value < 0)
		{
			throw new InvalidDataException("Negative bone currency");
		}
		s.info["gutou"] = value;
	}

	private static JsonObject Coin(string sub, int amount)
	{
		return new JsonObject
		{
			["type"] = "coin",
			["subType"] = sub,
			["count"] = amount
		};
	}

	private static int AwardAmount(JsonObject rules, int reward)
	{
		JsonNode jsonNode = rules["rewards"]?[K(reward)];
		if (S(jsonNode?["type"]) != "coin" || S(jsonNode?["subType"]) != "gutou" || N(jsonNode?["count"]) < 1)
		{
			throw new InvalidDataException("Invalid three-hit reward");
		}
		return N(jsonNode["count"]);
	}

	private static string Capacity(GameState s, int amount)
	{
		return ((long)GetMoney(s, "gutou") + (long)amount > 2000000000) ? "骨头币数量将超过上限，本次未结算，可稍后重试" : null;
	}

	private static void Award(GameState s, int amount, JsonArray give)
	{
		SetMoney(s, "gutou", checked(GetMoney(s, "gutou") + amount));
		give.Add(Coin("gutou", amount));
	}

	private static int At(JsonArray board, int x, int y)
	{
		return N(board[y]?[x], -1);
	}

	private static void Set(JsonArray board, int x, int y, int value)
	{
		((JsonArray)board[y])[x] = value;
	}

	private static JsonObject Energy(JsonObject rules, int id)
	{
		JsonObject jsonObject = O(rules["energy"]?[K(id)]);
		if (jsonObject == null || N(jsonObject["score"]) < 1)
		{
			throw new InvalidDataException("Unknown ball");
		}
		return jsonObject;
	}

	private static void ValidateBoard(JsonArray b, JsonObject rules)
	{
		if (b == null || b.Count != 3)
		{
			throw new InvalidDataException("Invalid board");
		}
		for (int i = 0; i < 3; i++)
		{
			if (!(b[i] is JsonArray) || ((JsonArray)b[i]).Count != 9)
			{
				throw new InvalidDataException("Invalid row");
			}
			for (int j = 0; j < 9; j++)
			{
				Energy(rules, At(b, j, i));
			}
		}
	}

	private static int Score(JsonArray board, JsonObject rules)
	{
		int num = 0;
		for (int i = 0; i < 3; i++)
		{
			for (int j = 0; j < 9; j++)
			{
				num = checked(num + N(Energy(rules, At(board, j, i))["score"]));
			}
		}
		return num;
	}

	private static int Drop(int[] ids)
	{
		return ids[RandomNumberGenerator.GetInt32(ids.Length)];
	}

	private static JsonArray Board(JsonObject rules)
	{
		JsonNode jsonNode = rules["helper"];
		int[] array = Numbers(jsonNode["energyDrop"]);
		int[] array2 = Numbers(jsonNode["initialEnergyNum"]);
		if (array.Length != array2.Length)
		{
			throw new InvalidDataException("Invalid initial board");
		}
		List<int> list = new List<int>();
		for (int i = 0; i < array.Length; i++)
		{
			Energy(rules, array[i]);
			for (int j = 0; j < array2[i]; j++)
			{
				list.Add(array[i]);
			}
		}
		if (list.Count != 27)
		{
			throw new InvalidDataException("Initial board size");
		}
		for (int num = list.Count - 1; num > 0; num--)
		{
			int @int = RandomNumberGenerator.GetInt32(num + 1);
			int value = list[num];
			list[num] = list[@int];
			list[@int] = value;
		}
		JsonArray jsonArray = new JsonArray();
		for (int k = 0; k < 3; k++)
		{
			JsonArray jsonArray2 = new JsonArray();
			for (int l = 0; l < 9; l++)
			{
				jsonArray2.Add(list[k * 9 + l]);
			}
			jsonArray.Add(jsonArray2);
		}
		return jsonArray;
	}

	private static JsonObject Ball(int x, int y, int v)
	{
		return new JsonObject
		{
			["x"] = x,
			["y"] = y,
			["v"] = v
		};
	}

	private static JsonArray Resolve(JsonArray board, JsonObject rules)
	{
		JsonArray jsonArray = new JsonArray();
		int[] ids = Numbers(rules["helper"]["energyDrop"]);
		for (int i = 0; i < 256; i++)
		{
			bool flag = false;
			for (int j = 0; j < 3; j++)
			{
				if (flag)
				{
					break;
				}
				for (int k = 0; k < 9 && !flag; k++)
				{
					int num = At(board, k, j);
					int num2 = N(Energy(rules, num)["advanceTarget"], -1);
					if (num2 < 1)
					{
						continue;
					}
					int num3 = 0;
					int num4 = 0;
					if (k <= 6 && At(board, k + 1, j) == num && At(board, k + 2, j) == num)
					{
						num3 = 1;
					}
					else
					{
						if (j != 0 || At(board, k, 1) != num || At(board, k, 2) != num)
						{
							continue;
						}
						num4 = 1;
					}
					int num5 = Drop(ids);
					int num6 = Drop(ids);
					Set(board, k, j, num2);
					Set(board, k + num3, j + num4, num5);
					Set(board, k + 2 * num3, j + 2 * num4, num6);
					jsonArray.Add(new JsonObject
					{
						["merge"] = new JsonArray(Ball(k, j, num2)),
						["new"] = new JsonArray(Ball(k + num3, j + num4, num5), Ball(k + 2 * num3, j + 2 * num4, num6))
					});
					flag = true;
				}
			}
			if (!flag)
			{
				return jsonArray;
			}
		}
		throw new InvalidDataException("Merge bound exceeded");
	}

	private static JsonObject Response(JsonObject state, JsonObject session, long now, JsonArray log, JsonArray initial = null)
	{
		JsonObject jsonObject = new JsonObject
		{
			["code"] = 200,
			["ballPool"] = (initial ?? ((JsonArray)session["board"])).DeepClone(),
			["score"] = N(session["score"]),
			["step"] = N(session["step"]),
			["costTime"] = (int)Math.Max(0L, Math.Min(81L, (now - L(session["startedAt"])) / 1000)),
			["log"] = log,
			["localStatus"] = Projection(state, now)
		};
		if (N(session["done"]) == 1)
		{
			jsonObject["eliminateAct"] = Projection(state, now);
		}
		return jsonObject;
	}

	private static JsonObject Finish(GameState s, JsonObject state, JsonObject rules, long now, JsonArray log, JsonArray initial = null)
	{
		JsonObject jsonObject = O(state["session"]);
		if (jsonObject == null || N(jsonObject["done"]) != 0)
		{
			return Error("本轮已经结算，不能重复领取");
		}
		int amount = AwardAmount(rules, N(rules["helper"]["challengeRewardId"]));
		string text = Capacity(s, amount);
		if (text != null)
		{
			return Error(text);
		}
		int num = Score((JsonArray)jsonObject["board"], rules);
		jsonObject["score"] = num;
		jsonObject["done"] = 1;
		jsonObject["finishedAt"] = now;
		state["totalHit"] = Math.Min(N(rules["helper"]["bossHpMax"]), checked(N(state["totalHit"]) + num));
		state["maxHite"] = Math.Max(N(state["maxHite"]), num);
		state["token"] = Token();
		JsonArray jsonArray = new JsonArray();
		Award(s, amount, jsonArray);
		Commit(s, state, now);
		JsonObject jsonObject2 = Response(state, jsonObject, now, log, initial);
		jsonObject2["give"] = jsonArray;
		return jsonObject2;
	}

	private static JsonObject Start(GameState s, JsonObject q, JsonObject rules, long now)
	{
		JsonObject jsonObject = Prepared(s, now);
		string text = CheckClock(jsonObject, now) ?? CheckToken(jsonObject, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = O(jsonObject["session"]);
		if (jsonObject2 != null && N(jsonObject2["done"]) == 0)
		{
			ValidateBoard(jsonObject2["board"] as JsonArray, rules);
			if (now >= L(jsonObject2["deadline"]))
			{
				return Finish(s, jsonObject, rules, now, new JsonArray());
			}
			return Response(jsonObject, jsonObject2, now, new JsonArray());
		}
		int num = ((S(jsonObject["day"]) == Day(now)) ? N(jsonObject["count"]) : 0);
		int num2 = ((num >= N(rules["helper"]["challengeNum"])) ? N(rules["helper"]["challengeTicket"]) : 0);
		if (num2 > 0 && N(q?["payConfirmed"]) != 1)
		{
			return Error("免费次数已用完，再挑战需200点券，请重新确认");
		}
		if (num2 > 0 && (int)s.GetMoney("ticket") < num2)
		{
			return Error("点券不足，未开始挑战");
		}
		string text2 = Capacity(s, AwardAmount(rules, N(rules["helper"]["challengeRewardId"])));
		if (text2 != null)
		{
			return Error(text2);
		}
		JsonArray jsonArray = Board(rules);
		JsonArray initial = (JsonArray)jsonArray.DeepClone();
		JsonArray log = Resolve(jsonArray, rules);
		JsonObject session;
		JsonArray jsonArray2;
		checked
		{
			session = (JsonObject)(jsonObject["session"] = new JsonObject
			{
				["id"] = Token(),
				["seq"] = 0,
				["startedAt"] = now,
				["deadline"] = now + 81000,
				["board"] = jsonArray,
				["score"] = Score(jsonArray, rules),
				["step"] = 0,
				["done"] = 0
			});
			jsonObject["day"] = Day(now);
			jsonObject["count"] = num + 1;
			jsonObject["token"] = Token();
			jsonArray2 = new JsonArray();
		}
		if (num2 > 0)
		{
			int num3 = (int)s.GetMoney("ticket") - num2;
			s.SetMoney("ticket", num3);
			if ((int)s.GetMoney("ticket") != num3)
			{
				throw new InvalidDataException("Ticket debit failed");
			}
			jsonArray2.Add(Coin("ticket", num2));
		}
		Commit(s, jsonObject, now);
		JsonObject jsonObject3 = Response(jsonObject, session, now, log, initial);
		jsonObject3["consume"] = jsonArray2;
		return jsonObject3;
	}

	private static JsonObject Move(GameState s, JsonObject q, JsonObject rules, long now)
	{
		JsonObject jsonObject = Prepared(s, now);
		string text = CheckClock(jsonObject, now) ?? CheckToken(jsonObject, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = O(jsonObject["session"]);
		if (jsonObject2 == null || N(jsonObject2["done"]) != 0)
		{
			return Error("没有进行中的三打挑战，或该轮已结算");
		}
		if (S(q?["sessionId"]) != S(jsonObject2["id"]) || N(q?["seq"], -1) != N(jsonObject2["seq"]))
		{
			return Error("棋盘请求已过期或重复，请重新打开小游戏继续本轮");
		}
		JsonArray jsonArray = jsonObject2["board"] as JsonArray;
		ValidateBoard(jsonArray, rules);
		if (now >= L(jsonObject2["deadline"]))
		{
			return Finish(s, jsonObject, rules, now, new JsonArray());
		}
		if (N(q?["timeEnd"]) == 1)
		{
			return Response(jsonObject, jsonObject2, now, new JsonArray());
		}
		int num = N(q?["oldPos"]?["x"], -1);
		int num2 = N(q?["oldPos"]?["y"], -1);
		int num3 = N(q?["newPos"]?["x"], -1);
		int num4 = N(q?["newPos"]?["y"], -1);
		if (num < 0 || num >= 9 || num3 < 0 || num3 >= 9 || num2 < 0 || num2 >= 3 || num4 < 0 || num4 >= 3 || (num == num3 && num2 == num4))
		{
			return Error("请选择棋盘中两个不同的位置");
		}
		if (N(jsonObject2["step"]) >= 20)
		{
			return Finish(s, jsonObject, rules, now, new JsonArray());
		}
		int value = At(jsonArray, num, num2);
		Set(jsonArray, num, num2, At(jsonArray, num3, num4));
		Set(jsonArray, num3, num4, value);
		JsonArray log = Resolve(jsonArray, rules);
		jsonObject2["step"] = N(jsonObject2["step"]) + 1;
		jsonObject2["seq"] = N(jsonObject2["seq"]) + 1;
		jsonObject2["score"] = Score(jsonArray, rules);
		if (N(jsonObject2["step"]) >= 20)
		{
			return Finish(s, jsonObject, rules, now, log);
		}
		Commit(s, jsonObject, now);
		return Response(jsonObject, jsonObject2, now, log);
	}

	private static JsonObject Claim(GameState s, JsonObject q, JsonObject rules, long now)
	{
		JsonObject jsonObject = Prepared(s, now);
		string text = CheckClock(jsonObject, now) ?? CheckToken(jsonObject, q);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject2 = O(jsonObject["session"]);
		if (jsonObject2 != null && N(jsonObject2["done"]) == 0)
		{
			return Error("请先结束当前挑战，再领取阶段奖励");
		}
		int num = N(q?["index"], -1);
		int[] array = Numbers(rules["helper"]["killHp"]);
		int[] array2 = Numbers(rules["helper"]["killRewardId"]);
		if (num < 0 || num >= 3 || array.Length != 3 || array2.Length != 3)
		{
			return Error("阶段奖励编号无效");
		}
		if (N(jsonObject["totalHit"]) < array[num])
		{
			return Error("尚未达到该阶段伤害要求");
		}
		if (N(jsonObject["reward"]?[num]) == 1)
		{
			return Error("本存档已经领取此阶段奖励");
		}
		int amount = AwardAmount(rules, array2[num]);
		text = Capacity(s, amount);
		if (text != null)
		{
			return Error(text);
		}
		jsonObject["reward"][num] = 1;
		jsonObject["token"] = Token();
		JsonArray jsonArray = new JsonArray();
		Award(s, amount, jsonArray);
		Commit(s, jsonObject, now);
		return new JsonObject
		{
			["code"] = 200,
			["give"] = jsonArray,
			["eliminateAct"] = Projection(jsonObject, now),
			["localStatus"] = Projection(jsonObject, now)
		};
	}

	private static JsonObject Rank(GameState s, string route, long now)
	{
		JsonObject jsonObject = Prepared(s, now);
		int num = N(jsonObject["maxHite"]);
		JsonObject jsonObject2;
		if (route == "scene.activityHandler.getMyRankEliminate")
		{
			jsonObject2 = new JsonObject();
			jsonObject2["code"] = 200;
			jsonObject2["result"] = new JsonArray(new JsonNode[2] { 0, num });
			jsonObject2["localScope"] = "record";
			return jsonObject2;
		}
		JsonObject jsonObject3 = O(s.info["p1"]);
		JsonObject jsonObject4 = new JsonObject
		{
			["rank"] = 0,
			["score"] = num,
			["charId"] = N(jsonObject3?["charId"]),
			["name"] = "当前存档",
			["localScope"] = "record"
		};
		jsonObject2 = new JsonObject();
		jsonObject2["code"] = 200;
		jsonObject2["page"] = 1;
		jsonObject2["total"] = 1;
		jsonObject2["rows"] = new JsonArray(jsonObject4.ToJsonString());
		jsonObject2["localScope"] = "record";
		return jsonObject2;
	}

	private static JsonObject Shop(GameState s, JsonObject q, JsonObject rules)
	{
		string text = Gate(s, rules);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q?["shopId"]);
		int num2 = N(q?["count"], -1);
		JsonObject jsonObject = O(rules["shop"]?[K(num)]);
		if (num == 44040 || num == 44041)
		{
			return Error("随机宝石盒尚未接入开启功能，暂不兑换，未扣除骨头");
		}
		if (jsonObject == null || num < 44037 || num > 44045)
		{
			return Error("此骨头商品已经下架，未扣除骨头");
		}
		if (N(jsonObject["type"]) != 44 || S(jsonObject["consume_type"]) != "coin" || S(jsonObject["consume_subType"]) != "gutou" || S(jsonObject["purchaseType"]) != "record" || N(jsonObject["dayPurchaseMaxNum"]) > 0 || N(jsonObject["weekPurchaseMaxNum"]) > 0)
		{
			throw new InvalidDataException("Unexpected bone shop rules");
		}
		JsonObject jsonObject2 = O(s.info["shop"]);
		int num3 = N(jsonObject2?[K(num)]?["buyCount"]);
		int num4 = N(jsonObject["purchaseMaxNum"]);
		if (num3 < 0)
		{
			throw new InvalidDataException("Invalid bone shop count");
		}
		if (num2 < 1 || num2 > 999)
		{
			return Error("兑换数量必须为1至999");
		}
		if (num4 > 0 && (long)num3 + (long)num2 > num4)
		{
			return Error("该商品已达到本存档兑换上限，未扣除骨头");
		}
		JsonObject jsonObject3 = (JsonObject)jsonObject.DeepClone();
		jsonObject3["consume_subType"] = "ticket";
		jsonObject3["purchaseMaxNum"] = -1;
		string text2 = (string)Mall(s, "ValidateRow", new object[4]
		{
			s,
			jsonObject3,
			num2,
			q?["money"]
		});
		if (text2 != null)
		{
			return Error(text2);
		}
		long num5 = (long)N(jsonObject["consume_count"]) * (long)num2;
		if (num5 < 0 || num5 > int.MaxValue)
		{
			return Error("兑换数量过大");
		}
		if (GetMoney(s, "gutou") < num5)
		{
			return Error("骨头不足，未兑换");
		}
		text2 = (string)Mall(s, "ValidateCapacity", new object[3]
		{
			s,
			new JsonArray(jsonObject.DeepClone()),
			new JsonArray(new JsonNode[1] { num2 })
		});
		if (text2 != null)
		{
			return Error(text2);
		}
		JsonObject jsonObject5;
		checked
		{
			SetMoney(s, "gutou", GetMoney(s, "gutou") - (int)num5);
			JsonArray value = (JsonArray)Mall(s, "Give", new object[3] { s, jsonObject, num2 });
			if (jsonObject2 == null)
			{
				jsonObject2 = new JsonObject();
				s.info["shop"] = jsonObject2;
			}
			JsonObject jsonObject4 = O(jsonObject2[K(num)]) ?? new JsonObject();
			jsonObject4["buyCount"] = num3 + num2;
			if (jsonObject2[K(num)] == null)
			{
				jsonObject2[K(num)] = jsonObject4;
			}
			s.Save();
			jsonObject5 = new JsonObject();
			jsonObject5["code"] = 200;
			jsonObject5["shopId"] = num;
			jsonObject5["shop"] = jsonObject2.DeepClone();
			jsonObject5["give"] = value;
		}
		jsonObject5["consume"] = new JsonArray(Coin("gutou", (int)num5));
		return jsonObject5;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		if (route == "scene.shopHandler.buy" && N(q?["shopId"]) >= 44001 && N(q?["shopId"]) <= 44045)
		{
			return Shop(s, q, Rules(s));
		}
		switch (route)
		{
		case "scene.activityHandler.getLocalEliminate":
		{
			if (!Active(s))
			{
				return Error("请先进入有效存档");
			}
			long now3 = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
			JsonObject jsonObject5 = Prepared(s, now3);
			if (s.info["__localThreeHit"] == null)
			{
				s.info["__localThreeHit"] = jsonObject5;
				s.Save();
			}
			return new JsonObject
			{
				["code"] = 200,
				["localStatus"] = Projection(jsonObject5, now3)
			};
		}
		default:
			if (!(route == "scene.activityHandler.getMyRankEliminate"))
			{
				JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalThreeHit(route, q);
				if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && O(jsonObject["info"]) != null && Active(s))
				{
					long now = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
					JsonObject jsonObject2 = Prepared(s, now);
					if (s.info["__localThreeHit"] == null)
					{
						s.info["__localThreeHit"] = jsonObject2;
						s.Save();
					}
					JsonObject jsonObject3 = (JsonObject)jsonObject["info"];
					jsonObject3["eliminateAct"] = Projection(jsonObject2, now);
					jsonObject3["gutou"] = GetMoney(s, "gutou");
					JsonObject jsonObject4 = O(jsonObject3["shop"]);
					if (jsonObject4 == null)
					{
						jsonObject4 = (JsonObject)(jsonObject3["shop"] = new JsonObject());
					}
					for (int i = 44037; i <= 44045; i++)
					{
						if (i != 44040 && i != 44041)
						{
							jsonObject4[K(i)] = new JsonObject { ["buyCount"] = N(s.info["shop"]?[K(i)]?["buyCount"]) };
						}
					}
				}
				return jsonObject;
			}
			goto case "scene.activityHandler.startEliminate";
		case "scene.activityHandler.startEliminate":
		case "scene.activityHandler.useBallEliminate":
		case "scene.activityHandler.getEliminateReward":
		case "scene.activityHandler.getEliminateActRank":
		{
			JsonObject rules = Rules(s);
			string text = Gate(s, rules);
			if (text != null)
			{
				return Error(text);
			}
			long now2 = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
			return route switch
			{
				"scene.activityHandler.startEliminate" => Start(s, q, rules, now2), 
				"scene.activityHandler.useBallEliminate" => Move(s, q, rules, now2), 
				"scene.activityHandler.getEliminateReward" => Claim(s, q, rules, now2), 
				_ => Rank(s, route, now2), 
			};
		}
		}
	}
}
