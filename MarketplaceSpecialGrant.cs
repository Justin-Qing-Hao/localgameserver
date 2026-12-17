using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class MarketplaceSpecialGrant
{

	private static readonly string[] Attributes = new string[10] { "hpMax", "atk", "phyDef", "reHP", "hit", "dodge", "critical", "toughness", "lucky", "guardian" };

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

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
	}

	private static JsonObject Ensure(JsonObject p, string key)
	{
		JsonObject jsonObject = p[key] as JsonObject;
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(p[key] = new JsonObject());
		}
		return jsonObject;
	}

	internal static JsonObject Table(object s, string name)
	{
		if (string.IsNullOrEmpty(name) || name.Contains("/") || name.Contains("\\") || name.Contains(":"))
		{
			throw new ArgumentException("Invalid table name");
		}
		string path = (string)Field(s, "featureConfigRoot");
		string text = name + ".json";
		string path2 = Path.Combine(path, "game-config", text);
		string text2 = Path.Combine(path, text);
		string json;
		if (File.Exists(path2))
		{
			json = File.ReadAllText(path2);
		}
		else
		{
			json = ((!File.Exists(text2)) ? ((string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text2 })) : File.ReadAllText(text2));
		}
		return (JsonNode.Parse(json) as JsonObject) ?? throw new InvalidDataException("Invalid configuration " + name);
	}

	private static bool WingRows(object s, int id, out JsonObject wing, out JsonObject resource)
	{
		object obj = Field(s, "wingCatalog");
		object[] array = new object[3] { id, 1, null };
		bool flag = (bool)obj.GetType().GetMethod("TryGetWing", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(obj, array);
		wing = array[2] as JsonObject;
		object[] array2 = new object[2] { id, null };
		bool flag2 = (bool)obj.GetType().GetMethod("TryGetWingId", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(obj, array2);
		resource = array2[1] as JsonObject;
		return (flag & flag2) && wing != null && resource != null;
	}

	private static int Count(object s, string type)
	{
		return (Info(s)["bag"]?[type] as JsonObject)?.Count ?? 0;
	}

	private static int Capacity(GameState s, string type)
	{
		return RecordHandlerContract.Capacity(s, type);
	}

	internal static string CanGrant(GameState s, string type, int id, int quantity)
	{
		if (id <= 0)
		{
			return "商品配置不存在";
		}
		if (quantity <= 0)
		{
			return "购买数量必须为正整数";
		}
		switch (type)
		{
		case "pet":
		{
			IDictionary dictionary = Field(s, "petDefinitions") as IDictionary;
			IDictionary dictionary2 = Field(s, "petRelations") as IDictionary;
			if (dictionary == null || dictionary2 == null || !dictionary.Contains(id) || !dictionary2.Contains(id))
			{
				return "宠物配置未完整实现";
			}
			if (!(Table(s, "Pet")[id.ToString(CultureInfo.InvariantCulture)] is JsonObject))
			{
				return "宠物原始配置缺失";
			}
			if ((long)Count(s, type) + (long)quantity > Capacity(s, type))
			{
				return "灵宠栏位不足";
			}
			return null;
		}
		case "wing":
		{
			if (quantity != 1)
			{
				return "同一种翅膀只能拥有一件";
			}
			if (!WingRows(s, id, out var _, out var _))
			{
				return "翅膀配置未完整实现";
			}
			if (Call(s, "FindWingById", new object[1] { id }) != null)
			{
				return "已拥有此翅膀";
			}
			return null;
		}
		case "petElf":
		{
			if (!(Table(s, "PetElf")[id.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) || S(jsonObject["part"]) != "petElf" || S(jsonObject["type"]) != "petElf" || N(jsonObject["resourceId"]) <= 0)
			{
				return "真灵配置不存在";
			}
			JsonObject jsonObject2 = Table(s, "PetElfAtt");
			if (!(jsonObject2[N(jsonObject["baseId"]).ToString(CultureInfo.InvariantCulture)] is JsonObject))
			{
				return "真灵基础属性配置不存在";
			}
			int num = N(jsonObject["specialId"], -1);
			if (num > 0 && !(jsonObject2[num.ToString(CultureInfo.InvariantCulture)] is JsonObject))
			{
				return "真灵专属属性配置不存在";
			}
			if ((long)Count(s, type) + (long)quantity > Capacity(s, type))
			{
				return "真灵背包空间不足";
			}
			return null;
		}
		default:
			return "不支持此特殊商品类型";
		}
	}

	internal static JsonObject Grant(GameState s, string type, int id)
	{
		string text = CanGrant(s, type, id, 1);
		if (text != null)
		{
			throw new InvalidOperationException(text);
		}
		string text2 = "mall_" + type + "_" + id.ToString(CultureInfo.InvariantCulture) + "_" + Guid.NewGuid().ToString("N");
		JsonObject jsonObject = new JsonObject
		{
			["type"] = type,
			["subType"] = id,
			["count"] = 1,
			["entityId"] = text2
		};
		switch (type)
		{
		case "pet":
		{
			Call(s, "AddGiveToBag", new object[1] { jsonObject });
			text2 = S(jsonObject["entityId"]);
			if (!(Info(s)["bag"]?["pet"]?[text2] is JsonObject jsonObject5))
			{
				throw new InvalidDataException("Native pet grant did not create an instance");
			}
			jsonObject5["level"] = 1;
			jsonObject5["petEXP"] = 0;
			if (jsonObject5["skill"] is JsonObject jsonObject6)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject6)
				{
					if (!(item.Value is JsonObject jsonObject7))
					{
						continue;
					}
					List<string> list = new List<string>();
					foreach (KeyValuePair<string, JsonNode> item2 in jsonObject7)
					{
						list.Add(item2.Key);
					}
					foreach (string item3 in list)
					{
						jsonObject7[item3] = 1;
					}
				}
			}
			JsonNode jsonNode = Table(s, "Pet")[id.ToString(CultureInfo.InvariantCulture)];
			string[] array = new string[3] { "physical", "bone", "capacity" };
			foreach (string propertyName2 in array)
			{
				string[] array2 = S(jsonNode?[propertyName2]).Split(';');
				if (array2.Length == 2 && int.TryParse(array2[0], out var result) && int.TryParse(array2[1], out var result2) && result <= result2)
				{
					jsonObject5[propertyName2] = Math.Clamp(N(jsonObject5[propertyName2], result), result, result2);
				}
			}
			Call(s, "RecalculatePetFightPower", new object[1] { jsonObject5 });
			jsonObject["data"] = jsonObject5.DeepClone();
			return jsonObject;
		}
		case "wing":
		{
			if (!WingRows(s, id, out var wing, out var resource))
			{
				throw new InvalidDataException("Missing native wing definition");
			}
			JsonObject jsonObject4 = (JsonObject)Call(s, "CreateConfiguredWing", new object[2] { wing, resource });
			jsonObject4["id"] = id;
			jsonObject4["entityId"] = text2;
			jsonObject4["status"] = 0;
			JsonObject value = (JsonObject)Call(s, "BuildClientWing", new object[1] { jsonObject4 });
			Ensure(Ensure(Info(s), "bag"), "wing")[text2] = jsonObject4;
			jsonObject["data"] = value;
			return jsonObject;
		}
		case "petElf":
		{
			JsonObject jsonObject2 = Table(s, "PetElf")[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
			JsonObject jsonObject3 = new JsonObject
			{
				["id"] = id,
				["entityId"] = text2,
				["type"] = "petElf",
				["part"] = "petElf",
				["name"] = S(jsonObject2["name"]),
				["quality"] = N(jsonObject2["quality"]),
				["level"] = 0,
				["exp"] = 0,
				["count"] = 1,
				["fightStatus"] = -1,
				["resourceId"] = N(jsonObject2["resourceId"])
			};
			string[] attributes = Attributes;
			foreach (string propertyName in attributes)
			{
				jsonObject3[propertyName] = 0;
			}
			Ensure(Ensure(Info(s), "bag"), "petElf")[text2] = jsonObject3;
			jsonObject["data"] = jsonObject3.DeepClone();
			return jsonObject;
		}
		default:
			throw new InvalidOperationException("Unsupported special grant");
		}
	}

	private static JsonObject Failure(string message)
	{
		return new JsonObject
		{
			["code"] = 400,
			["message"] = message,
			["msg"] = message
		};
	}

	private static double Attribute(string encoded, int quality, int species)
	{
		string[] array = encoded.Split(';');
		if (!double.TryParse(array[0], NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return 0.0;
		}
		if (array.Length == 1)
		{
			return result;
		}
		string[] array2 = array[1].Split(',');
		if (array2.Length != 2 || !int.TryParse(array2[0], out var result2) || !int.TryParse(array2[1], out var result3))
		{
			throw new InvalidDataException("Unknown PetElfAtt condition");
		}
		return result2 switch
		{
			2 => (quality >= result3) ? result : 0.0, 
			3 => (species == result3) ? result : 0.0, 
			_ => throw new InvalidDataException("Unsupported PetElfAtt condition type"), 
		};
	}

	internal static JsonObject PreparedElf(object s, JsonObject item, JsonObject pet)
	{
		JsonObject jsonObject = (JsonObject)item.DeepClone();
		int num = N(item["id"]);
		JsonNode jsonNode = Table(s, "PetElf")[num.ToString(CultureInfo.InvariantCulture)];
		JsonNode jsonNode2 = Table(s, "Pet")[N(pet["id"]).ToString(CultureInfo.InvariantCulture)];
		int quality = N(pet["quality"], N(jsonNode2?["quality"]));
		int species = N(jsonNode2?["wearELfType"], -1);
		JsonObject jsonObject2 = Table(s, "PetElfAtt");
		JsonNode jsonNode3 = jsonObject2[N(jsonNode["baseId"]).ToString(CultureInfo.InvariantCulture)];
		string[] attributes = Attributes;
		foreach (string propertyName in attributes)
		{
			double basis = Attribute(S(jsonNode3?[propertyName]), quality, species);
			jsonObject[propertyName] = basis==0 ? 0 : (int)(basis + N(item["level"])*N(jsonNode3?[propertyName+"Add"]));
		}
		JsonObject jsonObject3 = new JsonObject();
		JsonNode jsonNode4 = jsonObject2[N(jsonNode["specialId"], -1).ToString(CultureInfo.InvariantCulture)];
		if (jsonNode4 != null)
		{
			string[] attributes2 = Attributes;
			foreach (string propertyName2 in attributes2)
			{
				jsonObject3[propertyName2] = Attribute(S(jsonNode4[propertyName2]), quality, species);
			}
		}
		jsonObject["petElfAtt"] = new JsonObject { ["special"] = jsonObject3 };
		return jsonObject;
	}

	internal static JsonObject TryHandlePetElf(GameState s, string route, JsonObject payload)
	{
		switch (route)
		{
		default:
			if (!(route == "scene.petHandler.freePetElf"))
			{
				bool flag = route == "scene.petHandler.putOnEquip";
				bool flag2 = route == "scene.petHandler.takeOffEquip";
				if ((!flag && !flag2) || payload == null || S(payload["type"]) != "petElf")
				{
					return null;
				}
				string text = S(payload["petEntityId"]);
				string text2 = S(payload["entityId"]);
				if (!(Call(s, "FindPet", new object[1] { text }) is JsonObject jsonObject))
				{
					return Failure("灵宠不存在");
				}
				JsonObject jsonObject2 = Info(s)["bag"]?["petElf"] as JsonObject;
				JsonObject jsonObject3 = jsonObject["equipments"]?["petElf"] as JsonObject;
				if (flag2)
				{
					if (jsonObject3 == null)
					{
						return Failure("未穿戴真灵");
					}
					if (!string.IsNullOrEmpty(text2) && text2 != S(jsonObject3["entityId"]))
					{
						return Failure("真灵穿戴状态已变化，请刷新后重试");
					}
					if (Count(s, "petElf") >= Capacity(s, "petElf"))
					{
						return Failure("真灵背包空间不足");
					}
					if (S(payload["part"]) != "" && S(payload["part"]) != "petElf")
					{
						return Failure("真灵部位不匹配");
					}
					return (JsonObject)Call(s, "TakeOffPetEquip", new object[1] { payload });
				}
				if (jsonObject3 != null && text2 == S(jsonObject3["entityId"]))
				{
					return (JsonObject)Call(s, "PutOnPetEquip", new object[1] { payload });
				}
				if (!(jsonObject2?[text2] is JsonObject jsonObject4) || S(jsonObject4["type"]) != "petElf" || S(jsonObject4["part"]) != "petElf")
				{
					return Failure("真灵不存在");
				}
				JsonObject jsonObject5 = Table(s, "PetElf")[N(jsonObject4["id"]).ToString(CultureInfo.InvariantCulture)] as JsonObject;
				JsonObject jsonObject6 = Table(s, "Pet")[N(jsonObject["id"]).ToString(CultureInfo.InvariantCulture)] as JsonObject;
				if (jsonObject5 == null || jsonObject6 == null)
				{
					return Failure("真灵或灵宠配置缺失");
				}
				if (N(jsonObject["quality"], N(jsonObject6["quality"])) < N(jsonObject5["petQuality"]))
				{
					return Failure("灵宠星级不足，无法穿戴此真灵");
				}
				if (S(payload["part"]) != "" && S(payload["part"]) != "petElf")
				{
					return Failure("真灵部位不匹配");
				}
				JsonObject value = PreparedElf(s, jsonObject4, jsonObject);
				JsonObject originalBag = (JsonObject)jsonObject2.DeepClone();
				JsonObject originalPet = (JsonObject)jsonObject.DeepClone();
				jsonObject2[text2] = value;
				try
				{
					JsonObject jsonObject7 = (JsonObject)Call(s, "PutOnPetEquip", new object[1] { payload });
					if (N(jsonObject7["code"]) != 200)
					{
						RestoreEquip(s, jsonObject, originalPet, originalBag);
					}
					return jsonObject7;
				}
				catch
				{
					RestoreEquip(s, jsonObject, originalPet, originalBag);
					throw;
				}
			}
			goto case "scene.petHandler.refinePetElf";
		case "scene.petHandler.refinePetElf":
		case "scene.petHandler.advancePetElf":
		case "scene.petHandler.rebirthPetElf":
			return s.GrowElf(route,payload);
		}
	}

	private static void RestoreEquip(object s, JsonObject pet, JsonObject originalPet, JsonObject originalBag)
	{
		Info(s)["bag"]["petElf"] = originalBag;
		pet.Clear();
		foreach (KeyValuePair<string, JsonNode> item in originalPet)
		{
			pet[item.Key] = item.Value?.DeepClone();
		}
	}

	internal static int CapacityBeforeLocalBagCapacity(object P_0, string P_1)
	{
		if (P_1 == "petElf")
		{
			return Math.Max(0, N(Info(P_0)["bag"]?["petElfBagMax"], 20));
		}
		if (P_1 == "pet")
		{
			JsonNode jsonNode = Table(P_0, "Common")["1"];
			JsonNode jsonNode2 = Table(P_0, "VIP")[N(Info(P_0)["vip"]?["level"]).ToString(CultureInfo.InvariantCulture)];
			return Math.Max(0, N(jsonNode?["petMaxNum"], 18) + N(jsonNode2?["petPackageNum"]));
		}
		return int.MaxValue;
	}
}
