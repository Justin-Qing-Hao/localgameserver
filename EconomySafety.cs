using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class EconomySafety
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
	}

	private static JsonObject O(JsonNode n)
	{
		return n as JsonObject;
	}

	private static JsonObject Error(string msg)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = msg,
			["error"] = msg
		};
	}

	private static JsonObject Table(object s, string name)
	{
		string path = (string)Field(s, "featureConfigRoot");
		string text = Path.Combine(path, name + ".json");
		if (!File.Exists(text) && File.Exists(Path.Combine(path, "game-config", name + ".json")))
		{
			text = Path.Combine(path, "game-config", name + ".json");
		}
		return JsonNode.Parse((string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })).AsObject();
	}

	private static bool HasSkill(JsonNode list, int skill)
	{
		string[] array = S(list).Split(';');
		foreach (string s in array)
		{
			if (int.TryParse(s, out var result) && result == skill)
			{
				return true;
			}
		}
		return false;
	}

	internal static JsonObject UpgradePetSkill(object state, JsonObject payload, string kind)
	{
		if (payload == null)
		{
			return Error("宠物技能参数无效");
		}
		string text = S(payload["entityId"]);
		if (text.Length == 0)
		{
			text = S(payload["petEntityId"]);
		}
		if (text.Length == 0)
		{
			return Error("请选择当前存档中的宠物");
		}
		JsonObject jsonObject = (JsonObject)Call(state, "FindPet", new object[1] { text });
		if (jsonObject == null)
		{
			return Error("当前存档中没有这只宠物");
		}
		int num = N(payload["skillId"]);
		int num2 = N(jsonObject["level"]);
		if (num <= 0 || num2 < 1)
		{
			return Error("宠物技能或等级无效");
		}
		JsonObject jsonObject2 = O(Table(state, "Pet")[S(jsonObject["id"])]);
		if (jsonObject2 == null)
		{
			return Error("宠物配置缺失，未消耗材料");
		}
		string text2 = "";
		int num3 = 0;
		JsonObject jsonObject3;
		int num4;
		int result;
		int result2;
		if (kind == "passivity")
		{
			jsonObject3 = O(O(jsonObject["skill"])?["passivity"]);
			num4 = N(jsonObject3?[num.ToString()]);
			JsonObject jsonObject4 = O(Table(state, "PetSkill")[num.ToString()]);
			if (jsonObject4 == null || num4 < 1)
			{
				return Error("请先领悟该被动技能");
			}
			if (num4 >= N(jsonObject4["levelMax"]))
			{
				return Error("该被动技能已达到等级上限");
			}
			string[] array = S(jsonObject4["petPerksUpNum"]).Split(';');
			string[] array2 = S(jsonObject4["petLevel"]).Split(';');
			if (num4 >= array.Length || num4 >= array2.Length || !int.TryParse(array[num4], out result) || !int.TryParse(array2[num4], out result2) || result <= 0 || result2 < 1)
			{
				return Error("被动技能升级配置缺失，未消耗材料");
			}
			num3 = N(O(Table(state, "Common")["1"])?["petPerksUp"]);
			if (num3 <= 0)
			{
				return Error("被动技能材料配置缺失，未消耗材料");
			}
		}
		else
		{
			if (!(kind == "pet") && !(kind == "aoyi"))
			{
				return Error("宠物技能升级类型无效");
			}
			int num5 = N(jsonObject2["type"]);
			if (num5 != 1 && num5 != 2)
			{
				return Error("宠物类型配置无效");
			}
			int num6 = (payload.ContainsKey("type") ? N(payload["type"], -1) : (num5 - 1));
			if (num6 != num5 - 1)
			{
				return Error("技能升级类型与当前宠物不符");
			}
			string propertyName = ((num5 == 1) ? "pet" : "horse");
			if (!((kind == "aoyi") ? (N(jsonObject2["aoyiSkill"]) == num) : HasSkill(jsonObject2["skills"], num)))
			{
				return Error("该技能不属于当前宠物");
			}
			jsonObject3 = O(O(jsonObject[(kind == "aoyi") ? "aoyiSkill" : "skill"])?[propertyName]);
			num4 = N(jsonObject3?[num.ToString()]);
			if (num4 < 1)
			{
				return Error("请先领悟该技能");
			}
			JsonObject jsonObject5 = Table(state, "PetSkillLev");
			JsonObject jsonObject6 = O(jsonObject5[num + "_" + num4]);
			if (jsonObject6 == null || N(jsonObject6["isOpen"]) != 1 || O(jsonObject5[num + "_" + (num4 + 1)]) == null)
			{
				return Error("该技能已达到当前等级上限");
			}
			result = N(jsonObject6["consume_count"], -1);
			result2 = N(jsonObject6["petLev"], -1);
			text2 = S(jsonObject6["consume_subType"]);
			if (S(jsonObject6["consume_type"]) != "coin" || text2 != "trialStone" || result <= 0 || result2 < 1)
			{
				return Error("宠物技能升级配置无效，未消耗材料");
			}
		}
		if (num2 < result2)
		{
			return Error("宠物达到" + result2 + "级后才能升级该技能");
		}
		if (num3 > 0)
		{
			if ((int)Call(state, "GetBagItemCount", new object[1] { num3 }) < result)
			{
				return Error("宠物技能升级材料不足");
			}
		}
		else if ((int)Call(state, "GetMoney", new object[1] { text2 }) < result)
		{
			return Error("宠物技能升级所需仙魄不足");
		}
		JsonArray jsonArray = new JsonArray();
		if (num3 > 0)
		{
			Call(state, "ConsumeBagItem", new object[2] { num3, result });
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = num3,
				["count"] = result
			});
		}
		else
		{
			Call(state, "SetMoney", new object[2]
			{
				text2,
				(int)Call(state, "GetMoney", new object[1] { text2 }) - result
			});
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = text2,
				["count"] = result
			});
		}
		jsonObject3[num.ToString()] = num4 + 1;
		Call(state, "SavePetState", new object[1] { jsonObject });
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["pet"] = jsonObject.DeepClone(),
			["skillId"] = num,
			["level"] = num4 + 1,
			["consume"] = jsonArray
		};
	}

	internal static JsonObject ComposeItem(object state, JsonObject payload)
	{
		if (payload == null)
		{
			return Error("合成参数无效");
		}
		if (payload.ContainsKey("count") && (payload["count"] == null || !int.TryParse(S(payload["count"]), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) || result < 1 || result > 999))
		{
			return Error("合成数量必须是1至999的整数，未消耗材料");
		}
		return (JsonObject)Call(state, "ComposeItemBeforeEconomySafety", new object[1] { payload });
	}

	internal static JsonObject EvolvePet(object state, JsonObject payload)
	{
		return Error("本地版暂未实现此进化，未消耗材料");
	}
}
