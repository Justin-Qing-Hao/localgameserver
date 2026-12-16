using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class GiftNicknameContract
{

	private const BindingFlags F = BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic;

	private static object Field(object s, string name)
	{
		return s.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string name, object value)
	{
		s.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, value);
	}

	private static object Call(object s, string name, object[] args)
	{
		return s.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, args);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static JsonObject User(object s)
	{
		return (JsonObject)Field(s, "user");
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = -1)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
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

	// 幻兵/幻饰/幻衣礼盒：按职业发放对应时装
	private static JsonObject UseProfessionBox(object s, int boxId, int count, JsonObject player, JsonObject box)
	{
		string[] ids = S(box["attributeV1"]).Split(';', StringSplitOptions.RemoveEmptyEntries);
		if (ids.Length == 0)
		{
			return Error("礼包奖励配置不完整，未扣物");
		}
		int charId = N(player["charId"], 0);
		int index = ((charId > 0) ? ((charId % 10) - 1) : 0);
		if (index < 0)
		{
			index = 0;
		}
		if (index >= ids.Length)
		{
			index = ids.Length - 1;
		}
		if (!int.TryParse(ids[index], NumberStyles.Integer, CultureInfo.InvariantCulture, out int rewardId) || rewardId <= 0)
		{
			return Error("礼包奖励配置无效，未扣物");
		}
		JsonObject rewardTable = RewardTable(s);
		if (!(rewardTable[rewardId.ToString(CultureInfo.InvariantCulture)] is JsonObject reward))
		{
			return Error("礼包奖励配置不存在，未扣物");
		}
		string giveType = S(reward["type"]);
		int subType = N(reward["subType"], 0);
		int perBox = Math.Max(1, N(reward["count"], 1));
		if (string.IsNullOrWhiteSpace(giveType) || subType <= 0)
		{
			return Error("礼包奖励配置无效，未扣物");
		}
		JsonObject give = new JsonObject
		{
			["type"] = giveType,
			["subType"] = subType,
			["count"] = perBox * count
		};
		Call(s, "AddGiveToBag", new object[1] { give });
		string entityId = S(give["entityId"]);
		if (!string.IsNullOrWhiteSpace(entityId) && Info(s)["bag"] is JsonObject bag && bag["fashion"] is JsonObject fashions && fashions[entityId] is JsonObject created)
		{
			foreach (KeyValuePair<string, JsonNode> pair in created)
			{
				if (pair.Key != "type" && pair.Key != "subType" && pair.Key != "count")
				{
					give[pair.Key] = pair.Value?.DeepClone();
				}
			}
		}
		Call(s, "ConsumeBagItem", new object[2] { boxId, count });
		return new JsonObject
		{
			["code"] = 200,
			["consume"] = new JsonArray { new JsonObject { ["type"] = "item", ["subType"] = boxId, ["count"] = count } },
			["give"] = new JsonArray { give }
		};
	}

	private static JsonObject RewardTable(object s)
	{
		string text = Path.Combine((string)Field(s, "featureConfigRoot"), "Reward.json");
		string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", F).Invoke(null, new object[1] { text });
		if (!(JsonNode.Parse(json) is JsonObject result))
		{
			throw new InvalidDataException("Reward configuration unavailable");
		}
		return result;
	}

	private static JsonObject PropTable(object s)
	{
		if (s is GameState game) return game.FeatureTable("Prop");
		string text = Path.Combine((string)Field(s, "featureConfigRoot"), "Prop.json");
		string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text });
		if (!(JsonNode.Parse(json) is JsonObject result))
		{
			throw new InvalidDataException("Prop configuration unavailable");
		}
		return result;
	}

	private static JsonObject ActiveRecord(object s)
	{
		JsonArray jsonArray = User(s)["records"] as JsonArray;
		int num = N(User(s)["__activeSlot"]);
		if (num < 0 || num >= 16 || jsonArray == null || num >= jsonArray.Count)
		{
			return null;
		}
		return (jsonArray[num] is JsonObject jsonObject && N(jsonObject["status"], 0) != 0 && Info(s)["p1"] is JsonObject) ? jsonObject : null;
	}

	private static void Add(Dictionary<int, long> values, int id, long count)
	{
		values.TryGetValue(id, out var value);
		values[id] = checked(value + count);
	}

	private static Dictionary<int, long> Quantities(JsonObject items)
	{
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		foreach (KeyValuePair<string, JsonNode> item in items)
		{
			if (!(item.Value is JsonObject jsonObject))
			{
				throw new InvalidDataException("Invalid bag item");
			}
			int num = N(jsonObject["id"]);
			int num2 = N(jsonObject["count"]);
			if (num < 1 || num2 < 0)
			{
				throw new InvalidDataException("Invalid bag quantity");
			}
			if (num2 > 0)
			{
				Add(dictionary, num, num2);
			}
		}
		return dictionary;
	}

	private static string Capacity(JsonObject bag, JsonObject table, Dictionary<int, long> projected)
	{
		int num = 0;
		int num2 = 0;
		foreach (KeyValuePair<int, long> item in projected)
		{
			if (item.Value < 0 || item.Value > int.MaxValue)
			{
				return "物品数量已达上限，未使用礼包";
			}
			if (item.Value != 0)
			{
				if (table[item.Key.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject && N(jsonObject["isConsume"], 0) == 1)
				{
					num2++;
				}
				else
				{
					num++;
				}
			}
		}
		if (num > N(bag["itemBagMax"], 500) || num2 > N(bag["consumablesBagMax"], 500))
		{
			return "材料或消耗品背包空间不足，未使用礼包";
		}
		return null;
	}

	private static bool SpecializedPetRequest(object s, JsonObject p, int id)
	{
		if (!(Call(s, "FindPetFromPayload", new object[1] { p }) is JsonObject))
		{
			return false;
		}
		Type type = s.GetType().Assembly.GetType("PetTrainingCatalog");
		bool flag = (bool)type.GetMethod("IsTrainingFruit", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { id });
		string text = S(p["subType"] ?? p["subtype"]);
		if (flag)
		{
			goto IL_00cf;
		}
		switch (text)
		{
		case "physicalProgress":
		case "boneProgress":
		case "capacityProgress":
		case "petEXP":
			goto IL_00cf;
		}
		int result = ((text == "exp") ? 1 : 0);
		goto IL_00d0;
		IL_00d0:
		return (byte)result != 0;
		IL_00cf:
		result = 1;
		goto IL_00d0;
	}

	private static JsonObject ExecuteGift(object s, JsonObject p)
	{
		if (p == null)
		{
			return Error("使用请求无效");
		}
		int num = N(p["id"] ?? p["itemId"], 0);
		if (ActiveRecord(s) == null)
		{
			return Error("请先进入有效存档");
		}
		JsonNode n = p["count"] ?? p["num"];
		int num2 = (p.ContainsKey("index") ? N(p["index"]) : 0);
		int num3 = ((!p.ContainsKey("count") && !p.ContainsKey("num")) ? 1 : N(n));
		if (num2 < 0 || num2 > 1)
		{
			return Error("角色选择无效");
		}
		if (!(Info(s)[(num2 == 0) ? "p1" : "p2"] is JsonObject jsonObject))
		{
			return Error("所选角色不存在");
		}
		if (num3 < 1 || num3 > 999)
		{
			return Error("使用数量必须为1至999的整数");
		}
		JsonObject jsonObject2 = Info(s)["bag"] as JsonObject;
		JsonObject jsonObject3 = ((jsonObject2 == null) ? null : (jsonObject2["item"] as JsonObject));
		if (jsonObject3 == null)
		{
			return Error("背包状态不可用");
		}
		string text = S(p["entityId"]);
		if (text != "")
		{
			if (!(jsonObject3[text] is JsonObject jsonObject4) || (num > 0 && num != N(jsonObject4["id"])) || N(jsonObject4["count"], 0) < num3)
			{
				return Error("背包中没有对应数量的道具");
			}
			if (num <= 0)
			{
				num = N(jsonObject4["id"]);
			}
		}
		JsonObject jsonObject5 = PropTable(s);
		if (!(jsonObject5[num.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject6) || S(jsonObject6["type"]) != "item")
		{
			return Error("道具资料不存在，未扣物");
		}
		if (N(jsonObject6["isUse"], 0) != 1)
		{
			return Error("此道具不能直接使用");
		}
		DiagnosticLog.Write($"[use] id={num} count={num3} type={S(jsonObject6["type"])} t1={S(jsonObject6["attributeT1"])} t2={S(jsonObject6["attributeT2"])}");
		bool isDirectItemGift = S(jsonObject6["attributeT1"]) == "item" && S(jsonObject6["attributeT2"]) == "direct";
		bool isProfessionBox = S(jsonObject6["attributeT1"]) == "rewardId" && S(jsonObject6["attributeT2"]) == "profession";
		if (!isDirectItemGift && !isProfessionBox)
		{
			return Error("此道具的使用功能尚未实现，未扣物");
		}
		if (num3 > 1 && N(jsonObject6["isBatch"], 0) != 1)
		{
			return Error("此礼包不支持批量使用");
		}
		int num4 = N(jsonObject6["userLevel"]);
		int num5 = N(jsonObject6["roleConditions"]);
		if (num4 < 1 || num5 < 0 || num5 > 8)
		{
			return Error("礼包角色或等级配置无效，未扣物");
		}
		if (N(jsonObject["level"], 0) < num4)
		{
			return Error("角色等级不足，未使用礼包");
		}
		if (num5 != 0 && N(jsonObject["charId"], 0) % 10 != num5)
		{
			return Error("此礼包不适用于所选角色");
		}
		// 幻兵/幻饰/幻衣礼盒：attributeT1=rewardId, attributeT2=profession
		// attributeV1 是按职业排列的时装 id，按当前角色 charId 取对应项
		if (S(jsonObject6["attributeT1"]) == "rewardId" && S(jsonObject6["attributeT2"]) == "profession")
		{
			return UseProfessionBox(s, num, num3, jsonObject, jsonObject6);
		}
		if (S(jsonObject6["attributeT3"]) != "0" || S(jsonObject6["attributeV3"]) != "0")
		{
			return Error("礼包附加奖励规则尚未支持，未扣物");
		}
		Dictionary<int, long> dictionary = Quantities(jsonObject3);
		dictionary.TryGetValue(num, out var value);
		if (value < num3)
		{
			return Error("背包中礼包数量不足");
		}
		string[] array = S(jsonObject6["attributeV1"]).Split(';');
		string[] array2 = S(jsonObject6["attributeV2"]).Split(';');
		if (array.Length == 0 || array.Length != array2.Length)
		{
			return Error("礼包奖励配置不完整，未扣物");
		}
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>();
		for (int i = 0; i < array.Length; i++)
		{
			if (!int.TryParse(array[i], NumberStyles.None, CultureInfo.InvariantCulture, out var result) || !int.TryParse(array2[i], NumberStyles.None, CultureInfo.InvariantCulture, out var result2) || result < 1 || result2 < 1)
			{
				return Error("礼包奖励数量配置无效，未扣物");
			}
			if (!(jsonObject5[result.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject7) || S(jsonObject7["type"]) != "item")
			{
				return Error("礼包含未知奖励，未扣物");
			}
			checked
			{
				Add(dictionary2, result, unchecked((long)result2) * unchecked((long)num3));
			}
		}
		Add(dictionary, num, -num3);
		foreach (KeyValuePair<int, long> item in dictionary2)
		{
			Add(dictionary, item.Key, item.Value);
		}
		string text2 = Capacity(jsonObject2, jsonObject5, dictionary);
		if (text2 != null)
		{
			return Error(text2);
		}
		JsonObject value2 = (JsonObject)Info(s).DeepClone();
		JsonObject value3 = (JsonObject)User(s).DeepClone();
		bool flag = false;
		try
		{
			Call(s, "ConsumeBagItem", new object[2] { num, num3 });
			JsonArray jsonArray = new JsonArray();
			foreach (KeyValuePair<int, long> item2 in dictionary2)
			{
				JsonObject jsonObject8 = new JsonObject
				{
					["type"] = "item",
					["subType"] = item2.Key,
					["count"] = checked((int)item2.Value)
				};
				Call(s, "AddGiveToBag", new object[1] { jsonObject8 });
				jsonArray.Add(jsonObject8);
			}
			Dictionary<int, long> dictionary3 = Quantities((JsonObject)Info(s)["bag"]["item"]);
			foreach (KeyValuePair<int, long> item3 in dictionary)
			{
				dictionary3.TryGetValue(item3.Key, out var value4);
				if (value4 != item3.Value)
				{
					throw new InvalidDataException("Gift transaction mismatch");
				}
			}
			flag = true;
			Call(s, "Save", Array.Empty<object>());
			JsonObject jsonObject9 = new JsonObject();
			jsonObject9["code"] = 200;
			jsonObject9["index"] = num2;
			jsonObject9["id"] = num;
			jsonObject9["consume"] = new JsonArray(new JsonObject
			{
				["type"] = "item",
				["subType"] = num,
				["count"] = num3
			});
			jsonObject9["give"] = jsonArray;
			return jsonObject9;
		}
		catch
		{
			Set(s, "info", value2);
			Set(s, "user", value3);
			if (flag)
			{
				try
				{
					Call(s, "Save", Array.Empty<object>());
				}
				catch
				{
					return Error("礼包保存和回滚写入失败，请检查存档备份");
				}
			}
			return Error("礼包使用未完成，已回滚本次扣物和奖励");
		}
	}

	internal static JsonObject Use(object s, JsonObject p)
	{
		lock (Field(s, "stateGate"))
		{
			if (p != null && SpecializedPetRequest(s, p, N(p["id"] ?? p["itemId"], 0)))
			{
				return (JsonObject)Call(s, "UseItemBeforeGiftNameFix", new object[1] { p });
			}
			try
			{
				return ExecuteGift(s, p);
			}
			catch
			{
				return Error("道具资料或请求异常，未完成使用");
			}
		}
	}

	private static JsonObject Rename(object s, JsonObject p)
	{
		if (p == null)
		{
			return Error("改名请求无效");
		}
		int num = N(p["index"]);
		int num2 = N(User(s)["__activeSlot"]);
		JsonObject jsonObject = ActiveRecord(s);
		if (num < 0 || num >= 16 || num != num2 || jsonObject == null || !(p["recordId"] is JsonValue) || !((JsonValue)p["recordId"]).TryGetValue<string>(out string value) || string.IsNullOrEmpty(value) || value != S(jsonObject["_id"]))
		{
			return Error("存档标识不匹配，请重新进入存档");
		}
		if (!(p["name"] is JsonValue) || !((JsonValue)p["name"]).TryGetValue<string>(out string value2) || value2 == null)
		{
			return Error("昵称必须是文本");
		}
		string text = value2;
		foreach (char c in text)
		{
			if (char.IsControl(c))
			{
				return Error("昵称不能包含控制字符");
			}
		}
		value2 = value2.Trim();
		if (value2.Length < 1 || value2.Length > 12)
		{
			return Error("昵称请输入1至12个字符");
		}
		JsonObject value3 = (JsonObject)Info(s).DeepClone();
		JsonObject value4 = (JsonObject)User(s).DeepClone();
		bool flag = false;
		try
		{
			Info(s)["name"] = value2;
			User(s)["name"] = value2;
			string[] array = new string[2] { "p1", "p2" };
			foreach (string propertyName in array)
			{
				JsonObject jsonObject2 = Info(s)[propertyName] as JsonObject;
				JsonObject jsonObject3 = jsonObject[propertyName] as JsonObject;
				if (jsonObject2 != null)
				{
					jsonObject2["name"] = value2;
				}
				if (jsonObject3 != null)
				{
					jsonObject3["name"] = value2;
				}
			}
			flag = true;
			Call(s, "Save", Array.Empty<object>());
			return new JsonObject
			{
				["code"] = 200,
				["name"] = value2,
				["index"] = num,
				["recordId"] = value
			};
		}
		catch
		{
			Set(s, "info", value3);
			Set(s, "user", value4);
			if (flag)
			{
				try
				{
					Call(s, "Save", Array.Empty<object>());
				}
				catch
				{
					return Error("昵称保存和回滚写入失败，请检查存档备份");
				}
			}
			return Error("昵称保存失败，已恢复原昵称");
		}
	}

	internal static JsonObject Route(object s, string route, JsonObject p)
	{
		if (route != "scene.recordHandler.renameLocalRecord")
		{
			return null;
		}
		lock (Field(s, "stateGate"))
		{
			try
			{
				return Rename(s, p);
			}
			catch
			{
				return Error("昵称保存请求异常，未修改昵称");
			}
		}
	}
}
