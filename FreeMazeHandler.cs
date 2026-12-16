using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.Json.Nodes;

internal static class FreeMazeHandlerContract
{

	private const string Key = "__localFreeMazeV1";

	private const string Root = "scene.localFreeMazeHandler.";

	private const string Pin = "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8";

	private const string AvailableItems = "11000,12000,13000,21000,22000,23000,24000,31000,32000,33000,41000,42000,43000,44000,45000,46000,91000";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = -1)
	{
		decimal result;
		return (decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : d;
	}

	private static string Id()
	{
		return Guid.NewGuid().ToString("N");
	}

	private static bool IsId(string n)
	{
		Guid result;
		return Guid.TryParseExact(n, "N", out result);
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

	private static JsonObject Common(GameState s)
	{
		return (JsonObject)Table(s, "FreeMazeCommon")["1"];
	}

	private static JsonObject Record(GameState s)
	{
		return StoryPrototype.ActiveRecord(s) as JsonObject;
	}

	private static string Owner(GameState s)
	{
		JsonObject jsonObject = Record(s);
		return (jsonObject != null && N(jsonObject["status"], 0) != 0 && S(jsonObject["_id"]) != "" && S(jsonObject["__dataId"]) != "" && s.info["p1"] is JsonObject) ? (S(jsonObject["_id"]) + "|" + S(jsonObject["__dataId"])) : "";
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalFreeMazeRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["pin"]) != "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8" || !(jsonObject["manifest"] is JsonArray jsonArray))
		{
			throw new InvalidOperationException("FreeMaze rules schema");
		}
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>();
		StringBuilder stringBuilder = new StringBuilder();
		foreach (JsonArray item in jsonArray)
		{
			string text = S(item[0]);
			string text2 = S(item[1]);
			string text3 = S(item[2]);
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
			if (jsonObject2 == null || S(jsonObject2[text3]) != S(item[3]))
			{
				throw new InvalidOperationException("FreeMaze native config mismatch");
			}
			stringBuilder.Append(text).Append('|').Append(text2)
				.Append('|')
				.Append(text3)
				.Append('|')
				.Append(S(jsonObject2[text3]))
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8")
		{
			throw new InvalidOperationException("FreeMaze fingerprint mismatch");
		}
		return jsonObject;
	}

	private static string Gate(GameState s)
	{
		if (Owner(s) == "")
		{
			return "请先进入有效角色存档";
		}
		return DailyHandlerContract.OpenGate(s, (JsonObject)Rules(s)["gate"]) as string;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localFreeMazeV1"] as JsonObject;
		if (s.info["__localFreeMazeV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s) || S(jsonObject["config"]) != "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8" || !IsId(S(jsonObject["token"])) || N(jsonObject["revision"]) < 0 || N(jsonObject["pos"]) < 0 || N(jsonObject["pos"]) >= N(Common(s)["mazeCount"]) || !(jsonObject["drafts"] is JsonObject) || !(jsonObject["receipts"] is JsonArray)))
		{
			throw new InvalidOperationException("FreeMaze saved identity/bounds mismatch");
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
				["config"] = "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8",
				["token"] = Id(),
				["revision"] = 0,
				["pos"] = 0,
				["drafts"] = new JsonObject(),
				["receipts"] = new JsonArray()
			};
			s.info["__localFreeMazeV1"] = jsonObject;
		}
		return jsonObject;
	}

	private static string Name(JsonNode n)
	{
		string text = S(n).Trim();
		if (text.Length == 0 || text.Length > 10)
		{
			throw new InvalidOperationException("迷宫名称须为1到10个字");
		}
		string text2 = text;
		foreach (char c in text2)
		{
			if (char.IsControl(c) || c == '<' || c == '>' || c == '&')
			{
				throw new InvalidOperationException("迷宫名称含不支持字符");
			}
		}
		return text;
	}

	private static void Number(JsonNode n)
	{
		if (!double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || double.IsNaN(result) || double.IsInfinity(result) || Math.Abs(result) > 1000000.0)
		{
			throw new InvalidOperationException("迷宫坐标或参数无效");
		}
	}

	private static bool Supported(int id)
	{
		string[] array = "11000,12000,13000,21000,22000,23000,24000,31000,32000,33000,41000,42000,43000,44000,45000,46000,91000".Split(',');
		foreach (string s in array)
		{
			if (int.Parse(s, CultureInfo.InvariantCulture) == id)
			{
				return true;
			}
		}
		return false;
	}

	private static JsonObject Layout(GameState s, string data, int pos)
	{
		if (Encoding.UTF8.GetByteCount(data) > N(Rules(s)["maxLayoutBytes"]))
		{
			throw new InvalidOperationException("迷宫数据过大");
		}
		if (!(JsonNode.Parse(data) is JsonObject jsonObject) || N(jsonObject["pos"]) != pos || jsonObject.Count != pos + 6 || !(jsonObject["skin"] is JsonObject jsonObject2))
		{
			throw new InvalidOperationException("迷宫房间数量或位置无效");
		}
		foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
		{
			if (Table(s, "FreeMazeShop")["0_" + item.Key] == null || N(item.Value) != 0)
			{
				throw new InvalidOperationException("迷宫皮肤缺少游玩贴图，暂不可用");
			}
		}
		for (int i = 1; i <= pos + 4; i++)
		{
			if (!(jsonObject[i.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject3) || N(jsonObject3["roomId"]) != i)
			{
				throw new InvalidOperationException("迷宫房间编号无效");
			}
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject3)
			{
				if (item2.Key != "roomId" && item2.Key != "floor" && item2.Key != "moveFloor" && item2.Key != "door" && item2.Key != "prop" && item2.Key != "snare" && item2.Key != "wall")
				{
					throw new InvalidOperationException("迷宫房间字段无效");
				}
			}
			string[] array = "floor,moveFloor,door,prop,snare,wall".Split(',');
			foreach (string text in array)
			{
				if (!(jsonObject3[text] is JsonObject { Count: <=128 } jsonObject4) || (text == "prop" && jsonObject4.Count > 0))
				{
					throw new InvalidOperationException("迷宫房间道具无效");
				}
				Dictionary<int, int> dictionary = new Dictionary<int, int>();
				foreach (KeyValuePair<string, JsonNode> item3 in jsonObject4)
				{
					if (!(item3.Value is JsonObject jsonObject5))
					{
						throw new InvalidOperationException("迷宫地形数据无效");
					}
					int num = N(jsonObject5["id"]);
					if (num < 1)
					{
						throw new InvalidOperationException("迷宫地形编号无效");
					}
					int num2 = num / 1000 * 1000;
					if (text == "door" && num < 10000)
					{
						if (num > pos + 4 || num == i || item3.Key != num.ToString(CultureInfo.InvariantCulture))
						{
							throw new InvalidOperationException("迷宫房间连线无效");
						}
					}
					else
					{
						JsonObject jsonObject6 = Table(s, "FreeMazeItem")[num2.ToString()] as JsonObject;
						int num3 = num2 / 10000;
						bool flag = (text == "floor" && num3 == 2) || (text == "moveFloor" && num3 == 3) || (text == "snare" && num3 == 4) || (text == "door" && num3 == 1) || (text == "wall" && num2 == 91000);
						if (jsonObject6 == null || !flag || !Supported(num2))
						{
							throw new InvalidOperationException("迷宫地形类型无效或缺少原版素材");
						}
						dictionary[num2] = ((!dictionary.TryGetValue(num2, out var value)) ? 1 : (value + 1));
						int num4 = N(jsonObject6["limitCount"]);
						if (num4 >= 0 && dictionary[num2] > num4)
						{
							throw new InvalidOperationException("迷宫地形超过原版数量限制");
						}
					}
					foreach (KeyValuePair<string, JsonNode> item4 in jsonObject5)
					{
						if (item4.Key != "id" && item4.Key != "x" && item4.Key != "y" && item4.Key != "r" && item4.Key != "f" && item4.Key != "s" && item4.Key != "t")
						{
							throw new InvalidOperationException("迷宫地形参数无效");
						}
						Number(item4.Value);
					}
				}
			}
		}
		return jsonObject;
	}

	private static JsonArray Data(GameState s, JsonObject st)
	{
		JsonArray jsonArray = new JsonArray();
		for (int i = 0; i < N(Common(s)["mazeCount"]); i++)
		{
			JsonObject jsonObject = st["drafts"]?[i.ToString()] as JsonObject;
			jsonArray.Add(new JsonObject
			{
				["_id"] = "0_" + i,
				["uid"] = 0,
				["pos"] = i,
				["name"] = ((jsonObject == null) ? ("新建迷宫（" + (i + 4) + "个房间）") : S(jsonObject["name"])),
				["data"] = jsonObject?["data"]?.DeepClone(),
				["inCnt"] = 0,
				["inCntTotal"] = 0,
				["outCnt"] = 0,
				["recommend"] = 0,
				["yuanbao"] = 0
			});
		}
		return jsonArray;
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			throw new InvalidOperationException("FreeMaze state absent");
		}
		JsonObject jsonObject2 = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> item in Table(s, "FreeMazeShop"))
		{
			if (N(item.Value?["type"]) == 0)
			{
				jsonObject2[item.Key] = true;
			}
		}
		JsonObject jsonObject3 = Record(s);
		JsonObject jsonObject4 = new JsonObject();
		jsonObject4["code"] = 200;
		jsonObject4["data"] = Data(s, jsonObject);
		jsonObject4["setting"] = new JsonObject
		{
			["pos"] = N(jsonObject["pos"]),
			["skin"] = jsonObject2,
			["items"] = new JsonObject(),
			["freeMazeMoney"] = 0
		};
		jsonObject4["yuanbao"] = (int)s.GetMoney("yuanbao");
		jsonObject4["ticket"] = (int)s.GetMoney("ticket");
		jsonObject4["give"] = new JsonArray();
		jsonObject4["consume"] = new JsonArray();
		jsonObject4["localFreeMaze"] = new JsonObject
		{
			["owner"] = S(jsonObject["owner"]),
			["record"] = S(jsonObject3["_id"]),
			["config"] = "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8",
			["token"] = S(jsonObject["token"]),
			["revision"] = N(jsonObject["revision"]),
			["mode"] = "editor-self-test",
			["online"] = false
		};
		return jsonObject4;
	}

	private static string Parameter(JsonObject q)
	{
		JsonObject jsonObject = (JsonObject)q.DeepClone();
		jsonObject.Remove("localRequest");
		return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(jsonObject.ToJsonString()))).ToLowerInvariant();
	}

	private static JsonObject Replay(GameState s, JsonObject q, string op)
	{
		if (!IsId(S(q?["localRequest"])))
		{
			return null;
		}
		foreach (JsonObject item in State(s)["receipts"].AsArray())
		{
			if (S(item["nonce"]) == S(q["localRequest"]))
			{
				return (S(item["op"]) == op && S(item["parameter"]) == Parameter(q)) ? ReplaySnapshot(s) : Error("迷宫请求标识已使用，未重复处理");
			}
		}
		return null;
	}

	private static JsonObject ReplaySnapshot(GameState s)
	{
		JsonObject jsonObject = Snapshot(s);
		jsonObject["replayed"] = true;
		return jsonObject;
	}

	private static string Stamp(GameState s, JsonObject q)
	{
		JsonObject jsonObject = State(s);
		if (q == null || S(q["localRecord"]) != S(Record(s)["_id"]) || S(q["localOwner"]) != Owner(s) || S(q["localConfig"]) != "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8" || S(q["localToken"]) != S(jsonObject["token"]) || N(q["localRevision"]) != N(jsonObject["revision"]) || !IsId(S(q["localRequest"])))
		{
			return "迷宫存档或编辑版本已变化，请重新打开后确认；未覆盖地图或扣款";
		}
		return null;
	}

	private static JsonObject Seal(GameState s, JsonObject q, string op)
	{
		JsonObject jsonObject = State(s);
		JsonArray jsonArray = jsonObject["receipts"].AsArray();
		jsonArray.Add(new JsonObject
		{
			["nonce"] = S(q["localRequest"]),
			["op"] = op,
			["parameter"] = Parameter(q)
		});
		while (jsonArray.Count > 128)
		{
			jsonArray.RemoveAt(0);
		}
		jsonObject["revision"] = checked(N(jsonObject["revision"]) + 1);
		jsonObject["token"] = Id();
		s.Save();
		return Snapshot(s);
	}

	private static JsonObject Run(GameState s, string op, JsonObject q)
	{
		string text = Gate(s);
		if (text != null)
		{
			return Error(text);
		}
		if (q == null || S(q["localRecord"]) != S(Record(s)["_id"]))
		{
			return Error("当前迷宫存档不匹配");
		}
		JsonObject jsonObject = Ensure(s);
		if (op == "info")
		{
			s.Save();
			return Snapshot(s);
		}
		JsonObject jsonObject2 = Replay(s, q, op);
		if (jsonObject2 != null)
		{
			return jsonObject2;
		}
		text = Stamp(s, q);
		if (text != null)
		{
			return Error(text);
		}
		if (op == "save")
		{
			int num = N(q["pos"]);
			if (num < 0 || num > N(jsonObject["pos"]))
			{
				return Error("迷宫位置尚未解锁");
			}
			string text2;
			JsonObject jsonObject3;
			try
			{
				text2 = Name(q["name"]);
				jsonObject3 = Layout(s, S(q["data"]), num);
			}
			catch (JsonException)
			{
				return Error("迷宫数据格式无效，草稿未覆盖");
			}
			catch (InvalidOperationException ex2)
			{
				return Error(ex2.Message);
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject["drafts"].AsObject())
			{
				if (item.Key != num.ToString() && S(item.Value?["name"]) == text2)
				{
					return Error("本档其他迷宫已使用这个名字");
				}
			}
			jsonObject["drafts"][num.ToString()] = new JsonObject
			{
				["name"] = text2,
				["data"] = jsonObject3.ToJsonString()
			};
		}
		else
		{
			if (!(op == "unlock"))
			{
				return Error("本批仅支持迷宫本地保存、原版自测与位置解锁");
			}
			int num2 = N(jsonObject["pos"]) + 1;
			if (num2 >= N(Common(s)["mazeCount"]))
			{
				return Error("全部迷宫位置已经解锁");
			}
			string[] array = S(Common(s)["yuanbaoOpenPos"]).Split(';');
			int num3 = ((num2 < array.Length && int.TryParse(array[num2], out var result)) ? result : (-1));
			if (num3 < 0)
			{
				throw new InvalidOperationException("FreeMaze opening fee absent");
			}
			int num4 = (int)s.GetMoney("yuanbao");
			if (num4 < num3)
			{
				return Error("元宝不足，未解锁或扣款");
			}
			s.SetMoney("yuanbao", checked(num4 - num3));
			if ((int)s.GetMoney("yuanbao") != num4 - num3)
			{
				throw new InvalidOperationException("FreeMaze debit mismatch");
			}
			jsonObject["pos"] = num2;
		}
		return Seal(s, q, op);
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		if (route.StartsWith("scene.localFreeMazeHandler.", StringComparison.Ordinal))
		{
			return Run(s, route.Substring("scene.localFreeMazeHandler.".Length), q);
		}
		if (route.StartsWith("scene.userMazeHandler.", StringComparison.Ordinal))
		{
			return Error("造梦迷宫仅开放本档编辑与自测；其他玩家迷宫、上传、推荐、排行及联网奖励暂不可用");
		}
		if (route.StartsWith("scene.petPvpHandler.", StringComparison.Ordinal))
		{
			return Error("灵宠乱斗缺少匹配房间、对手宠物编队属性与实时同步服务，暂不可用");
		}
		if (route.StartsWith("scene.petWorldCupHandler.", StringComparison.Ordinal))
		{
			return Error("斗宠擂台缺少赛程、报名对手编队与比赛结果服务，暂不可用");
		}
		return (JsonObject)s.HandleCoreBeforeLocalFreeMaze(route, q);
	}
}
