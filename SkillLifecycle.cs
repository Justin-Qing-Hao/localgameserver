using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class SkillLifecycle
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static JsonObject User(object s)
	{
		return (JsonObject)Field(s, "user");
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static JsonObject Err(string t)
	{
		return new JsonObject
		{
			["code"] = 500,
			["error"] = t,
			["msg"] = t
		};
	}

	private static JsonObject Table(object s, string name)
	{
		string path = (string)Field(s, "path");
		return (JsonObject)JsonNode.Parse(File.ReadAllText(Path.GetFullPath(Path.Combine(Path.GetDirectoryName(path), "..", "..", "config", "game-config", name + ".json"))));
	}

	private static JsonObject Record(object s)
	{
		JsonArray jsonArray = User(s)["records"] as JsonArray;
		int num = N(User(s)["__activeSlot"], -1);
		return (jsonArray != null && num >= 0 && num < jsonArray.Count) ? (jsonArray[num] as JsonObject) : null;
	}

	private static JsonObject Selected(object s, JsonObject p, out int index)
	{
		index = N(p?["index"], -1);
		if (Record(s) == null || index < 0 || index > 1)
		{
			return null;
		}
		return Info(s)[(index == 0) ? "p1" : "p2"] as JsonObject;
	}

	private static bool InBattle(object s)
	{
		return Field(s, "activeCopy") is JsonObject;
	}

	private static bool Has(JsonNode list, string id)
	{
		string[] array = (list?.ToString() ?? "").Split(';');
		foreach (string text in array)
		{
			if (text == id)
			{
				return true;
			}
		}
		return false;
	}

	private static JsonObject Entry(JsonObject cfg, string table, int id)
	{
		return cfg[table]?[id.ToString()] as JsonObject;
	}

	private static JsonObject Item(int id, int count)
	{
		return new JsonObject
		{
			["type"] = "item",
			["subType"] = id.ToString(),
			["count"] = count
		};
	}

	private static JsonObject BootRules()
	{
		return (JsonObject)JsonNode.Parse(File.ReadAllText(Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "config", "game-config", "LocalSkillRules.json"))));
	}

	private static bool SameFamily(int id, int baseId)
	{
		return id >= 2001 && id <= 2098 && 2000 + id % 10 == baseId;
	}

	internal static void RestoreLoadout(JsonObject role, int baseId, int jobId)
	{
		JsonObject cfg = BootRules();
		JsonObject jsonObject = Entry(cfg, "roles", jobId);
		if (jsonObject == null || !SameFamily(jobId, baseId))
		{
			throw new InvalidDataException("Unknown saved profession");
		}
		role["charId"] = jobId;
		role["roleBaseId"] = baseId;
		role["jobId"] = jobId;
		int num = (jobId / 10) switch
		{
			209 => 3, 
			208 => 2, 
			202 => 1, 
			_ => (jobId == 2031) ? 4 : 0, 
		};
		role["jobIndex"] = num;
		role["professionType"] = ((jobId != baseId) ? (num + 1) : 0);
		if (role["level"] == null)
		{
			role["level"] = 1;
		}
		if (role["exp"] == null)
		{
			role["exp"] = 0;
		}
		JsonObject jsonObject2 = role["skill"] as JsonObject;
		if (jsonObject2 == null)
		{
			jsonObject2 = (JsonObject)(role["skill"] = new JsonObject());
		}
		string[] array = jsonObject["skills"].ToString().Split(';');
		foreach (string text in array)
		{
			if (int.TryParse(text, out var result) && !jsonObject2.ContainsKey(text))
			{
				jsonObject2[text] = Initial(cfg, result);
			}
		}
	}

	internal static void LoadRole(JsonObject role, int baseId)
	{
		JsonObject cfg = BootRules();
		int num = N(role["jobId"], N(role["charId"], baseId));
		if (Entry(cfg, "roles", num) == null || !SameFamily(num, baseId))
		{
			num = N(role["charId"], baseId);
		}
		if (Entry(cfg, "roles", num) == null || !SameFamily(num, baseId))
		{
			num = baseId;
		}
		RestoreLoadout(role, baseId, num);
	}

	internal static void NormalizeExperience(object s, JsonObject role)
	{
		if (role["level"] == null)
		{
			role["level"] = 1;
		}
		if (role["exp"] == null)
		{
			role["exp"] = 0;
		}
		object obj = Field(s, "expCatalog");
		role["expMax"] = (int)obj.GetType().GetMethod("GetUpgradeExp", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(obj, new object[1] { N(role["level"], 1) });
	}

	private static JsonObject Coin(int count)
	{
		return new JsonObject
		{
			["type"] = "coin",
			["subType"] = "spirit",
			["count"] = count
		};
	}

	private static JsonArray Refund(int n)
	{
		return (n > 0) ? new JsonArray(Coin(n)) : new JsonArray();
	}

	private static int Cost(JsonObject tier)
	{
		if (tier == null || tier["consume_type"]?.ToString() != "coin" || tier["consume_subType"]?.ToString() != "spirit")
		{
			return -1;
		}
		return N(tier["consume_count"], -1);
	}

	private static int Initial(JsonObject cfg, int id)
	{
		return Math.Max(0, N(Entry(cfg, "skills", id)?["initLv"]));
	}

	private static void Bind(object s, JsonObject role, JsonObject cfg)
	{
		ProgressConsistency.Bind(s, role, cfg);
	}

	private static void Persist(object s, JsonObject role, int index)
	{
		if (index == 0)
		{
			Call(s, "SaveActiveRoleLoadout", new object[1] { role });
		}
		if (Record(s)?[(index == 0) ? "p1" : "p2"] is JsonObject jsonObject)
		{
			jsonObject["charId"] = role["charId"]?.DeepClone();
			jsonObject["level"] = role["level"]?.DeepClone();
		}
		Call(s, "Save", Array.Empty<object>());
	}

	internal static void Initialize(object s, JsonObject role)
	{
		JsonObject cfg = Table(s, "LocalSkillRules");
		JsonObject jsonObject = Entry(cfg, "roles", N(role["charId"]));
		if (jsonObject == null)
		{
			throw new InvalidDataException("Role skill rules missing");
		}
		JsonObject jsonObject2 = new JsonObject();
		string[] array = jsonObject["skills"].ToString().Split(';');
		foreach (string text in array)
		{
			if (int.TryParse(text, out var result) && result > 0)
			{
				jsonObject2[text] = Initial(cfg, result);
			}
		}
		role["skill"] = jsonObject2;
		Bind(s, role, cfg);
	}

	internal static JsonObject Upgrade(object s, JsonObject p)
	{
		JsonObject jsonObject = Selected(s, p, out var index);
		if (jsonObject == null)
		{
			return Err("请先选择有效角色");
		}
		int num = N(p["skillId"], -1);
		JsonObject cfg = Table(s, "LocalSkillRules");
		JsonObject jsonObject2 = Entry(cfg, "roles", N(jsonObject["charId"]));
		if (num <= 0 || jsonObject2 == null || !Has(jsonObject2["skills"], num.ToString()))
		{
			return Err("当前职业不能学习此技能");
		}
		if (!(jsonObject["skill"] is JsonObject jsonObject3))
		{
			return Err("技能数据异常");
		}
		int num2 = N(jsonObject3[num.ToString()]);
		if (num2 < 0 || num2 >= 1000)
		{
			return Err("技能等级异常");
		}
		JsonObject jsonObject4 = Table(s, "SkillLev")[num + "_" + (num2 + 1)] as JsonObject;
		int num3 = Cost(jsonObject4);
		int num4 = N(jsonObject4?["roleLev"], -1);
		if (num3 < 0 || num4 < 1)
		{
			return Err("技能已满级或升级配置不存在");
		}
		if (N(jsonObject["level"]) < num4)
		{
			return Err("角色等级不足，需要等级" + num4);
		}
		int num5 = (int)Call(s, "GetMoney", new object[1] { "spirit" });
		if (num5 < num3)
		{
			return Err("灵魂不足");
		}
		Call(s, "SetMoney", new object[2]
		{
			"spirit",
			num5 - num3
		});
		jsonObject3[num.ToString()] = num2 + 1;
		Persist(s, jsonObject, index);
		JsonObject jsonObject5 = new JsonObject();
		jsonObject5["code"] = 200;
		jsonObject5["index"] = index;
		jsonObject5["skillId"] = num;
		jsonObject5["level"] = num2 + 1;
		jsonObject5["role"] = jsonObject.DeepClone();
		jsonObject5["consume"] = new JsonArray(Coin(num3));
		return jsonObject5;
	}

	private static JsonObject Clear(object s, JsonObject p, bool profession)
	{
		JsonObject jsonObject = Selected(s, p, out var index);
		if (jsonObject == null)
		{
			return Err("请先选择有效角色");
		}
		if (InBattle(s))
		{
			return Err("战斗中不能重置技能");
		}
		JsonObject jsonObject2 = Table(s, "LocalSkillRules");
		int num = N(jsonObject["charId"]);
		JsonObject jsonObject3 = Entry(jsonObject2, "roles", num);
		if (jsonObject3 == null)
		{
			return Err("职业配置不存在");
		}
		int num2 = num;
		int num3 = N(jsonObject2["skillResetItem"]);
		int num4 = 1;
		if (profession)
		{
			JsonObject jsonObject4 = Entry(jsonObject2, "roleReset", num);
			num2 = N(jsonObject4?["targetId"]);
			num3 = N(jsonObject4?["consume_subType"]);
			num4 = N(jsonObject4?["consume_count"]);
			if (num2 == num || jsonObject4?["consume_type"]?.ToString() != "item" || num3 <= 0 || num4 <= 0 || Entry(jsonObject2, "roles", num2) == null)
			{
				return Err("当前角色无需重置转职");
			}
			if (jsonObject["secretSkill"] is JsonObject { Count: >0 })
			{
				return Err("此角色有秘籍数据，暂不支持转职重置；未扣道具或修改角色");
			}
		}
		if (num3 <= 0)
		{
			return Err("重置道具配置错误");
		}
		if ((int)Call(s, "GetBagItemCount", new object[1] { num3 }) < num4)
		{
			return Err("重置道具不足");
		}
		JsonObject jsonObject6 = Table(s, "SkillLev");
		if (!(jsonObject["skill"] is JsonObject jsonObject7))
		{
			return Err("技能数据异常");
		}
		JsonObject jsonObject8 = (JsonObject)jsonObject7.DeepClone();
		long num5 = 0L;
		int num6 = 0;
		foreach (KeyValuePair<string, JsonNode> item in jsonObject7)
		{
			if (!int.TryParse(item.Key, out var result) || N(Entry(jsonObject2, "skills", result)?["skillType"]) != 1)
			{
				continue;
			}
			int num7 = N(item.Value, -1);
			if (num7 < 0 || num7 > 1000)
			{
				return Err("技能等级异常，未重置");
			}
			if (num7 > 0)
			{
				num6++;
				for (int i = 1; i <= num7; i++)
				{
					int num8 = Cost(jsonObject6[result + "_" + i] as JsonObject);
					if (num8 < 0)
					{
						return Err("技能返还配置缺失，未扣道具");
					}
					num5 += num8;
				}
			}
			jsonObject8[item.Key] = Initial(jsonObject2, result);
		}
		if (num6 == 0 && !profession)
		{
			return Err("没有需要重置的主动技能");
		}
		int num9 = (int)Call(s, "GetMoney", new object[1] { "spirit" });
		if (num5 > 2000000000 || num9 < 0 || num9 + num5 > 2000000000)
		{
			return Err("灵魂返还后超出上限，未重置");
		}
		if (profession)
		{
			JsonObject jsonObject9 = new JsonObject();
			string[] array = Entry(jsonObject2, "roles", num2)["skills"].ToString().Split(';');
			foreach (string text in array)
			{
				if (int.TryParse(text, out var result2))
				{
					jsonObject9[text] = jsonObject8[text]?.DeepClone() ?? JsonValue.Create(Initial(jsonObject2, result2));
				}
			}
			jsonObject8 = jsonObject9;
		}
		Call(s, "ConsumeBagItem", new object[2] { num3, num4 });
		Call(s, "SetMoney", new object[2]
		{
			"spirit",
			num9 + (int)num5
		});
		jsonObject["skill"] = jsonObject8;
		if (profession)
		{
			jsonObject["charId"] = num2;
			jsonObject["roleBaseId"] = num2;
			jsonObject["jobId"] = num2;
			jsonObject["jobIndex"] = 0;
			jsonObject["professionType"] = 0;
		}
		Bind(s, jsonObject, jsonObject2);
		Persist(s, jsonObject, index);
		JsonObject jsonObject10 = new JsonObject();
		jsonObject10["code"] = 200;
		jsonObject10["index"] = index;
		jsonObject10["role"] = jsonObject.DeepClone();
		jsonObject10["consume"] = new JsonArray(Item(num3, num4));
		jsonObject10["give"] = Refund((int)num5);
		return jsonObject10;
	}

	internal static JsonObject ResetSkills(object s, JsonObject p)
	{
		return Clear(s, p, profession: false);
	}

	internal static JsonObject ResetProfession(object s, JsonObject p)
	{
		return Clear(s, p, profession: true);
	}

	internal static JsonObject ChangeProfession(object s, JsonObject p)
	{
		JsonObject jsonObject = Selected(s, p, out var index);
		if (jsonObject == null)
		{
			return Err("请先选择有效角色");
		}
		if (InBattle(s))
		{
			return Err("战斗中不能转职");
		}
		JsonObject cfg = Table(s, "LocalSkillRules");
		int num = N(p["targetId"], -1);
		int id = N(jsonObject["charId"]);
		JsonObject jsonObject2 = Entry(cfg, "changeJob", id);
		JsonObject jsonObject3 = Entry(cfg, "roles", num);
		if (jsonObject2 == null || N(jsonObject2["isOpen"]) != 1 || !Has(jsonObject2["targetId"], num.ToString()) || jsonObject3 == null)
		{
			return Err("当前职业不能转职到该目标");
		}
		if (N(jsonObject["level"]) < N(jsonObject2["roleLev"]))
		{
			return Err("角色等级不足，需要等级" + N(jsonObject2["roleLev"]));
		}
		int num2 = N(jsonObject2["dungeonId"], -1);
		bool flag = num2 <= 0;
		if (Info(s)["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == num2 && N(item?["passNum"]) > 0)
				{
					flag = true;
				}
			}
		}
		if (!flag)
		{
			return Err("尚未通过转职要求的关卡");
		}
		int num3 = 0;
		int num4 = 0;
		string text = jsonObject2["consume_type"]?.ToString();
		if (text == "item")
		{
			num3 = N(jsonObject2["consume_subType"]);
			num4 = N(jsonObject2["consume_count"]);
			if (num3 <= 0 || num4 <= 0)
			{
				return Err("转职消耗配置错误");
			}
			if ((int)Call(s, "GetBagItemCount", new object[1] { num3 }) < num4)
			{
				return Err("转职材料不足");
			}
		}
		else if (text != "-1")
		{
			return Err("转职消耗配置不支持");
		}
		JsonObject jsonObject4 = new JsonObject();
		JsonObject jsonObject5 = jsonObject["skill"] as JsonObject;
		JsonObject jsonObject6 = Entry(cfg, "roles", id);
		string[] array = jsonObject3["skills"].ToString().Split(';');
		foreach (string text2 in array)
		{
			if (int.TryParse(text2, out var result))
			{
				jsonObject4[text2] = ((Has(jsonObject6?["skills"], text2) && jsonObject5?[text2] != null) ? jsonObject5[text2].DeepClone() : JsonValue.Create(Initial(cfg, result)));
			}
		}
		int num5 = (int)Call(s, "GetBaseRoleId", new object[1] { num });
		int num6 = (int)Call(s, "GetJobIndex", new object[1] { num });
		if (num3 > 0)
		{
			Call(s, "ConsumeBagItem", new object[2] { num3, num4 });
		}
		jsonObject["charId"] = num;
		jsonObject["roleBaseId"] = num5;
		jsonObject["jobId"] = num;
		jsonObject["jobIndex"] = num6;
		jsonObject["professionType"] = num6 + 1;
		jsonObject["skill"] = jsonObject4;
		Bind(s, jsonObject, cfg);
		Persist(s, jsonObject, index);
		JsonObject jsonObject7 = new JsonObject();
		jsonObject7["code"] = 200;
		jsonObject7["index"] = index;
		jsonObject7["jobId"] = num;
		jsonObject7["jobIndex"] = num6;
		jsonObject7["role"] = jsonObject.DeepClone();
		jsonObject7["consume"] = ((num3 > 0) ? new JsonArray(Item(num3, num4)) : new JsonArray());
		jsonObject7["give"] = new JsonArray();
		jsonObject7["info"] = Info(s).DeepClone();
		return jsonObject7;
	}

	private static void BindBeforeProgressFix(object P_0, JsonObject P_1, JsonObject P_2)
	{
		JsonObject jsonObject = P_1["skill"] as JsonObject;
		JsonObject jsonObject2 = (P_1["keyboard"] as JsonObject) ?? new JsonObject();
		JsonObject jsonObject3 = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
		{
			string propertyName = N(item.Value, -1).ToString();
			if (N(jsonObject?[propertyName]) > 0)
			{
				jsonObject3[item.Key] = item.Value?.DeepClone();
			}
		}
		string[] array = (Entry(P_2, "roles", N(P_1["charId"]))?["skills"]?.ToString() ?? "").Split(';');
		foreach (string text in array)
		{
			if (int.TryParse(text, out var result) && N(jsonObject?[text]) > 0)
			{
				switch (N(Entry(P_2, "skills", result)?["skillType"]))
				{
				case 2:
					jsonObject3["SkillPassive"] = result;
					break;
				case 3:
					jsonObject3["skillXp"] = result;
					break;
				}
			}
		}
		P_1["keyboard"] = jsonObject3;
		P_1["takeSkills"] = (JsonObject)Call(P_0, "BuildTakeSkillsSnapshot", new object[1] { jsonObject3 });
	}
}
