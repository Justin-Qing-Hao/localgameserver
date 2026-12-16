using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class GiftHandlerContract
{

	private const string Key = "__localLevelBagV1";

	private const string ConfigPin = "b94e55e68825c1c6a7dbef85e42418058017c194275ed9efd3b4cd32c4d65db5";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static JsonObject Error(string s)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = s,
			["error"] = s
		};
	}

	private static JsonObject Table(GameState s, string n)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, n);
	}

	private static JsonObject Row(GameState s, string table, int id)
	{
		return Table(s, table)[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
	}

	private static JsonObject Record(GameState s)
	{
		return StoryPrototype.ActiveRecord(s) as JsonObject;
	}

	private static bool Active(GameState s)
	{
		JsonObject jsonObject = Record(s);
		return jsonObject != null && N(jsonObject["status"]) != 0 && S(jsonObject["_id"]) != "" && s.info["p1"] is JsonObject;
	}

	private static string Owner(GameState s)
	{
		JsonObject jsonObject = Record(s);
		return S(jsonObject?["_id"]) + "|" + S(jsonObject?["__dataId"]);
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localLevelBagV1"] as JsonObject;
		if (s.info["__localLevelBagV1"] != null && (jsonObject == null || N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != Owner(s)))
		{
			throw new InvalidOperationException("LevelBag owner/version mismatch");
		}
		return jsonObject;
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
				["token"] = Guid.NewGuid().ToString("N")
			};
			s.info["__localLevelBagV1"] = jsonObject;
		}
		return jsonObject;
	}

	private static int RolePower(GameState s, JsonObject role)
	{
		if (role == null || N(role["charId"]) <= 0)
		{
			return 0;
		}
		int num = N(role["roleBaseId"], (int)GameState.GetBaseRoleId(N(role["charId"], 2001)));
		int num2 = Math.Clamp(num - 2001, 0, ((Array)GameState.RoleSkills).Length - 1);
		IReadOnlyDictionary<string, double> readOnlyDictionary = (IReadOnlyDictionary<string, double>)GameState.RolePowerWeightFallback;
		PowerAttributeCatalog s2 = s.powerAttributeCatalog;
		double num3 = 0.0;
		string[] array = (string[])GameState.PowerAttributeNames;
		foreach (string text in array)
		{
			readOnlyDictionary.TryGetValue(text, out var value);
			value = Math.Max(0.0, (double)s2.GetWeight(1, text, value));
			num3 += (double)s.GetEffectiveRoleAttribute(role, text) * value;
		}
		num3 *= (double)s2.GetRoleFactor(1, num2, 1.0);
		num3 += (double)Math.Max(0, N(role["equipments"]?["pet"]?["fightPower"]));
		return (int)GameState.ClampPowerToInt(num3);
	}

	private static int Level(GameState s)
	{
		return Math.Max(N(s.info["p1"]?["level"]), (s.info["p2"] is JsonObject jsonObject && N(jsonObject["charId"]) > 0) ? N(jsonObject["level"]) : 0);
	}

	internal static JsonObject Power(GameState s)
	{
		int num = RolePower(s, s.info["p1"] as JsonObject);
		int num2 = RolePower(s, s.info["p2"] as JsonObject);
		s.info["power"] = num;
		JsonObject jsonObject = new JsonObject();
		jsonObject["code"] = 200;
		jsonObject["p1"] = num;
		jsonObject["p2"] = num2;
		jsonObject["power"] = num;
		jsonObject["fightPower"] = num;
		jsonObject["normalAtkpoint"] = num;
		jsonObject["atkpoint"] = num;
		jsonObject["localStrong"] = new JsonObject
		{
			["owner"] = Owner(s),
			["formation"] = (s.info["formation"] as JsonObject)?.DeepClone() ?? new JsonObject(),
			["halo"] = (s.info["halo"]?["bag"] as JsonObject)?.DeepClone() ?? new JsonObject()
		};
		return jsonObject;
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LevelBag");
		if (jsonObject.Count != 15)
		{
			throw new InvalidOperationException("LevelBag table size");
		}
		StringBuilder stringBuilder = new StringBuilder();
		for (int i = 20; i <= 160; i += 10)
		{
			if (!(jsonObject[i.ToString()] is JsonObject jsonObject2) || N(jsonObject2["id"]) != i)
			{
				throw new InvalidOperationException("LevelBag tier");
			}
			stringBuilder.Append(i).Append('|').Append(N(jsonObject2["rolePower"]))
				.Append('|')
				.Append(S(jsonObject2["type"]))
				.Append('|')
				.Append(S(jsonObject2["subType"]))
				.Append('|')
				.Append(S(jsonObject2["count"]))
				.Append('|')
				.Append(S(jsonObject2["icon"]))
				.Append('\n');
		}
		if (Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(stringBuilder.ToString()))).ToLowerInvariant() != "b94e55e68825c1c6a7dbef85e42418058017c194275ed9efd3b4cd32c4d65db5")
		{
			throw new InvalidOperationException("LevelBag config differs from original client");
		}
		return jsonObject;
	}

	private static string OpenGate(GameState s)
	{
		if (!Active(s))
		{
			return "请先进入角色存档";
		}
		if (Level(s) < 10)
		{
			return "等级礼包需达到10级开放";
		}
		if ((bool)StoryPrototype.IsStory(s))
		{
			bool flag = false;
			bool flag2 = false;
			if (s.info["dungeon"] is JsonArray jsonArray)
			{
				foreach (JsonNode item in jsonArray)
				{
					if (N(item?["id"]) == 3 && N(item?["passNum"]) > 0)
					{
						flag = true;
					}
				}
			}
			if (s.info["task"]?["quest"] is JsonArray jsonArray2)
			{
				foreach (JsonNode item2 in jsonArray2)
				{
					if (N(item2?["id"]) == 1 && N(item2?["status"]) == 3)
					{
						flag2 = true;
					}
				}
			}
			if (!flag || !flag2)
			{
				return "请先通关前置关卡并完成前置任务";
			}
		}
		return null;
	}

	private static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = Power(s);
		JsonObject jsonObject2 = State(s);
		JsonObject jsonObject3 = s.info["gift"] as JsonObject;
		if (s.info["gift"] != null && jsonObject3 == null)
		{
			throw new InvalidOperationException("LevelBag gift data malformed");
		}
		return new JsonObject
		{
			["code"] = 200,
			["gift"] = jsonObject3?.DeepClone() ?? new JsonObject(),
			["localLevelBag"] = new JsonObject
			{
				["record"] = S(Record(s)["_id"]),
				["owner"] = Owner(s),
				["token"] = S(jsonObject2["token"]),
				["config"] = "b94e55e68825c1c6a7dbef85e42418058017c194275ed9efd3b4cd32c4d65db5",
				["level"] = Level(s),
				["p1"] = N(jsonObject["p1"]),
				["p2"] = N(jsonObject["p2"]),
				["power"] = Math.Max(N(jsonObject["p1"]), N(jsonObject["p2"]))
			}
		};
	}

	private static JsonArray Rewards(GameState s, JsonObject row)
	{
		JsonArray jsonArray = new JsonArray();
		string[] array = S(row["type"]).Split(';');
		string[] array2 = S(row["subType"]).Split(';');
		string[] array3 = S(row["count"]).Split(';');
		if (array.Length != array2.Length || array.Length != array3.Length)
		{
			throw new InvalidOperationException("LevelBag reward groups");
		}
		for (int i = 0; i < array.Length; i++)
		{
			string text = array[i];
			if (text != "item" && text != "formationFlag" && text != "feather")
			{
				throw new InvalidOperationException("LevelBag reward type");
			}
			string[] array4 = array2[i].Split(',');
			string[] array5 = array3[i].Split(',');
			if (array4.Length != array5.Length)
			{
				throw new InvalidOperationException("LevelBag reward counts");
			}
			for (int j = 0; j < array4.Length; j++)
			{
				if (!int.TryParse(array4[j], out var result) || !int.TryParse(array5[j], out var result2) || result <= 0 || result2 <= 0 || result2 > 10000)
				{
					throw new InvalidOperationException("LevelBag reward value");
				}
				GameState s2 = s;
				string table;
				if (text == "item")
				{
					table = "Prop";
				}
				else
				{
					table = ((text == "formationFlag") ? "FormationFlag" : "Feather");
				}
				JsonObject jsonObject = Row(s2, table, result);
				if (jsonObject == null || N(jsonObject["id"]) != result)
				{
					throw new InvalidOperationException("LevelBag reward definition");
				}
				if (text == "formationFlag" && ExtraEquipmentGrants.CanGrant(s, text, result) is string message)
				{
					throw new InvalidOperationException(message);
				}
				JsonObject jsonObject2 = new JsonObject
				{
					["type"] = text,
					["subType"] = result,
					["count"] = result2
				};
				if (text == "item")
				{
					int num = N(jsonObject["isConsume"], -1);
					if (num < 0 || num > 2)
					{
						throw new InvalidOperationException("LevelBag item category");
					}
					jsonObject2["isConsume"] = num;
				}
				jsonArray.Add(jsonObject2);
			}
		}
		if (jsonArray.Count != 4)
		{
			throw new InvalidOperationException("LevelBag original four slots");
		}
		return jsonArray;
	}

	private static Dictionary<int, long> Quantities(JsonObject items)
	{
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		if (items == null)
		{
			throw new InvalidOperationException("Missing item bag");
		}
		foreach (KeyValuePair<string, JsonNode> item in items)
		{
			if (!(item.Value is JsonObject jsonObject))
			{
				throw new InvalidOperationException("Malformed item");
			}
			int num = N(jsonObject["id"]);
			int num2 = N(jsonObject["count"], -1);
			if (num <= 0 || num2 < 0)
			{
				throw new InvalidOperationException("Malformed item quantity");
			}
			dictionary.TryGetValue(num, out var value);
			dictionary[num] = checked(value + num2);
		}
		return dictionary;
	}

	private static string Capacity(GameState s, JsonArray rewards, Dictionary<int, long> expected)
	{
		if (!(s.info["bag"] is JsonObject jsonObject) || !(jsonObject["item"] is JsonObject) || !(jsonObject["feather"] is JsonObject) || !(jsonObject["formationFlag"] is JsonObject))
		{
			return "背包数据异常，礼包尚未领取";
		}
		int num = ((JsonObject)jsonObject["feather"]).Count;
		int num2 = ((JsonObject)jsonObject["formationFlag"]).Count;
		int num4;
		int num5;
		checked
		{
			foreach (JsonObject reward in rewards)
			{
				string text = S(reward["type"]);
				int key = N(reward["subType"]);
				int num3 = N(reward["count"]);
				if (text == "item")
				{
					expected.TryGetValue(key, out var value);
					expected[key] = value + num3;
				}
				else if (text == "feather")
				{
					num += num3;
				}
				else
				{
					num2 += num3;
				}
			}
			if (num > N(jsonObject["featherBagMax"], 24) || num2 > N(jsonObject["formationFlagBagMax"], 120))
			{
				return "羽毛或阵旗背包空间不足，礼包尚未领取";
			}
			num4 = 0;
			num5 = 0;
		}
		foreach (KeyValuePair<int, long> item in expected)
		{
			if (item.Value < 0 || item.Value > int.MaxValue)
			{
				return "物品数量已达上限，礼包尚未领取";
			}
			if (item.Value != 0)
			{
				JsonObject jsonObject3 = Row(s, "Prop", item.Key);
				if (jsonObject3 == null)
				{
					throw new InvalidOperationException("Unknown existing item definition");
				}
				if (N(jsonObject3["isConsume"]) == 1)
				{
					num5++;
				}
				else
				{
					num4++;
				}
			}
		}
		return (num4 > N(jsonObject["itemBagMax"], 500) || num5 > N(jsonObject["consumablesBagMax"], 500)) ? "材料或消耗品背包空间不足，礼包尚未领取" : null;
	}

	private static void VerifyItems(JsonObject before, JsonObject after, JsonArray rewards, Dictionary<int, long> expected)
	{
		Dictionary<int, long> dictionary = Quantities(after);
		if (dictionary.Count != expected.Count)
		{
			throw new InvalidOperationException("LevelBag item set mismatch");
		}
		foreach (KeyValuePair<int, long> item in expected)
		{
			if (!dictionary.TryGetValue(item.Key, out var value) || value != item.Value)
			{
				throw new InvalidOperationException("LevelBag item delta mismatch");
			}
		}
		JsonObject jsonObject = (JsonObject)before.DeepClone();
		foreach (JsonObject reward in rewards)
		{
			if (!(S(reward["type"]) == "item"))
			{
				continue;
			}
			int num = N(reward["subType"]);
			int num2 = N(reward["count"]);
			string text = "local_item_" + num;
			if (jsonObject[text] is JsonObject jsonObject3)
			{
				if (N(jsonObject3["id"]) != num)
				{
					throw new InvalidOperationException("Item entity collision");
				}
				jsonObject3["count"] = checked(N(jsonObject3["count"]) + num2);
			}
			else
			{
				jsonObject[text] = new JsonObject
				{
					["id"] = num,
					["entityId"] = text,
					["type"] = "item",
					["part"] = "item",
					["count"] = num2
				};
			}
		}
		if (!JsonNode.DeepEquals(jsonObject, after))
		{
			throw new InvalidOperationException("LevelBag unrelated item mutation");
		}
	}

	private static JsonObject Claim(GameState s, JsonObject q)
	{
		string text = OpenGate(s);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject = Rules(s);
		JsonObject jsonObject2 = State(s);
		if (jsonObject2 == null || q == null || S(q["localRecord"]) != S(Record(s)["_id"]) || S(q["localOwner"]) != Owner(s) || S(q["localToken"]).Length != 32 || S(q["localToken"]) != S(jsonObject2["token"]) || S(q["localConfig"]) != "b94e55e68825c1c6a7dbef85e42418058017c194275ed9efd3b4cd32c4d65db5")
		{
			return Error("存档或领取记录已变化，请重新打开等级礼包");
		}
		int num = N(q["id"]);
		if (!(jsonObject[num.ToString()] is JsonObject jsonObject3))
		{
			return Error("该等级礼包不存在");
		}
		JsonObject jsonObject4 = s.info["gift"] as JsonObject;
		if (s.info["gift"] != null && jsonObject4 == null)
		{
			throw new InvalidOperationException("Invalid gift state");
		}
		string propertyName = "lvbag_" + num;
		if (jsonObject4 != null && jsonObject4.ContainsKey(propertyName))
		{
			return Error("这个存档已经领取过该等级礼包");
		}
		JsonObject jsonObject5 = Power(s);
		if (Level(s) < num || Math.Max(N(jsonObject5["p1"]), N(jsonObject5["p2"])) < N(jsonObject3["rolePower"]))
		{
			return Error("尚未达到礼包要求的等级或战力");
		}
		JsonArray jsonArray = Rewards(s, jsonObject3);
		if (!(s.info["bag"] is JsonObject jsonObject6) || !(jsonObject6["item"] is JsonObject))
		{
			return Error("背包数据异常，礼包尚未领取");
		}
		Dictionary<int, long> expected = Quantities((JsonObject)jsonObject6["item"]);
		text = Capacity(s, jsonArray, expected);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject7 = (JsonObject)jsonObject6.DeepClone();
		JsonObject jsonObject8 = (JsonObject)jsonObject7.DeepClone();
		JsonArray jsonArray2 = new JsonArray();
		foreach (JsonObject item in jsonArray)
		{
			string text2 = S(item["type"]);
			int num2 = N(item["subType"]);
			int num3 = N(item["count"]);
			if (text2 == "item")
			{
				JsonObject jsonObject10 = (JsonObject)item.DeepClone();
				s.AddGiveToBag(jsonObject10);
				jsonArray2.Add(jsonObject10);
				continue;
			}
			for (int i = 0; i < num3; i++)
			{
				JsonObject jsonObject11;
				if (text2 == "formationFlag")
				{
					jsonObject11 = (JsonObject)ExtraEquipmentGrants.Grant(s, text2, num2);
				}
				else
				{
					jsonObject11 = new JsonObject
					{
						["type"] = text2,
						["subType"] = num2,
						["count"] = 1,
						["entityId"] = "lvbag_" + num + "_" + Guid.NewGuid().ToString("N")
					};
					s.AddGiveToBag(jsonObject11);
				}
				string text3 = S(jsonObject11["entityId"]);
				JsonObject jsonObject12 = ((s.info["bag"]?[text2] is JsonObject jsonObject13) ? jsonObject13[text3] : null) as JsonObject;
				if (text3 == "" || !(jsonObject8[text2] is JsonObject jsonObject14) || jsonObject14.ContainsKey(text3) || jsonObject12 == null || N(jsonObject12["id"]) != num2 || S(jsonObject12["entityId"]) != text3)
				{
					throw new InvalidOperationException("LevelBag entity grant mismatch");
				}
				jsonObject14[text3] = jsonObject12.DeepClone();
				jsonObject11["data"] = jsonObject12.DeepClone();
				foreach (KeyValuePair<string, JsonNode> item2 in jsonObject12)
				{
					if (!jsonObject11.ContainsKey(item2.Key))
					{
						jsonObject11[item2.Key] = item2.Value?.DeepClone();
					}
				}
				jsonArray2.Add(jsonObject11);
			}
		}
		JsonObject jsonObject15 = s.info["bag"] as JsonObject;
		VerifyItems((JsonObject)jsonObject7["item"], (JsonObject)jsonObject15["item"], jsonArray, expected);
		jsonObject8["item"] = jsonObject15["item"].DeepClone();
		if (!JsonNode.DeepEquals(jsonObject8, jsonObject15))
		{
			throw new InvalidOperationException("LevelBag unrelated inventory mutation");
		}
		if (jsonObject4 == null)
		{
			jsonObject4 = new JsonObject();
			s.info["gift"] = jsonObject4;
		}
		jsonObject4[propertyName] = true;
		jsonObject2["token"] = Guid.NewGuid().ToString("N");
		s.Save();
		JsonObject jsonObject16 = Snapshot(s);
		jsonObject16["give"] = jsonArray2;
		jsonObject16["consume"] = new JsonArray();
		return jsonObject16;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		if (route == "scene.giftHandler.getLocalLevelBag")
		{
			string text = OpenGate(s);
			if (text != null)
			{
				return Error(text);
			}
			Rules(s);
			Writable(s);
			s.Save();
			return Snapshot(s);
		}
		if (route == "scene.giftHandler.getLevelGift")
		{
			return Claim(s, q);
		}
		JsonObject jsonObject = (JsonObject)s.HandleCoreBeforeLocalLevelGift(route, q);
		if (route == "connector.entryHandler.entry" && N(jsonObject?["code"]) == 200 && Active(s))
		{
			JsonObject jsonObject2 = State(s);
			if (jsonObject2 != null)
			{
				jsonObject2["token"] = Guid.NewGuid().ToString("N");
				s.Save();
			}
		}
		return jsonObject;
	}
}
