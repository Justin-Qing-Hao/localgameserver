using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text.Json.Nodes;

internal static class PetElfLotteryHandlerContract
{

	private const string K = "__localPetElfLottery";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static JsonObject Obj(JsonObject p, string k)
	{
		if (p[k] is JsonObject result)
		{
			return result;
		}
		if (p[k] != null)
		{
			throw new InvalidOperationException("Invalid lottery state " + k);
		}
		return (JsonObject)(p[k] = new JsonObject());
	}

	private static JsonObject Table(GameState s, string n)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, n);
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalPetElfLotteryRules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["wishMode"]) != "replaceNthDraw")
		{
			throw new InvalidOperationException("Invalid lottery rules");
		}
		return jsonObject;
	}

	private static string Day()
	{
		return DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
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

	private static bool Active(GameState s)
	{
		return s.info?["p1"] is JsonObject && StoryPrototype.ActiveRecord(s) != null;
	}

	private static bool Passed(JsonObject i, int id)
	{
		if (id <= 0)
		{
			return true;
		}
		if (i["dungeon"] is JsonArray jsonArray)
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

	private static string Eligible(GameState s)
	{
		if (!Active(s))
		{
			return "请先进入有效存档";
		}
		JsonObject jsonObject = s.info;
		JsonNode jsonNode = Rules(s)["functionOpen"];
		if (Math.Max(N(jsonObject["p1"]?["level"]), N(jsonObject["p2"]?["level"])) < N(jsonNode["level"]))
		{
			return "角色等级不足";
		}
		bool flag = (bool)StoryPrototype.IsStory(s);
		string[] array = S(jsonNode["dungeonId"]).Split(';');
		foreach (string s2 in array)
		{
			if (((int.TryParse(s2, out var result) && result > 0) & flag) && !Passed(jsonObject, result))
			{
				return "请先通关真灵聚灵池前置关卡";
			}
		}
		int num = N(jsonNode["taskId"]);
		bool flag2 = num <= 0;
		JsonArray jsonArray = (JsonArray)s.BuildClientQuestSnapshot();
		foreach (JsonNode item in jsonArray)
		{
			if (N(item?["id"]) == num && N(item?["status"]) == 3)
			{
				flag2 = true;
			}
		}
		if (!flag2)
		{
			return "请完成并领取前置任务";
		}
		if (N(jsonNode["roleConditions"]) != 0)
		{
			throw new InvalidOperationException("Unsupported lottery role gate");
		}
		if (N(jsonNode["hideAfterDungeonId"]) > 0 && (!flag || Passed(jsonObject, N(jsonNode["hideAfterDungeonId"]))))
		{
			return "不满足活动前置条件";
		}
		return null;
	}

	private static int[] Numbers(JsonNode n)
	{
		string[] array = S(n).Split(';');
		int[] array2 = new int[array.Length];
		for (int i = 0; i < array2.Length; i++)
		{
			if (!int.TryParse(array[i], out array2[i]) || array2[i] < 0)
			{
				throw new InvalidOperationException("Invalid lottery array");
			}
		}
		return array2;
	}

	private static JsonObject Root(GameState s)
	{
		return s.info["__localPetElfLottery"] as JsonObject;
	}

	private static bool ClockBack(GameState s, string dayKey)
	{
		return S(Root(s)?["lastDay"]).Length > 0 && string.CompareOrdinal(dayKey, S(Root(s)?["lastDay"])) < 0;
	}

	private static JsonObject Progress(GameState s, int id)
	{
		return s.info["petElfLottery"]?[id.ToString()] as JsonObject;
	}

	private static JsonObject Daily(GameState s, int id, string dayKey)
	{
		JsonObject jsonObject = Root(s);
		return (S(jsonObject?["day"]) == dayKey) ? (jsonObject?["pools"]?[id.ToString()] as JsonObject) : null;
	}

	private static int Vip(GameState s)
	{
		return Math.Max(0, N(s.info["vip"]?["level"]));
	}

	private static int Free(GameState s, JsonObject p)
	{
		int[] array = Numbers(p["vipFreeNum"]);
		int num = Vip(s);
		return (num < array.Length) ? array[num] : array[^1];
	}

	private static JsonObject Snapshot(GameState s, string dayKey)
	{
		JsonObject jsonObject = new JsonObject();
		JsonObject jsonObject2 = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["pools"])
		{
			int id = int.Parse(item.Key);
			JsonObject jsonObject3 = (JsonObject)item.Value;
			JsonObject jsonObject4 = Progress(s, id);
			jsonObject[item.Key] = ((jsonObject4 == null) ? new JsonObject
			{
				["wishIndex"] = 0,
				["wishNum"] = 0
			} : jsonObject4.DeepClone());
			JsonObject jsonObject5 = Daily(s, id, dayKey);
			jsonObject2[item.Key] = N(jsonObject5?["freeUsed"]);
			jsonObject2["limit_" + item.Key] = N(jsonObject5?["used"]);
		}
		return new JsonObject
		{
			["code"] = 200,
			["petElfLottery"] = jsonObject,
			["everyDaySetting"] = new JsonObject { ["petElfLottery"] = jsonObject2 },
			["localLotteryToken"] = S(Root(s)?["token"]),
			["localLotteryDay"] = dayKey
		};
	}

	private static void Fill(GameState s, JsonObject r, int id, string dayKey)
	{
		JsonObject jsonObject = Snapshot(s, dayKey);
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			if (item.Key != "code")
			{
				r[item.Key] = item.Value?.DeepClone();
			}
		}
		r["id"] = id;
		r["petElfLotteryInfo"] = jsonObject["petElfLottery"]?[id.ToString()]?.DeepClone();
	}

	private static JsonObject Initialize(GameState s)
	{
		JsonObject jsonObject = Obj(s.info, "__localPetElfLottery");
		if (jsonObject["version"] != null && N(jsonObject["version"]) != 1)
		{
			throw new InvalidOperationException("Unknown lottery version");
		}
		jsonObject["version"] = 1;
		if (S(jsonObject["token"]) == "")
		{
			jsonObject["token"] = Guid.NewGuid().ToString("N");
		}
		Obj(jsonObject, "pools");
		return jsonObject;
	}

	private static JsonObject Query(GameState s, string dayKey)
	{
		if (!Active(s))
		{
			return Error("请先进入有效存档");
		}
		if (ClockBack(s, dayKey))
		{
			return Error("系统日期早于本档聚灵记录，请校准日期");
		}
		if (Root(s) == null || S(Root(s)?["token"]) == "")
		{
			Initialize(s);
			s.Save();
		}
		return Snapshot(s, dayKey);
	}

	private static string VerifyToken(GameState s, JsonObject q)
	{
		return (S(q?["localLotteryToken"]).Length != 32 || S(q?["localLotteryToken"]) != S(Root(s)?["token"])) ? "聚灵请求已处理或存档已切换，请重新打开聚灵池" : null;
	}

	private static void Renew(GameState s, string dayKey)
	{
		JsonObject jsonObject = Initialize(s);
		jsonObject["token"] = Guid.NewGuid().ToString("N");
		jsonObject["lastDay"] = dayKey;
	}

	private static JsonObject Select(GameState s, JsonObject q, string dayKey)
	{
		string text = Eligible(s);
		if (text != null)
		{
			return Error(text);
		}
		if (ClockBack(s, dayKey))
		{
			return Error("系统日期早于本档聚灵记录");
		}
		text = VerifyToken(s, q);
		if (text != null)
		{
			return Error(text);
		}
		int id = N(q?["id"]);
		int num = N(q?["wishIndex"], -1);
		if (!(Rules(s)["pools"]?[id.ToString()] is JsonObject jsonObject) || N(jsonObject["isOpen"]) != 1)
		{
			return Error("该聚灵池暂未开放");
		}
		int[] array = Numbers(jsonObject["wishRewardId"]);
		int[] array2 = Numbers(jsonObject["vipOpen"]);
		if (num < 0 || num >= array.Length || array2.Length != array.Length)
		{
			return Error("心愿选项无效");
		}
		if (Vip(s) < array2[num])
		{
			return Error("VIP等级不足，不能选择此心愿");
		}
		JsonObject jsonObject2 = Obj(Obj(s.info, "petElfLottery"), id.ToString());
		jsonObject2["wishIndex"] = num;
		if (jsonObject2["wishNum"] == null)
		{
			jsonObject2["wishNum"] = 0;
		}
		Renew(s, dayKey);
		s.Save();
		JsonObject jsonObject3 = new JsonObject { ["code"] = 200 };
		Fill(s, jsonObject3, id, dayKey);
		return jsonObject3;
	}

	private static JsonObject Reward(GameState s, int id)
	{
		if (!(Rules(s)["rewards"]?[id.ToString()] is JsonObject jsonObject) || N(jsonObject["count"]) < 1 || N(jsonObject["subType"]) < 1 || (S(jsonObject["type"]) != "item" && S(jsonObject["type"]) != "petElf"))
		{
			throw new InvalidOperationException("Unsupported lottery reward");
		}
		return new JsonObject
		{
			["type"] = S(jsonObject["type"]),
			["subType"] = N(jsonObject["subType"]),
			["count"] = N(jsonObject["count"])
		};
	}

	private static Dictionary<int, long> Items(GameState s)
	{
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		if (!(s.info["bag"]?["item"] is JsonObject jsonObject))
		{
			throw new InvalidOperationException("Missing item bag");
		}
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			JsonObject jsonObject2 = item.Value as JsonObject;
			int num = N(jsonObject2?["id"]);
			int num2 = N(jsonObject2?["count"], -1);
			if (num < 1 || num2 < 0)
			{
				throw new InvalidOperationException("Invalid item stack");
			}
			dictionary.TryGetValue(num, out var value);
			dictionary[num] = checked(value + num2);
		}
		return dictionary;
	}

	private static void Add(Dictionary<int, long> a, int id, long n)
	{
		a.TryGetValue(id, out var value);
		a[id] = checked(value + n);
	}

	private static int Slots(Dictionary<int, long> a, JsonObject props, int category)
	{
		int num = 0;
		foreach (KeyValuePair<int, long> item in a)
		{
			if (item.Value > 0 && N(props[item.Key.ToString()]?["isConsume"]) == category)
			{
				num++;
			}
		}
		return num;
	}

	private static string Capacity(GameState s, List<JsonObject> rewards, Dictionary<int, long> before, Dictionary<int, long> after)
	{
		JsonObject jsonObject = Table(s, "Prop");
		int num = 0;
		foreach (JsonObject reward in rewards)
		{
			int num2 = N(reward["subType"]);
			int num3 = N(reward["count"]);
			if (S(reward["type"]) == "item")
			{
				if (!(jsonObject[num2.ToString()] is JsonObject))
				{
					return "奖励物品配置缺失，未扣除材料";
				}
				Add(after, num2, num3);
				continue;
			}
			num = checked(num + num3);
			string text = (string)MarketplaceSpecialGrant.CanGrant(s, "petElf", num2, num3);
			if (text == null)
			{
				continue;
			}
			return text;
		}
		foreach (KeyValuePair<int, long> item in after)
		{
			if (item.Value < 0 || item.Value > int.MaxValue)
			{
				return "材料数量超出范围";
			}
		}
		JsonObject jsonObject2 = (JsonObject)s.info["bag"];
		if (((jsonObject2["petElf"] as JsonObject)?.Count ?? 0) + num > N(jsonObject2["petElfBagMax"], 20))
		{
			return "真灵背包空间不足，未扣除材料";
		}
		int[] array = new int[2] { 0, 1 };
		foreach (int num4 in array)
		{
			if (Slots(after, jsonObject, num4) > Math.Max(N(jsonObject2[(num4 == 0) ? "itemBagMax" : "consumablesBagMax"], 500), Slots(before, jsonObject, num4)))
			{
				return "材料或消耗品背包空间不足，未扣除材料";
			}
		}
		return null;
	}

	private static void ConsumeItems(GameState s, int id, int count)
	{
		JsonObject jsonObject = (JsonObject)s.info["bag"]["item"];
		List<string> list = new List<string>();
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			list.Add(item.Key);
		}
		foreach (string item2 in list)
		{
			JsonObject jsonObject2 = (JsonObject)jsonObject[item2];
			if (N(jsonObject2["id"]) == id)
			{
				int num = Math.Min(count, N(jsonObject2["count"]));
				jsonObject2["count"] = N(jsonObject2["count"]) - num;
				count -= num;
				if (N(jsonObject2["count"]) == 0)
				{
					jsonObject.Remove(item2);
				}
				if (count == 0)
				{
					break;
				}
			}
		}
		if (count != 0)
		{
			throw new InvalidOperationException("Lottery consume mismatch");
		}
	}

	private static JsonObject Draw(GameState s, JsonObject q, string dayKey)
	{
		string text = Eligible(s);
		if (text != null)
		{
			return Error(text);
		}
		if (ClockBack(s, dayKey))
		{
			return Error("系统日期早于本档聚灵记录");
		}
		text = VerifyToken(s, q);
		if (text != null)
		{
			return Error(text);
		}
		int id = N(q?["id"]);
		int num = ((q?["count"] == null) ? 1 : N(q["count"], -1));
		if (num < 1 || num > 50)
		{
			return Error("单次聚灵数量必须为1至50");
		}
		JsonObject jsonObject = Rules(s);
		if (!(jsonObject["pools"]?[id.ToString()] is JsonObject jsonObject2) || N(jsonObject2["isOpen"]) != 1)
		{
			return Error("该聚灵池暂未开放");
		}
		JsonObject jsonObject3 = Daily(s, id, dayKey);
		int num2 = N(jsonObject3?["used"]);
		int num3 = N(jsonObject3?["freeUsed"]);
		int num4 = N(jsonObject3?["wished"]);
		if (num2 < 0 || num3 < 0 || num4 < 0)
		{
			throw new InvalidOperationException("Invalid daily lottery count");
		}
		if ((long)num2 + (long)num > N(jsonObject2["petElfLotteryDayNum"]))
		{
			return Error("今日该池聚灵次数不足");
		}
		int num5 = Math.Min(num, Math.Max(0, Free(s, jsonObject2) - num3));
		int num6 = checked((num - num5) * N(jsonObject2["consume_count"]));
		string text2 = S(jsonObject2["consume_type"]);
		int num7 = N(jsonObject2["consume_subType"]);
		if (text2 != "item" && (!(text2 == "coin") || !(S(jsonObject2["consume_subType"]) == "ticket")))
		{
			return Error("聚灵消耗类型暂不支持");
		}
		Dictionary<int, long> dictionary = Items(s);
		JsonObject jsonObject4 = (JsonObject)s.info["bag"];
		JsonObject props = Table(s, "Prop");
		if (N(jsonObject4["itemBagMax"], 500) - Slots(dictionary, props, 0) < N(jsonObject2["bagLimit"]))
		{
			return Error("材料背包剩余栏位不足，未扣除材料");
		}
		if (N(jsonObject4["petElfBagMax"], 20) - ((jsonObject4["petElf"] as JsonObject)?.Count ?? 0) < N(jsonObject2["petElfbagLimit"]))
		{
			return Error("真灵背包剩余栏位不足，未扣除材料");
		}
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		if (text2 == "item")
		{
			dictionary.TryGetValue(num7, out var value);
			if (value < num6)
			{
				return Error("聚灵材料不足，未扣除材料");
			}
			Add(dictionary2, num7, -num6);
		}
		else if ((int)s.GetMoney("ticket") < num6)
		{
			return Error("点券不足");
		}
		JsonObject jsonObject5 = Progress(s, id);
		int num8 = N(jsonObject5?["wishIndex"]);
		int num9 = N(jsonObject5?["wishNum"]);
		int[] array = Numbers(jsonObject2["wishRewardId"]);
		int[] array2 = Numbers(jsonObject2["vipOpen"]);
		int num10 = N(jsonObject2["wishNum"]);
		if (num10 < 1 || num8 < 0 || num8 >= array.Length || num8 >= array2.Length || Vip(s) < array2[num8] || num9 < 0 || num9 >= num10)
		{
			return Error("心愿状态无效，请重新选择心愿");
		}
		int[] array3 = Numbers(jsonObject2["rewardId"]);
		int[] array4 = Numbers(jsonObject2["probability"]);
		int num11 = 0;
		if (array3.Length != array4.Length)
		{
			throw new InvalidOperationException("Lottery weight mismatch");
		}
		int[] array5 = array4;
		foreach (int num12 in array5)
		{
			num11 = checked(num11 + num12);
		}
		if (num11 < 1)
		{
			throw new InvalidOperationException("Empty lottery weights");
		}
		List<JsonObject> list = new List<JsonObject>();
		for (int j = 0; j < num; j++)
		{
			num9++;
			int id2 = 0;
			if (num9 >= num10)
			{
				if (num4 >= N(jsonObject2["wishDayMaxNum"]))
				{
					return Error("今日心愿次数已达上限，未扣除材料");
				}
				id2 = array[num8];
				num4++;
				num9 = 0;
			}
			else
			{
				int num13 = RandomNumberGenerator.GetInt32(num11);
				for (int k = 0; k < array4.Length; k++)
				{
					num13 -= array4[k];
					if (num13 < 0)
					{
						id2 = array3[k];
						break;
					}
				}
			}
			list.Add(Reward(s, id2));
		}
		text = Capacity(s, list, dictionary, dictionary2);
		if (text != null)
		{
			return Error(text);
		}
		JsonArray jsonArray = new JsonArray();
		if (num6 > 0)
		{
			if (text2 == "item")
			{
				ConsumeItems(s, num7, num6);
			}
			else
			{
				s.SetMoney("ticket", checked((int)s.GetMoney("ticket") - num6));
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = text2,
				["subType"] = ((text2 == "item") ? JsonValue.Create(num7) : JsonValue.Create("ticket")),
				["count"] = num6
			});
		}
		JsonArray jsonArray2 = new JsonArray();
		foreach (JsonObject item in list)
		{
			if (S(item["type"]) == "petElf")
			{
				for (int l = 0; l < N(item["count"]); l++)
				{
					jsonArray2.Add((JsonObject)MarketplaceSpecialGrant.Grant(s, "petElf", N(item["subType"])));
				}
			}
			else
			{
				s.AddGiveToBag(item);
				jsonArray2.Add(item);
			}
		}
		Dictionary<int, long> dictionary3 = Items(s);
		foreach (KeyValuePair<int, long> item2 in dictionary2)
		{
			dictionary3.TryGetValue(item2.Key, out var value2);
			if (value2 != item2.Value)
			{
				throw new InvalidOperationException("Lottery item grant mismatch");
			}
		}
		JsonObject jsonObject6 = Initialize(s);
		if (S(jsonObject6["day"]) != dayKey)
		{
			jsonObject6["day"] = dayKey;
			jsonObject6["pools"] = new JsonObject();
		}
		JsonObject jsonObject7 = Obj(Obj(jsonObject6, "pools"), id.ToString());
		jsonObject7["used"] = num2 + num;
		jsonObject7["freeUsed"] = num3 + num5;
		jsonObject7["wished"] = num4;
		JsonObject jsonObject8 = Obj(Obj(s.info, "petElfLottery"), id.ToString());
		jsonObject8["wishIndex"] = num8;
		jsonObject8["wishNum"] = num9;
		Renew(s, dayKey);
		s.Save();
		JsonObject jsonObject9 = new JsonObject
		{
			["code"] = 200,
			["give"] = jsonArray2,
			["consume"] = jsonArray
		};
		Fill(s, jsonObject9, id, dayKey);
		return jsonObject9;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		string dayKey = Day();
		switch (route)
		{
		case "scene.petHandler.getLocalPetElfLottery":
			return Query(s, dayKey);
		case "scene.petHandler.choosePetElfLotteryWish":
			return Select(s, q, dayKey);
		case "scene.petHandler.petElfLottery":
			return Draw(s, q, dayKey);
		default:
		{
			JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalPetElfLottery(route, q);
			if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && jsonObject["info"] is JsonObject jsonObject2 && Active(s))
			{
				JsonObject jsonObject3 = Snapshot(s, dayKey);
				jsonObject2["petElfLottery"] = jsonObject3["petElfLottery"].DeepClone();
				JsonObject jsonObject4 = Obj(jsonObject2, "everyDaySetting");
				jsonObject4["petElfLottery"] = jsonObject3["everyDaySetting"]["petElfLottery"].DeepClone();
			}
			return jsonObject;
		}
		}
	}
}
