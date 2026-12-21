using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;

internal static class MarketplaceSpecialGrant
{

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

	private static bool WingRows(GameState s, int id, out JsonObject wing, out JsonObject resource)
	{
		bool found = s.wingCatalog.TryGetWing(id, 1, out wing);
		return s.wingCatalog.TryGetWingId(id, out resource) && found && wing != null && resource != null;
	}

	private static int Count(GameState s, string type)
	{
		return (s.info["bag"]?[type] as JsonObject)?.Count ?? 0;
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
			if (!s.petDefinitions.ContainsKey(id) || !s.petRelations.ContainsKey(id))
			{
				return "宠物配置未完整实现";
			}
			if (!(s.Config.Game("Pet")[id.ToString(CultureInfo.InvariantCulture)] is JsonObject))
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
			if (s.Equipment.FindWingById(id) != null)
			{
				return "已拥有此翅膀";
			}
			return null;
		}
		case "petElf":
		{
			if (!(s.Config.Game("PetElf")[id.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) || S(jsonObject["part"]) != "petElf" || S(jsonObject["type"]) != "petElf" || N(jsonObject["resourceId"]) <= 0)
			{
				return "真灵配置不存在";
			}
			JsonObject jsonObject2 = s.Config.Game("PetElfAtt");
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
			s.Rewards.Grant(jsonObject);
			text2 = S(jsonObject["entityId"]);
			if (!(s.info["bag"]?["pet"]?[text2] is JsonObject jsonObject5))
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
			JsonNode jsonNode = s.Config.Game("Pet")[id.ToString(CultureInfo.InvariantCulture)];
			string[] array = new string[3] { "physical", "bone", "capacity" };
			foreach (string propertyName2 in array)
			{
				string[] array2 = S(jsonNode?[propertyName2]).Split(';');
				if (array2.Length == 2 && int.TryParse(array2[0], out var result) && int.TryParse(array2[1], out var result2) && result <= result2)
				{
					jsonObject5[propertyName2] = Math.Clamp(N(jsonObject5[propertyName2], result), result, result2);
				}
			}
			s.RecalculatePetFightPower(jsonObject5);
			jsonObject["data"] = jsonObject5.DeepClone();
			return jsonObject;
		}
		case "wing":
		{
			if (!WingRows(s, id, out var wing, out var resource))
			{
				throw new InvalidDataException("Missing native wing definition");
			}
			JsonObject jsonObject4 = EquipmentModule.CreateConfiguredWing(wing, resource);
			jsonObject4["id"] = id;
			jsonObject4["entityId"] = text2;
			jsonObject4["status"] = 0;
			JsonObject value = GameState.BuildClientWing(jsonObject4);
			Ensure(Ensure(s.info, "bag"), "wing")[text2] = jsonObject4;
			jsonObject["data"] = value;
			return jsonObject;
		}
		case "petElf":
		{
			JsonObject jsonObject2 = s.Config.Game("PetElf")[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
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
			foreach (string propertyName in PetModule.ElfAttributes)
			{
				jsonObject3[propertyName] = 0;
			}
			Ensure(Ensure(s.info, "bag"), "petElf")[text2] = jsonObject3;
			jsonObject["data"] = jsonObject3.DeepClone();
			return jsonObject;
		}
		default:
			throw new InvalidOperationException("Unsupported special grant");
		}
	}

	internal static int CapacityBeforeLocalBagCapacity(GameState P_0, string P_1)
	{
		if (P_1 == "petElf")
		{
			return Math.Max(0, N(P_0.info["bag"]?["petElfBagMax"], 20));
		}
		if (P_1 == "pet")
		{
			JsonNode jsonNode = P_0.Config.Game("Common")["1"];
			JsonNode jsonNode2 = P_0.Config.Game("VIP")[N(P_0.info["vip"]?["level"]).ToString(CultureInfo.InvariantCulture)];
			return Math.Max(0, N(jsonNode?["petMaxNum"], 18) + N(jsonNode2?["petPackageNum"]));
		}
		return int.MaxValue;
	}
}
