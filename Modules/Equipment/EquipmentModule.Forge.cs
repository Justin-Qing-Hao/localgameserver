#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class EquipmentModule
{
	private JsonObject EquipmentMutationResponse(JsonObject item, JsonArray consume, int addValue = 0)
	{
		return new JsonObject
		{
			["code"] = 200,
			["equip"] = item.DeepClone(),
			["attr"] = item["attr"]?.DeepClone(),
			["level"] = ReadInt(item, "level", 0),
			["addValue"] = addValue,
			["consume"] = consume,
			["give"] = new JsonArray(),
			["totalSpirit"] = game.Wallet.Get("spirit"),
			["spirit"] = game.Wallet.Get("spirit"),
			["ticket"] = game.Wallet.Get("ticket"),
			["pointTicket"] = game.Wallet.Get("ticket"),
			["yuanbao"] = game.Wallet.Get("yuanbao"),
			["haloMoney"] = game.Wallet.Get("haloMoney"),
			["part"] = ReadString(item, "part", "equipment"),
			["pNum"] = ReadInt(game.info["p1"]?.AsObject(), "pNum", 1)
		};
	}

	private JsonObject FindForgeItem(string entityId) => game.FindItemByEntityId(entityId) ?? game.Pets.FindPetGear(entityId);

	private static int MapAttributeToTarget(JsonObject item, JsonObject source, JsonObject target, string attribute)
	{
		if (!TryReadRange(target, attribute, out var min, out var max))
		{
			return ReadInt(item, attribute, 0);
		}
		if (!TryReadRange(source, attribute, out var min2, out var max2) || min2 == max2)
		{
			return max - max2 + ReadInt(item, attribute, max2);
		}
		double num = (double)(Math.Clamp(ReadInt(item, attribute, min2), min2, max2) - min2) / (double)(max2 - min2);
		return Math.Clamp((int)Math.Floor((double)min + (double)(max - min) * num), min, max);
	}

	private static int[] ParseHoleQualities(JsonObject equipment)
	{
		string text = ReadString(equipment, "hole", "-1");
		if (text == "-1")
		{
			return Array.Empty<int>();
		}
		return ParseIdList(text, ';');
	}

	private static int GetHoleQuality(JsonObject item, int[] holes, int slot)
	{
		return Math.Max((slot >= 0 && slot < holes.Length) ? holes[slot] : 0, ReadInt(item["gemHole"]?.AsObject(), slot.ToString(CultureInfo.InvariantCulture), 0));
	}

	private static bool IsGem(JsonObject prop)
	{
		int num = ReadInt(prop, "propType", 0);
		if (num >= 1201 && num <= 1299)
		{
			return ReadString(prop, "attributeT1", string.Empty) == "equipmentAttr";
		}
		return false;
	}

	private JsonObject MutateEquipment(JsonObject payload, string operation)
	{
		return operation switch
		{
			"reset" => ResetEquipment(payload, singleAttribute: false),
			"resetAttr" => ResetEquipment(payload, singleAttribute: true),
			"confirmReset" => ConfirmResetEquipment(payload),
			"inject" => InjectEquipment(payload),
			"recast" => RecastEquipment(payload),
			"recastSkill" => RecastSkillEquipment(payload),
			"extract" => ExtractEquipment(payload),
			"inherit" => InheritEquipment(payload),
			"lock" => LockEquipment(payload),
			_ => Error(400, "Unsupported equipment operation " + operation),
		};
	}

	private JsonObject ResetEquipment(JsonObject payload, bool singleAttribute)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindForgeItem(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!game.equipmentForgeCatalog.TryGetReset(ReadInt(jsonObject, "id", 0), out JsonObject value2))
		{
			return Error(500, "This equipment has no reset configuration");
		}
		bool petGear = ReadInt(value,"roleConditions",0)==11;
		JsonObject config = value2;
		int num = ReadInt(payload, "type", 0);
		if (singleAttribute)
		{
			config = ParseCommonCost(game.equipmentForgeCatalog.GetCommon(petGear ? "equPetResetSingleAttr" : "equResetSingleAttr", petGear ? "item,101026009,2" : "item,101026008,2"));
		}
		else if (num == 1)
		{
			config = ParseCommonCost(game.equipmentForgeCatalog.GetCommon(petGear ? "equPetReset" : "equReset", petGear ? "item,101026009,1" : "item,101026008,1"));
		}
		char separator = DetectConsumeSeparator(config);
		if (!game.CanConsumeConfigured(config, separator, out string error))
		{
			return Error(500, error);
		}
		JsonObject jsonObject2 = new JsonObject();
		string b = ReadString(payload, "attr", string.Empty);
		string[] equipmentAttributeNames = EquipmentAttributeNames;
		foreach (string text in equipmentAttributeNames)
		{
			if ((!singleAttribute || string.Equals(text, b, StringComparison.Ordinal)) && TryReadRange(value, text, out var min, out var max))
			{
				jsonObject2[text] = WashLimits.Roll(jsonObject, text, min, max) + game.Power.SoulBonus(jsonObject["sealedSoul"] as JsonObject,text);
			}
		}
		if (jsonObject2.Count == 0)
		{
			return Error(400, "No resettable attribute was selected");
		}
		JsonArray consume = game.ConsumeConfigured(config, separator);
		jsonObject["attr"] = jsonObject2;
		if (singleAttribute && !petGear && !EquipmentContract.IsSpiritSlot(ReadString(value,"part","")))
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				jsonObject[item.Key] = item.Value?.DeepClone();
			}
		}
		else
		{
			jsonObject["pendingResetAttr"] = jsonObject2.DeepClone();
		}
		game.SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject3 = EquipmentMutationResponse(jsonObject, consume);
		jsonObject3["attr"] = jsonObject2.DeepClone();
		jsonObject3["isSingle"] = singleAttribute;
		return jsonObject3;
	}

	internal static JsonObject ParseCommonCost(string value)
	{
		string[] array = value.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		return new JsonObject
		{
			["consume_type"] = ((array.Length != 0) ? array[0] : "-1"),
			["consume_subType"] = ((array.Length > 1) ? array[1] : "-1"),
			["consume_count"] = ((array.Length > 2) ? array[2] : "0")
		};
	}

	private JsonObject ConfirmResetEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindForgeItem(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		if (ReadInt(payload, "sure", ReadInt(payload, "confirm", 0)) == 1 && jsonObject["pendingResetAttr"] is JsonObject jsonObject2)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				jsonObject[item.Key] = item.Value?.DeepClone();
			}
			jsonObject.Remove("pendingResetAttr");
		}
		else
		{
			jsonObject.Remove("pendingResetAttr");
			jsonObject.Remove("attr");
		}
		var reply = EquipmentMutationResponse(jsonObject, new JsonArray());
		// 洗练界面用的是临时位置编号，按实体实际所在的角色槽位刷新。背包预览不计入人物战力。
		string part = ReadString(jsonObject, "part", "");
		if (EquipmentContract.IsSpiritSlot(part))
		{
			for (int index = 0; index < 2; index++)
				if (ReferenceEquals(SpiritLoadout(index)?[part], jsonObject))
					RefreshSpiritPower(reply, part, index);
		}
		game.SaveEquipmentMutation(jsonObject);
		return reply;
	}

	private JsonObject InjectEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindForgeItem(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!string.Equals(ReadString(jsonObject, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase) || !game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject _))
		{
			return Error(400, "Only configured equipment can be infused");
		}
		int num = Math.Max(0, ReadInt(jsonObject, "injectLevel", 0));
		int num2 = ReadInt(payload, "injectLevel", num + 1);
		if (num2 != num + 1)
		{
			return Error(400, $"Injection must advance one level at a time (expected {num + 1})");
		}
		int num3 = num2;
		if (!game.equipmentForgeCatalog.TryGetInject(ReadInt(jsonObject, "id", 0), num3, out JsonObject value2))
		{
			return Error(500, $"No injection configuration for level {num3}");
		}
		char separator = DetectConsumeSeparator(value2);
		if (!game.CanConsumeConfigured(value2, separator, out string error))
		{
			return Error(500, error);
		}
		JsonArray consume = game.ConsumeConfigured(value2, separator);
		jsonObject["injectLevel"] = num3;
		game.SaveEquipmentMutation(jsonObject);
		return EquipmentMutationResponse(jsonObject, consume, num3);
	}

	private JsonObject RecastEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = game.FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		JsonObject jsonObject2 = (game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value) ? value : null);
		if (jsonObject2 == null)
		{
			return Error(404, "Equipment configuration was not found");
		}
		string text = ReadString(payload, "attr", ReadString(payload, "attribute", string.Empty));
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing recast attribute");
		}
		if (!EquipmentAttributeNames.Contains(text, StringComparer.Ordinal))
		{
			return Error(400, "Invalid recast attribute " + text);
		}
		string text2 = ReadString(jsonObject2, "recastAttr", string.Empty);
		if (!text2.Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries).Contains(text, StringComparer.Ordinal))
		{
			return Error(400, "Attribute " + text + " cannot be recast on this equipment");
		}
		int value2 = ReadInt(jsonObject2, "roleConditions", 0);
		string value3 = ReadString(jsonObject, "part", ReadString(jsonObject2, "part", "equipment"));
		JsonObject jsonObject3 = jsonObject["recast"]?.AsObject()?.DeepClone().AsObject() ?? new JsonObject();
		JsonObject jsonObject4 = jsonObject3[text]?.AsObject() ?? new JsonObject();
		int num = Math.Max(0, ReadInt(jsonObject4, "level", 0));
		string text3 = $"{value3}_{value2}_{text}_{num}";
		if (!game.equipmentForgeCatalog.TryGetRecast(text3, out JsonObject value4))
		{
			return Error(500, "No recast configuration for " + text3);
		}
		char separator = DetectConsumeSeparator(value4);
		if (!game.CanConsumeConfigured(value4, separator, out string error))
		{
			return Error(500, error);
		}
		JsonArray consume = game.ConsumeConfigured(value4, separator);
		double num2 = ReadWeightedDouble(value4, "expAdd", "probability", 1.0);
		double num3 = Math.Max(0.0, ReadDouble(jsonObject4, "exp", 0.0) + num2);
		int recastExp = game.equipmentForgeCatalog.GetRecastExp(num + 1);
		while (recastExp > 0 && num3 >= (double)recastExp && num < 999)
		{
			num++;
			recastExp = game.equipmentForgeCatalog.GetRecastExp(num + 1);
		}
		if (recastExp == 0) num3 = game.equipmentForgeCatalog.GetRecastExp(num);
		double recastAttributeAdd = game.equipmentForgeCatalog.GetRecastAttributeAdd(text, num, num3);
		jsonObject4["level"] = num;
		jsonObject4["add"] = Math.Round(recastAttributeAdd, 6, MidpointRounding.AwayFromZero);
		jsonObject4["exp"] = Math.Round(num3, 6, MidpointRounding.AwayFromZero);
		jsonObject3[text] = jsonObject4;
		jsonObject["recast"] = jsonObject3;
		game.SaveEquipmentMutation();
		JsonObject jsonObject5 = EquipmentMutationResponse(jsonObject, consume, (int)Math.Round(num2, MidpointRounding.AwayFromZero));
		jsonObject5["expGain"] = num2;
		jsonObject5["recastLevel"] = num;
		jsonObject5["recastAdd"] = jsonObject4["add"]?.DeepClone();
		return jsonObject5;
	}

	private JsonObject RecastSkillEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = game.FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		JsonObject jsonObject2 = (game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value) ? value : null);
		if (jsonObject2 == null)
		{
			return Error(404, "Equipment configuration was not found");
		}
		JsonObject jsonObject3 = jsonObject["recastSkill"]?.AsObject()?.DeepClone().AsObject() ?? new JsonObject();
		int num = ReadInt(payload, "index", 0);
		if (num < 0 || num > 7)
		{
			return Error(400, "Invalid recast skill slot");
		}
		string propertyName = num.ToString(CultureInfo.InvariantCulture);
		JsonObject jsonObject4 = jsonObject3[propertyName]?.AsObject() ?? new JsonObject();
		int num2 = Math.Max(0, ReadInt(jsonObject4, "level", 0));
		string key = $"{ReadString(jsonObject, "part", ReadString(jsonObject2, "part", "equipment"))}_{ReadInt(jsonObject2, "roleConditions", 0)}";
		if (!game.equipmentForgeCatalog.TryGetRecastOpen(key, out JsonObject value2))
		{
			return Error(500, "This equipment has no recast skill configuration");
		}
		int[] array = ParseIdList(ReadString(value2, $"skillId_{num}", string.Empty), ';');
		int num3 = num2 < array.Length ? array[num2] : 0;
		if (num3 <= 0 || !Enumerable.Contains(array, num3))
		{
			return Error(400, "Invalid recast skill");
		}
		int[] array2 = ItemModule.ParseIntRange(ReadString(value2, $"recastLevAll_{num}", string.Empty), ';');
		int num4 = ((array2.Length > num2) ? array2[num2] : 0);
		int total = (jsonObject["recast"] as JsonObject)?.Sum(x=>ReadInt(x.Value as JsonObject,"level",0)) ?? 0;
		if (total<num4) return Error(400,"装备重铸总等级不足，需要"+num4+"级");
		if (num4 <= 0)
		{
			return Error(500, "Recast skill has reached its configured limit");
		}
		jsonObject4["level"] = num2 + 1;
		jsonObject4["skillId"] = num3;
		jsonObject3[propertyName] = jsonObject4;
		jsonObject["recastSkill"] = jsonObject3;
		game.SaveEquipmentMutation();
		JsonObject jsonObject5 = EquipmentMutationResponse(jsonObject, new JsonArray(), 1);
		jsonObject5["level"] = num2 + 1;
		jsonObject5["skillId"] = num3;
		return jsonObject5;
	}

	private JsonObject ExtractEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = game.FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!string.Equals(ReadString(jsonObject, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase) || !game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(400, "Only configured equipment can be extracted");
		}
		int num = ReadInt(payload, "itemId", ReadInt(payload, "propId", ReadInt(payload, "id", 0)));
		int num2 = Math.Clamp(ReadInt(payload, "count", ReadInt(payload, "num", 1)), 1, 999);
		if (!game.equipmentForgeCatalog.TryGetExtractItem(num, out JsonObject value2))
		{
			return Error(400, $"Extract material {num} is not configured");
		}
		if (game.Inventory.Count(num) < num2)
		{
			return Error(500, $"Not enough extract material {num}");
		}
		int id = ReadInt(value, "equExtractId", 0);
		if (!game.equipmentForgeCatalog.TryGetExtract(id, out JsonObject value3))
		{
			return Error(500, "This equipment has no extraction configuration");
		}
		JsonObject jsonObject2 = (JsonObject)(jsonObject["extract"] = jsonObject["extract"]?.AsObject() ?? new JsonObject());
		int i = Math.Max(0, ReadInt(jsonObject2, "level", 0));
		int num3 = ReadInt(value3, "extractLevMax", 32);
		if (num3 <= 0 || i >= num3)
		{
			return Error(400, "Equipment refinement has reached its configured limit");
		}
		int num4 = Math.Max(0, ReadInt(jsonObject2, "exp", 0) + ReadInt(value2, "addExp", 0) * num2);
		for (; i < num3; i++)
		{
			double num5 = ReadIndexedDouble(value3, "extractExp", i, 999999.0);
			if (num5 <= 0.0 || (double)num4 < num5)
			{
				break;
			}
			num4 -= (int)Math.Round(num5, MidpointRounding.AwayFromZero);
		}
		game.Inventory.Consume(num, num2);
		jsonObject2["level"] = i;
		jsonObject2["exp"] = num4;
		game.SaveEquipmentMutation();
		JsonArray consume = new JsonArray
		{
			new JsonObject
			{
				["type"] = "item",
				["subType"] = num,
				["count"] = num2
			}
		};
		return EquipmentMutationResponse(jsonObject, consume, ReadInt(value2, "addExp", 0) * num2);
	}

	private JsonObject InheritEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = game.FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		JsonObject jsonObject2 = game.FindItemByEntityId(ReadString(payload, "targetId", string.Empty));
		if (jsonObject == null || jsonObject2 == null)
		{
			return Error(404, "Source or target equipment was not found");
		}
		if (jsonObject == jsonObject2)
		{
			return Error(400, "Source and target equipment must differ");
		}
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value) || !game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject2, "id", 0), out JsonObject value2))
		{
			return Error(400, "Only configured equipment can inherit refinement");
		}
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		game.NormalizeForgeItem(jsonObject2, initializeBaseAttributes: false);
		if (!string.Equals(ReadString(jsonObject, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase) || !string.Equals(ReadString(jsonObject2, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase))
		{
			return Error(400, "Only configured equipment can inherit refinement");
		}
		string text = ReadString(jsonObject, "part", ReadString(value, "part", string.Empty));
		string b = ReadString(jsonObject2, "part", ReadString(value2, "part", string.Empty));
		if (string.IsNullOrWhiteSpace(text) || !string.Equals(text, b, StringComparison.OrdinalIgnoreCase))
		{
			return Error(400, "Source and target equipment must use the same part");
		}
		int num = ReadInt(jsonObject, "id", 0);
		int num2 = ReadInt(jsonObject2, "id", 0);
		if ((!game.equipmentForgeCatalog.TryGetInherit(num2, out JsonObject value3) || !InheritPairMatches(value3, num, num2)) && (!game.equipmentForgeCatalog.TryGetInherit(num, out value3) || !InheritPairMatches(value3, num2, num)))
		{
			return Error(400, $"Refinement inheritance is not configured for {num}->{num2}");
		}
		char separator = DetectConsumeSeparator(value3);
		if (!game.CanConsumeConfigured(value3, separator, out string error))
		{
			return Error(500, error);
		}
		JsonObject jsonObject3 = jsonObject["extract"]?.AsObject() ?? new JsonObject();
		JsonObject obj = jsonObject2["extract"]?.AsObject() ?? new JsonObject();
		int num3 = ReadInt(jsonObject3, "level", 0);
		int num4 = ReadInt(jsonObject3, "exp", 0);
		if (num3 <= 0 && num4 <= 0)
		{
			return Error(400, "Source equipment has no refinement experience to inherit");
		}
		int num5 = ReadInt(obj, "level", 0);
		int num6 = ReadInt(obj, "exp", 0);
		JsonArray consume = game.ConsumeConfigured(value3, separator);
		jsonObject2["extract"] = jsonObject3.DeepClone();
		jsonObject["extract"] = new JsonObject
		{
			["level"] = num5,
			["exp"] = num6
		};
		game.SaveEquipmentMutation();
		JsonObject jsonObject4 = EquipmentMutationResponse(jsonObject2, consume, num3 + num4);
		jsonObject4["src"] = jsonObject.DeepClone();
		jsonObject4["target"] = jsonObject2.DeepClone();
		return jsonObject4;
	}

	private static bool InheritPairMatches(JsonObject config, int otherId, int configId)
	{
		int num = ReadInt(config, "equId", -1);
		if (num > 0 && otherId != num)
		{
			return false;
		}
		int[] array = ParseIdList(ReadString(config, "refineInheritEquId", string.Empty), ';');
		if (array.Length != 0)
		{
			if (Enumerable.Contains(array, otherId))
			{
				return Enumerable.Contains(array, configId);
			}
			return false;
		}
		return true;
	}

	private JsonObject LockEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = game.FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject _))
		{
			return Error(400, "Only configured equipment can be locked");
		}
		jsonObject["lock"] = ((ReadInt(payload, "lock", ReadInt(payload, "value", 1)) != 0) ? 1 : 0);
		game.SaveEquipmentMutation();
		return EquipmentMutationResponse(jsonObject, new JsonArray());
	}

	private static string ReadNodeString(JsonNode? value, string fallback)
	{
		if (value == null)
		{
			return fallback;
		}
		try
		{
			return value.GetValue<string>();
		}
		catch
		{
			return value.ToJsonString().Trim('"');
		}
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
}
