using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	internal static JsonObject Error(int code, string message)
	{
		return new JsonObject
		{
			["code"] = code,
			["error"] = message
		};
	}

	internal static string ReadString(JsonObject? obj, string key, string fallback)
	{
		JsonNode jsonNode = obj?[key];
		if (jsonNode == null)
		{
			return fallback;
		}
		try
		{
			return jsonNode.GetValue<string>();
		}
		catch
		{
		}
		try
		{
			return jsonNode.GetValue<int>().ToString(CultureInfo.InvariantCulture);
		}
		catch
		{
		}
		try
		{
			return jsonNode.GetValue<long>().ToString(CultureInfo.InvariantCulture);
		}
		catch
		{
		}
		try
		{
			return jsonNode.GetValue<double>().ToString(CultureInfo.InvariantCulture);
		}
		catch
		{
		}
		try
		{
			return jsonNode.GetValue<bool>() ? "true" : "false";
		}
		catch
		{
			return fallback;
		}
	}

	private static double ReadDouble(JsonObject? obj, string key, double fallback)
	{
		JsonNode jsonNode = obj?[key];
		if (jsonNode == null)
		{
			return fallback;
		}
		try
		{
			return jsonNode.GetValue<double>();
		}
		catch
		{
		}
		if (!double.TryParse(ReadString(obj, key, string.Empty), NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static double ReadIndexedDouble(JsonObject? obj, string key, int index, double fallback)
	{
		if (obj == null || obj[key] == null)
		{
			return fallback;
		}
		string[] array = ReadString(obj, key, string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		if (array.Length == 0)
		{
			return fallback;
		}
		if (!double.TryParse(array[Math.Clamp(index, 0, array.Length - 1)], NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static double ReadWeightedDouble(JsonObject? obj, string valueKey, string weightKey, double fallback)
	{
		if (obj == null)
		{
			return fallback;
		}
		double[] array = (from value in ReadString(obj, valueKey, string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select (!double.TryParse(value, NumberStyles.Float, CultureInfo.InvariantCulture, out var result)) ? double.NaN : result into value
			where !double.IsNaN(value) && value >= 0.0
			select value).ToArray();
		if (array.Length == 0)
		{
			return fallback;
		}
		double[] array2 = (from value in ReadString(obj, weightKey, string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select (!double.TryParse(value, NumberStyles.Float, CultureInfo.InvariantCulture, out var result)) ? 0.0 : Math.Max(0.0, result)).ToArray();
		if (array2.Length != array.Length || array2.Sum() <= 0.0)
		{
			return array[0];
		}
		double num = Random.Shared.NextDouble() * array2.Sum();
		for (int num2 = 0; num2 < array.Length; num2++)
		{
			num -= array2[num2];
			if (num < 0.0)
			{
				return array[num2];
			}
		}
		return array[^1];
	}

	internal static string BagKeyForType(string type)
	{
		return type switch
		{
			"1" => "pet", 
			"equipment" => "equip", 
			"amulet" => "magicWeapon", 
			_ => type, 
		};
	}

	private static string PartForType(string type)
	{
		if (!(type == "amulet"))
		{
			if (type == "pet")
			{
				return "pet";
			}
			return type;
		}
		return "amulet";
	}

	private static JsonObject? FindBagItem(JsonObject bag, string entityId, string type, out string bagKey)
	{
		string text = BagKeyForType(type);
		if (bag[text] is JsonObject jsonObject && jsonObject[entityId] is JsonObject result)
		{
			bagKey = text;
			return result;
		}
		string[] array = new string[7] { "equip", "fashion", "magicWeapon", "pet", "wing", "fairy", "title" };
		foreach (string text2 in array)
		{
			if (bag[text2] is JsonObject jsonObject2 && jsonObject2[entityId] is JsonObject result2)
			{
				bagKey = text2;
				return result2;
			}
		}
		bagKey = text;
		return null;
	}

	private static JsonObject? FindEquippedItem(JsonObject equipments, string entityId)
	{
		foreach (KeyValuePair<string, JsonNode> equipment in equipments)
		{
			if (equipment.Value is JsonObject jsonObject && ReadString(jsonObject, "entityId", string.Empty) == entityId)
			{
				return jsonObject;
			}
		}
		return null;
	}

	private JsonObject? FindItemByEntityId(string entityId)
	{
		if (string.IsNullOrWhiteSpace(entityId))
		{
			return null;
		}
		if ((info["p1"]?.AsObject())?["equipments"] is JsonObject jsonObject)
		{
			JsonObject jsonObject2 = FindEquippedItem(jsonObject, entityId);
			if (jsonObject2 != null)
			{
				return jsonObject2;
			}
			if (jsonObject["pet"]?["equipments"] is JsonObject equipments)
			{
				JsonObject jsonObject3 = FindEquippedItem(equipments, entityId);
				if (jsonObject3 != null)
				{
					return jsonObject3;
				}
			}
		}
		if (!(info["bag"] is JsonObject jsonObject4))
		{
			return null;
		}
		string[] array = new string[10] { "equip", "magicWeapon", "rune", "item", "fashion", "pet", "petElf", "wing", "fairy", "title" };
		foreach (string propertyName in array)
		{
			if (jsonObject4[propertyName] is JsonObject jsonObject5 && jsonObject5[entityId] is JsonObject result)
			{
				return result;
			}
		}
		return null;
	}

	private JsonObject? FindPet(string entityId)
	{
		if (info["p1"]?["equipments"]?["pet"] is JsonObject jsonObject && ReadString(jsonObject, "entityId", string.Empty) == entityId)
		{
			return jsonObject;
		}
		return info["bag"]?["pet"]?[entityId]?.AsObject();
	}

	private static void AddItemObjectToBag(JsonObject bag, JsonObject item)
	{
		string text = ReadString(item, "type", ReadString(item, "part", "equipment"));
		string propertyName = BagKeyForType(text);
		JsonObject jsonObject = (JsonObject)(bag[propertyName] = bag[propertyName]?.AsObject() ?? new JsonObject());
		string text2 = ReadString(item, "entityId", $"local_{text}_{Guid.NewGuid():N}");
		item["entityId"] = text2;
		jsonObject[text2] = item;
	}

	// 客户端把"有 entityId 的物品"当成实例化物品；堆叠道具（如雪绒 1020）必须 entityId 为空，
	// 否则 ItemTranspondFashionCmd.fromBagHandler 会走时装分支并提示"必须是同部位的时装"。
	// 把当前宝珠等级同步到身上装备的时装上（脱下/背包里的清零）
	private void RefreshEquippedFashionBaoZhu()
	{
		string[] players = new string[2] { "p1", "p2" };
		foreach (string key in players)
		{
			int level = ReadInt(info[key]?["baoZhu"] as JsonObject, "lv", 0);
			if (info[key]?["equipments"] is JsonObject equips)
			{
				foreach (KeyValuePair<string, JsonNode> pair in equips)
				{
					if (pair.Value is JsonObject item && ReadString(item, "type", string.Empty) == "fashion")
					{
						item["baoZhuLv"] = level;
					}
				}
			}
		}
		if (info["bag"]?["fashion"] is JsonObject bagFashion)
		{
			int bagLevel = ReadInt(info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
			foreach (KeyValuePair<string, JsonNode> pair in bagFashion)
			{
				if (pair.Value is JsonObject item && ReadString(item, "type", string.Empty) == "fashion")
				{
					// 背包里的时装也要显示宝珠等级和属性加成
					item["baoZhuLv"] = bagLevel;
				}
			}
		}
	}

	private void NormalizeFashionExp()
	{
		if (info["bag"]?["fashion"] is JsonObject bagFashion)
		{
			FixFashionExp(bagFashion);
		}
		string[] players = new string[2] { "p1", "p2" };
		foreach (string key in players)
		{
			if (info[key]?["equipments"] is JsonObject equips)
			{
				FixFashionExp(equips);
			}
		}
	}

	private void FixFashionExp(JsonObject container)
	{
		foreach (KeyValuePair<string, JsonNode> pair in container)
		{
			if (!(pair.Value is JsonObject item) || ReadString(item, "type", string.Empty) != "fashion")
			{
				continue;
			}
			int id = ReadInt(item, "id", 0);
			if (id <= 0)
			{
				continue;
			}
			JsonObject? row = FeatureRow("Fashion", id);
			if (row == null)
			{
				continue;
			}
			string grade = ReadString(row, "fashionGrade", "grade1");
			int refineMax = ReadInt(FeatureRow("Common", 1), "fashionRefineMaxLev", 47);
			int fashionExp = Math.Max(0, ReadInt(row, "fashionExp", 0));
			int level0Exp = ReadInt(FeatureRow("FashionGrade", 0), grade, 0);
			int exp = ReadInt(item, "exp", 0);
			// 0 经验，或之前被错误初始化成 0 级基础值（而配置 fashionExp 更大）时，修正为 fashionExp
			if (exp <= 0 || (exp == level0Exp && fashionExp > level0Exp))
			{
				exp = fashionExp;
				item["exp"] = exp;
			}
			item["level"] = FashionLevelOf(grade, exp, refineMax);
			CopyFashionAttributes(item, row);
		}
	}

	// 发给客户端前，用 Fashion.json 修正所有时装的品质/属性（防止旧存档或旧发放逻辑留下 quality=0）
	private void NormalizeClientFashionItems(JsonObject root)
	{
		if (root["bag"]?["fashion"] is JsonObject bagFashion)
		{
			FixClientFashionItems(bagFashion);
			int bagLevel = ReadInt(root["p1"]?["baoZhu"] as JsonObject, "lv", 0);
			foreach (KeyValuePair<string, JsonNode> pair in bagFashion)
			{
				if (pair.Value is JsonObject bagItem)
				{
					bagItem["baoZhuLv"] = bagLevel;
				}
			}
		}
		string[] players = new string[2] { "p1", "p2" };
		foreach (string key in players)
		{
			if (root[key]?["equipments"] is JsonObject equips)
			{
				FixClientFashionItems(equips);
				int level = ReadInt(root[key]?["baoZhu"] as JsonObject, "lv", 0);
				foreach (KeyValuePair<string, JsonNode> pair in equips)
				{
					if (pair.Value is JsonObject item && ReadString(item, "type", string.Empty) == "fashion")
					{
						item["baoZhuLv"] = level;
					}
				}
			}
		}
	}

	private void FixClientFashionItems(JsonObject container)
	{
		foreach (KeyValuePair<string, JsonNode> pair in container)
		{
			if (!(pair.Value is JsonObject item) || ReadString(item, "type", string.Empty) != "fashion")
			{
				continue;
			}
			int id = ReadInt(item, "id", 0);
			if (id <= 0)
			{
				continue;
			}
			CopyFashionAttributes(item, FeatureRow("Fashion", id));
		}
	}

	private void NormalizeClientStackedItems(JsonObject bag)
	{
		if (!(bag["item"] is JsonObject items))
		{
			return;
		}
		foreach (KeyValuePair<string, JsonNode> pair in items)
		{
			if (pair.Value is JsonObject item && ReadInt(item, "id", 0) > 0)
			{
				JsonObject? prop = FeatureRow("Prop", ReadInt(item, "id", 0));
				if (ReadInt(prop, "propType", 0) == 1020)
				{
					// 必须整个字段去掉：客户端用 entityId == null 判断“堆叠道具”，空字符串会当成实例化物品
					item.Remove("entityId");
				}
			}
		}
	}

}
