using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject ResolveGem(JsonObject payload)
	{
		return ResolveConfiguredItem(payload, ResolveKind.Gem);
	}

	private JsonObject ResolveHaloItem(JsonObject payload)
	{
		return ResolveConfiguredItem(payload, ResolveKind.HaloItem);
	}

	private JsonObject ResolveSecretItem(JsonObject payload)
	{
		return ResolveConfiguredItem(payload, ResolveKind.SecretItem);
	}

	private JsonObject ResolveConfiguredItem(JsonObject payload, ResolveKind kind)
	{
		int num = ReadInt(payload, "itemId", ReadInt(payload, "propId", ReadInt(payload, "id", 0)));
		int num2 = Math.Clamp(ReadInt(payload, "count", ReadInt(payload, "num", 1)), 1, 999);
		if (num <= 0)
		{
			return Error(400, "Missing itemId");
		}
		if (!equipmentForgeCatalog.TryGetResolve((int)kind, num, out JsonObject value))
		{
			return Error(400, $"Item {num} is not configured for resolution");
		}
		if (kind == ResolveKind.Gem && ReadInt(value, "isResolve", 0) != 1)
		{
			return Error(500, "This gem cannot be resolved");
		}
		if (GetBagItemCount(num) < num2)
		{
			return Error(500, $"Not enough item {num}");
		}
		JsonArray value2 = new JsonArray
		{
			new JsonObject
			{
				["type"] = "item",
				["subType"] = num,
				["count"] = num2
			}
		};
		JsonObject jsonObject = new JsonObject();
		int num3 = 0;
		checked
		{
			switch (kind)
			{
			case ResolveKind.Gem:
			{
				int[] array = ParseIntRange(ReadString(value, "num", string.Empty), ';');
				if (array.Length == 0 || array[0] <= 0)
				{
					return Error(500, $"Resolution output for {num} is invalid");
				}
				int num6 = array[0] * num2;
				int num7 = ((array.Length > 1) ? array[1] : array[0]) * num2;
				if (num7 < num6)
				{
					int num8 = num7;
					num7 = num6;
					num6 = num8;
				}
				num3 = Random.Shared.Next(num6, num7 + 1);
				int num9 = ReadInt(value, "propId", 0);
				if (num9 <= 0)
				{
					return Error(500, $"Resolution output for {num} is missing");
				}
				jsonObject = new JsonObject
				{
					["type"] = "item",
					["subType"] = num9,
					["count"] = num3
				};
				break;
			}
			case ResolveKind.HaloItem:
			{
				int num5 = ReadInt(value, "haloId", -1);
				if (num5 > 0 && !IsHaloActive(num5))
				{
					return Error(500, $"Halo {num5} is not active");
				}
				num3 = Math.Max(0, ReadInt(value, "haloMoney", 0)) * num2;
				if (num3 <= 0)
				{
					return Error(500, $"Resolution output for {num} is invalid");
				}
				SetMoney("haloMoney", GetMoney("haloMoney") + num3);
				jsonObject = new JsonObject
				{
					["type"] = "coin",
					["subType"] = "haloMoney",
					["count"] = num3
				};
				break;
			}
			case ResolveKind.SecretItem:
			{
				num3 = Math.Max(0, ReadInt(value, "count", 0)) * num2;
				int num4 = ReadInt(value, "subType", 0);
				if (num3 <= 0 || num4 <= 0)
				{
					return Error(500, $"Resolution output for {num} is invalid");
				}
				jsonObject = new JsonObject
				{
					["type"] = ReadString(value, "type", "item"),
					["subType"] = num4,
					["count"] = num3
				};
				break;
			}
			}
			ConsumeBagItem(num, num2);
			if (!(ReadString(jsonObject, "type", "item") == "coin"))
			{
				AddGiveToBag(jsonObject);
			}
			Save();
			return new JsonObject
			{
				["code"] = 200,
				["itemId"] = num,
				["count"] = num2,
				["consume"] = value2,
				["give"] = new JsonArray { jsonObject.DeepClone() },
				["outputCount"] = num3,
				["haloMoney"] = GetMoney("haloMoney"),
				["totalSpirit"] = GetMoney("spirit"),
				["spirit"] = GetMoney("spirit"),
				["ticket"] = GetMoney("ticket"),
				["pointTicket"] = GetMoney("ticket"),
				["yuanbao"] = GetMoney("yuanbao")
			};
		}
	}

	private bool IsHaloActive(int haloId)
	{
		return (info["halo"]?["bag"]?.AsObject())?[haloId.ToString(CultureInfo.InvariantCulture)] is JsonObject;
	}

	private static int[] ParseIntRange(string value, char separator)
	{
		return (from part in value.Split(separator, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select int.TryParse(part, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0 into id
			where id > 0
			select id).ToArray();
	}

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
			["totalSpirit"] = GetMoney("spirit"),
			["spirit"] = GetMoney("spirit"),
			["ticket"] = GetMoney("ticket"),
			["pointTicket"] = GetMoney("ticket"),
			["yuanbao"] = GetMoney("yuanbao"),
			["haloMoney"] = GetMoney("haloMoney"),
			["part"] = ReadString(item, "part", "equipment"),
			["pNum"] = ReadInt(info["p1"]?.AsObject(), "pNum", 1)
		};
	}

	private JsonObject FindForgeItem(string entityId) => FindItemByEntityId(entityId) ?? FindPetGear(entityId);

	private void SaveEquipmentMutation(JsonObject gear = null)
	{
		if (gear?.Parent?.Parent is JsonObject owner && owner["equipments"] == gear.Parent &&
			gear["part"]?.ToString() is "armet" or "armour" or "glove" or "caliga")
			RecalculatePetFightPower(owner);
		if (info["p1"] is JsonObject p)
		{
			SaveActiveRoleLoadout(p);
		}
		Save();
	}

	internal int GetBagItemCount(int id)
	{
		if (id <= 0 || !(info["bag"]?["item"] is JsonObject source))
		{
			return 0;
		}
		int num = 0;
		foreach (JsonObject item in source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>())
		{
			if (ReadInt(item, "id", 0) == id)
			{
				num = checked(num + Math.Max(0, ReadInt(item, "count", 0)));
			}
		}
		return num;
	}

	internal void ConsumeBagItem(int id, int count)
	{
		if (count <= 0 || !(info["bag"]?["item"] is JsonObject jsonObject))
		{
			return;
		}
		int num = count;
		KeyValuePair<string, JsonNode>[] array = jsonObject.ToArray();
		for (int i = 0; i < array.Length; i++)
		{
			KeyValuePair<string, JsonNode> keyValuePair = array[i];
			if (keyValuePair.Value is JsonObject jsonObject2 && ReadInt(jsonObject2, "id", 0) == id)
			{
				int num2 = Math.Max(0, ReadInt(jsonObject2, "count", 0));
				int num3 = Math.Min(num2, num);
				int num4 = num2 - num3;
				if (num4 == 0)
				{
					jsonObject.Remove(keyValuePair.Key);
				}
				else
				{
					jsonObject2["count"] = num4;
				}
				num -= num3;
				if (num == 0)
				{
					return;
				}
			}
		}
		throw new InvalidOperationException($"Bag item {id} changed during consumption");
	}

	private static string[] SplitConfig(JsonObject config, string key, char separator)
	{
		return ReadString(config, key, string.Empty).Split(separator, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
	}

	private static int[] ParseIdList(string value, char separator)
	{
		return (from part in value.Split(separator, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select int.TryParse(part, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0 into id
			where id > 0
			select id).ToArray();
	}

	private static int ParsePositiveInt(string value)
	{
		if (!int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return 0;
		}
		return Math.Max(0, result);
	}

	private static bool TryReadRange(JsonObject config, string key, out int min, out int max)
	{
		min = (max = 0);
		if (config[key] == null)
		{
			return false;
		}
		int[] array = (from value in ReadString(config, key, "0").Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select double.TryParse(value, NumberStyles.Float, CultureInfo.InvariantCulture, out var result) ? ((int)Math.Round(result, MidpointRounding.AwayFromZero)) : 0).ToArray();
		if (array.Length == 0)
		{
			return false;
		}
		min = array[0];
		max = ((array.Length > 1) ? array[1] : min);
		if (min > max)
		{
			int num = max;
			int num2 = min;
			min = num;
			max = num2;
		}
		return true;
	}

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

	private static int GetInlaidItemId(JsonNode? node)
	{
		if (node is JsonObject obj)
		{
			return ReadInt(obj, "id", 0);
		}
		return ReadNodeInt(node, 0);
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

	private void NormalizeForgeEquipmentState()
	{
		NormalizeForgeEquipmentTree(info["p1"]?["equipments"]?.AsObject());
		if (info["roleLoadouts"] is JsonObject source)
		{
			foreach (JsonObject item in source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>())
			{
				NormalizeForgeEquipmentTree(item["equipments"]?.AsObject());
			}
		}
		if (!(info["bag"]?["equip"] is JsonObject source2))
		{
			return;
		}
		foreach (JsonObject item2 in source2.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>())
		{
			NormalizeForgeItem(item2, initializeBaseAttributes: true);
		}
	}

	private void NormalizeForgeEquipmentTree(JsonObject? equipments)
	{
		if (equipments == null)
		{
			return;
		}
		foreach (KeyValuePair<string, JsonNode> equipment in equipments)
		{
			if (equipment.Value is JsonObject item)
			{
				NormalizeForgeItem(item, initializeBaseAttributes: true);
			}
		}
	}

	private void NormalizeForgeItem(JsonObject item, bool initializeBaseAttributes)
	{
		int num = ReadInt(item, "id", 0);
		if (!equipmentForgeCatalog.TryGetEquipment(num, out JsonObject value))
		{
			return;
		}
		int num2 = ReadInt(item, "forgeSchemaVersion", 0);
		bool flag = num2 < 1;
		string text = ReadString(item, "entityId", string.Empty);
		bool flag2 = flag && (text.StartsWith("local_role_", StringComparison.Ordinal) || text.StartsWith("mall_", StringComparison.Ordinal) || text.StartsWith("local_equipment_", StringComparison.Ordinal));
		item["type"] = "equipment";
		item["part"] = ReadString(item, "part", ReadString(value, "part", "equipment"));
		item["name"] = ReadString(item, "name", ReadString(value, "name", string.Empty));
		int num3 = ReadInt(value, "quality", 1);
		int num4 = ReadInt(item, "quality", 0);
		item["quality"] = ((flag2 || num4 <= 0) ? num3 : num4);
		if (string.IsNullOrWhiteSpace(text))
		{
			item["entityId"] = $"local_equipment_{num}_{Guid.NewGuid():N}";
		}
		item["inlay"] = item["inlay"]?.AsObject() ?? new JsonObject();
		item["gemHole"] = item["gemHole"]?.AsObject() ?? new JsonObject();
		item["recast"] = item["recast"]?.AsObject() ?? new JsonObject();
		item["recastSkill"] = item["recastSkill"]?.AsObject() ?? new JsonObject();
		item["extract"] = item["extract"]?.AsObject() ?? new JsonObject();
		if (flag2)
		{
			int num5 = Math.Max(0, ReadInt(item, "level", 0));
			item["level"] = ((num5 >= 30) ? (num5 - 30) : num5);
		}
		int max = Math.Max(0, ReadInt(value, "refineMax", ReadInt(item, "level", 0)));
		item["level"] = Math.Clamp(ReadInt(item, "level", 0), 0, max);
		if (initializeBaseAttributes & flag2)
		{
			string[] equipmentAttributeNames = EquipmentAttributeNames;
			foreach (string text2 in equipmentAttributeNames)
			{
				item[text2] = (TryReadRange(value, text2, out var min, out var max2) ? ((int)Math.Round((double)(min + max2) / 2.0, MidpointRounding.AwayFromZero)) : 0);
			}
		}
		else if (initializeBaseAttributes)
		{
			string[] equipmentAttributeNames = EquipmentAttributeNames;
			foreach (string text3 in equipmentAttributeNames)
			{
				if (item[text3] == null)
				{
					item[text3] = (TryReadRange(value, text3, out var min2, out var max3) ? ((int)Math.Round((double)(min2 + max3) / 2.0, MidpointRounding.AwayFromZero)) : 0);
				}
			}
		}
		if (num2 < 3)
		{
			NormalizeRecastState(item);
		}
		item["forgeSchemaVersion"] = 3;
	}

	private void NormalizeRecastState(JsonObject item)
	{
		if (!(item["recast"] is JsonObject source))
		{
			return;
		}
		KeyValuePair<string, JsonNode>[] array = source.ToArray();
		for (int i = 0; i < array.Length; i++)
		{
			KeyValuePair<string, JsonNode> keyValuePair = array[i];
			if (keyValuePair.Value is JsonObject jsonObject)
			{
				int num = Math.Max(0, ReadInt(jsonObject, "level", 0));
				double num2 = Math.Max(0.0, ReadDouble(jsonObject, "exp", 0.0));
				int floor = equipmentForgeCatalog.GetRecastExp(num);
                if (num2 < floor) num2 += floor;
                jsonObject["exp"] = Math.Round(num2, 6, MidpointRounding.AwayFromZero);
				jsonObject["add"] = equipmentForgeCatalog.GetRecastAttributeAdd(keyValuePair.Key, num, num2);
			}
		}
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
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!equipmentForgeCatalog.TryGetReset(ReadInt(jsonObject, "id", 0), out JsonObject value2))
		{
			return Error(500, "This equipment has no reset configuration");
		}
		bool petGear = ReadInt(value,"roleConditions",0)==11;
		JsonObject config = value2;
		int num = ReadInt(payload, "type", 0);
		if (singleAttribute)
		{
			config = ParseCommonCost(equipmentForgeCatalog.GetCommon(petGear ? "equPetResetSingleAttr" : "equResetSingleAttr", petGear ? "item,101026009,2" : "item,101026008,2"));
		}
		else if (num == 1)
		{
			config = ParseCommonCost(equipmentForgeCatalog.GetCommon(petGear ? "equPetReset" : "equReset", petGear ? "item,101026009,1" : "item,101026008,1"));
		}
		char separator = DetectConsumeSeparator(config);
		if (!CanConsumeConfigured(config, separator, out string error))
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
				jsonObject2[text] = Random.Shared.Next(min, max + 1) + SoulBonus(jsonObject["sealedSoul"] as JsonObject,text);
			}
		}
		if (jsonObject2.Count == 0)
		{
			return Error(400, "No resettable attribute was selected");
		}
		JsonArray consume = ConsumeConfigured(config, separator);
		jsonObject["attr"] = jsonObject2;
		if (singleAttribute && !petGear)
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
		SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject3 = EquipmentMutationResponse(jsonObject, consume);
		jsonObject3["attr"] = jsonObject2.DeepClone();
		jsonObject3["isSingle"] = singleAttribute;
		return jsonObject3;
	}

	private static JsonObject ParseCommonCost(string value)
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
		SaveEquipmentMutation(jsonObject);
		return EquipmentMutationResponse(jsonObject, new JsonArray());
	}

	private JsonObject InjectEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindForgeItem(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!string.Equals(ReadString(jsonObject, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase) || !equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject _))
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
		if (!equipmentForgeCatalog.TryGetInject(ReadInt(jsonObject, "id", 0), num3, out JsonObject value2))
		{
			return Error(500, $"No injection configuration for level {num3}");
		}
		char separator = DetectConsumeSeparator(value2);
		if (!CanConsumeConfigured(value2, separator, out string error))
		{
			return Error(500, error);
		}
		JsonArray consume = ConsumeConfigured(value2, separator);
		jsonObject["injectLevel"] = num3;
		SaveEquipmentMutation(jsonObject);
		return EquipmentMutationResponse(jsonObject, consume, num3);
	}

	private JsonObject RecastEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		JsonObject jsonObject2 = (equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value) ? value : null);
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
		if (!equipmentForgeCatalog.TryGetRecast(text3, out JsonObject value4))
		{
			return Error(500, "No recast configuration for " + text3);
		}
		char separator = DetectConsumeSeparator(value4);
		if (!CanConsumeConfigured(value4, separator, out string error))
		{
			return Error(500, error);
		}
		JsonArray consume = ConsumeConfigured(value4, separator);
		double num2 = ReadWeightedDouble(value4, "expAdd", "probability", 1.0);
		double num3 = Math.Max(0.0, ReadDouble(jsonObject4, "exp", 0.0) + num2);
		int recastExp = equipmentForgeCatalog.GetRecastExp(num + 1);
		while (recastExp > 0 && num3 >= (double)recastExp && num < 999)
		{
			num++;
			recastExp = equipmentForgeCatalog.GetRecastExp(num + 1);
		}
		if (recastExp == 0) num3 = equipmentForgeCatalog.GetRecastExp(num);
		double recastAttributeAdd = equipmentForgeCatalog.GetRecastAttributeAdd(text, num, num3);
		jsonObject4["level"] = num;
		jsonObject4["add"] = Math.Round(recastAttributeAdd, 6, MidpointRounding.AwayFromZero);
		jsonObject4["exp"] = Math.Round(num3, 6, MidpointRounding.AwayFromZero);
		jsonObject3[text] = jsonObject4;
		jsonObject["recast"] = jsonObject3;
		SaveEquipmentMutation();
		JsonObject jsonObject5 = EquipmentMutationResponse(jsonObject, consume, (int)Math.Round(num2, MidpointRounding.AwayFromZero));
		jsonObject5["expGain"] = num2;
		jsonObject5["recastLevel"] = num;
		jsonObject5["recastAdd"] = jsonObject4["add"]?.DeepClone();
		return jsonObject5;
	}

	private JsonObject RecastSkillEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		JsonObject jsonObject2 = (equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value) ? value : null);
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
		if (!equipmentForgeCatalog.TryGetRecastOpen(key, out JsonObject value2))
		{
			return Error(500, "This equipment has no recast skill configuration");
		}
		int[] array = ParseIdList(ReadString(value2, $"skillId_{num}", string.Empty), ';');
		int num3 = num2 < array.Length ? array[num2] : 0;
		if (num3 <= 0 || !Enumerable.Contains(array, num3))
		{
			return Error(400, "Invalid recast skill");
		}
		int[] array2 = ParseIntRange(ReadString(value2, $"recastLevAll_{num}", string.Empty), ';');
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
		SaveEquipmentMutation();
		JsonObject jsonObject5 = EquipmentMutationResponse(jsonObject, new JsonArray(), 1);
		jsonObject5["level"] = num2 + 1;
		jsonObject5["skillId"] = num3;
		return jsonObject5;
	}

	private JsonObject ExtractEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		JsonObject jsonObject = FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!string.Equals(ReadString(jsonObject, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase) || !equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(400, "Only configured equipment can be extracted");
		}
		int num = ReadInt(payload, "itemId", ReadInt(payload, "propId", ReadInt(payload, "id", 0)));
		int num2 = Math.Clamp(ReadInt(payload, "count", ReadInt(payload, "num", 1)), 1, 999);
		if (!equipmentForgeCatalog.TryGetExtractItem(num, out JsonObject value2))
		{
			return Error(400, $"Extract material {num} is not configured");
		}
		if (GetBagItemCount(num) < num2)
		{
			return Error(500, $"Not enough extract material {num}");
		}
		int id = ReadInt(value, "equExtractId", 0);
		if (!equipmentForgeCatalog.TryGetExtract(id, out JsonObject value3))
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
		ConsumeBagItem(num, num2);
		jsonObject2["level"] = i;
		jsonObject2["exp"] = num4;
		SaveEquipmentMutation();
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
		JsonObject jsonObject = FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		JsonObject jsonObject2 = FindItemByEntityId(ReadString(payload, "targetId", string.Empty));
		if (jsonObject == null || jsonObject2 == null)
		{
			return Error(404, "Source or target equipment was not found");
		}
		if (jsonObject == jsonObject2)
		{
			return Error(400, "Source and target equipment must differ");
		}
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value) || !equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject2, "id", 0), out JsonObject value2))
		{
			return Error(400, "Only configured equipment can inherit refinement");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		NormalizeForgeItem(jsonObject2, initializeBaseAttributes: false);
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
		if ((!equipmentForgeCatalog.TryGetInherit(num2, out JsonObject value3) || !InheritPairMatches(value3, num, num2)) && (!equipmentForgeCatalog.TryGetInherit(num, out value3) || !InheritPairMatches(value3, num2, num)))
		{
			return Error(400, $"Refinement inheritance is not configured for {num}->{num2}");
		}
		char separator = DetectConsumeSeparator(value3);
		if (!CanConsumeConfigured(value3, separator, out string error))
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
		JsonArray consume = ConsumeConfigured(value3, separator);
		jsonObject2["extract"] = jsonObject3.DeepClone();
		jsonObject["extract"] = new JsonObject
		{
			["level"] = num5,
			["exp"] = num6
		};
		SaveEquipmentMutation();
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
		JsonObject jsonObject = FindItemByEntityId(ReadString(payload, "entityId", string.Empty));
		if (jsonObject == null)
		{
			return Error(404, "Equipment was not found");
		}
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject _))
		{
			return Error(400, "Only configured equipment can be locked");
		}
		jsonObject["lock"] = ((ReadInt(payload, "lock", ReadInt(payload, "value", 1)) != 0) ? 1 : 0);
		SaveEquipmentMutation();
		return EquipmentMutationResponse(jsonObject, new JsonArray());
	}

	private bool CanConsumeConfigured(JsonObject config, char separator, out string error)
	{
		error = string.Empty;
		(string, string, int)[] array = EnumerateConfiguredCosts(config, separator).ToArray();
		Dictionary<string, int> dictionary = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
		Dictionary<int, int> dictionary2 = new Dictionary<int, int>();
		(string, string, int)[] array2 = array;
		for (int i = 0; i < array2.Length; i++)
		{
			(string, string, int) tuple = array2[i];
			if (tuple.Item3 <= 0 || tuple.Item1 == "-1")
			{
				continue;
			}
			if (tuple.Item1.Equals("coin", StringComparison.OrdinalIgnoreCase))
			{
				dictionary.TryAdd(tuple.Item2, GetMoney(tuple.Item2));
			}
			else if (tuple.Item1.Equals("item", StringComparison.OrdinalIgnoreCase))
			{
				int[] array3 = ParseIdList(tuple.Item2, '+');
				foreach (int num in array3)
				{
					dictionary2.TryAdd(num, GetBagItemCount(num));
				}
			}
		}
		array2 = array;
		for (int i = 0; i < array2.Length; i++)
		{
			(string, string, int) tuple2 = array2[i];
			if (tuple2.Item3 <= 0 || tuple2.Item1 == "-1")
			{
				continue;
			}
			if (tuple2.Item1.Equals("coin", StringComparison.OrdinalIgnoreCase))
			{
				int num2 = dictionary[tuple2.Item2];
				if (num2 < tuple2.Item3)
				{
					error = "Not enough " + tuple2.Item2;
					return false;
				}
				dictionary[tuple2.Item2] = num2 - tuple2.Item3;
			}
			else
			{
				if (!tuple2.Item1.Equals("item", StringComparison.OrdinalIgnoreCase))
				{
					continue;
				}
				int num3 = tuple2.Item3;
				int[] array3 = ParseIdList(tuple2.Item2, '+');
				foreach (int key in array3)
				{
					int num4 = dictionary2[key];
					int num5 = Math.Min(num3, num4);
					dictionary2[key] = num4 - num5;
					num3 -= num5;
					if (num3 == 0)
					{
						break;
					}
				}
				if (num3 > 0)
				{
					error = "Not enough material (" + tuple2.Item2 + ")";
					return false;
				}
			}
		}
		return true;
	}

	private JsonArray ConsumeConfigured(JsonObject config, char separator)
	{
		JsonArray jsonArray = new JsonArray();
		foreach (var (text, text2, num) in EnumerateConfiguredCosts(config, separator))
		{
			if (num <= 0)
			{
				continue;
			}
			switch (text)
			{
			case "coin":
				SetMoney(text2, GetMoney(text2) - num);
				jsonArray.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = text2,
					["count"] = num
				});
				break;
			case "item":
			{
				int num2 = num;
				int[] array = ParseIdList(text2, '+');
				foreach (int num3 in array)
				{
					int num4 = Math.Min(num2, GetBagItemCount(num3));
					if (num4 > 0)
					{
						ConsumeBagItem(num3, num4);
						jsonArray.Add(new JsonObject
						{
							["type"] = "item",
							["subType"] = num3,
							["count"] = num4
						});
						num2 -= num4;
						if (num2 == 0)
						{
							break;
						}
					}
				}
				break;
			}
			}
		}
		return jsonArray;
	}

	private static IEnumerable<(string Type, string SubType, int Count)> EnumerateConfiguredCosts(JsonObject config, char separator)
	{
		string text = ReadString(config, "consume_type", string.Empty);
		string[] types = SplitConfig(config, "consume_type", separator);
		string[] subTypes = SplitConfig(config, "consume_subType", separator);
		string[] counts = SplitConfig(config, "consume_count", separator);
		if (types.Length == 1 && subTypes.Length > 1 && !text.Contains(separator))
		{
			for (int i = 0; i < subTypes.Length; i++)
			{
				yield return (Type: types[0], SubType: subTypes[i], Count: (i < counts.Length) ? ParsePositiveInt(counts[i]) : 0);
			}
		}
		else
		{
			for (int i = 0; i < types.Length; i++)
			{
				yield return (Type: types[i], SubType: (i < subTypes.Length) ? subTypes[i] : string.Empty, Count: (i < counts.Length) ? ParsePositiveInt(counts[i]) : 0);
			}
		}
	}

	private static char DetectConsumeSeparator(JsonObject config)
	{
		if (!ReadString(config, "consume_type", string.Empty).Contains(';'))
		{
			return ',';
		}
		return ';';
	}

	private JsonObject RoleLoadouts()
	{
		JsonObject jsonObject = info["roleLoadouts"] as JsonObject;
		if (jsonObject == null)
		{
			jsonObject = new JsonObject();
			info["roleLoadouts"] = jsonObject;
		}
		return jsonObject;
	}

	internal void SaveActiveRoleLoadout(JsonObject p1)
	{
		int num = ReadInt(p1, "roleBaseId", GetBaseRoleId(ReadInt(p1, "charId", 2001)));
		if ((num >= 2001 && num <= 2008) || 1 == 0)
		{
			RoleLoadouts()[num.ToString()] = new JsonObject
			{
				["jobId"] = ReadInt(p1, "jobId", GetDefaultJobId(num)),
				["equipments"] = p1["equipments"]?.DeepClone() ?? new JsonObject(),
				["skill"] = p1["skill"]?.DeepClone() ?? new JsonObject(),
				["keyboard"] = p1["keyboard"]?.DeepClone() ?? new JsonObject(),
				["takeSkills"] = BuildTakeSkillsSnapshot(p1["keyboard"]?.AsObject()),
				["learnSkill"] = p1["learnSkill"]?.DeepClone() ?? new JsonArray(),
				["heart"] = p1["heart"]?.DeepClone() ?? new JsonObject(),
				["medical"] = p1["medical"]?.DeepClone() ?? new JsonObject(),
				["level"] = ReadInt(p1, "level", 1),
				["exp"] = ReadInt(p1, "exp", 0),
				["expMax"] = ReadInt(p1, "expMax", 1000),
				["attributes"] = new JsonObject
				{
					["hp"] = ReadInt(p1, "hp", 250000),
					["hpMax"] = ReadInt(p1, "hpMax", 250000),
					["mp"] = ReadInt(p1, "mp", 10000),
					["mpMax"] = ReadInt(p1, "mpMax", 10000),
					["atk"] = ReadInt(p1, "atk", 2500),
					["phyDef"] = ReadInt(p1, "phyDef", 500),
					["magRes"] = ReadInt(p1, "magRes", 500),
					["reHP"] = ReadInt(p1, "reHP", 0),
					["reMP"] = ReadInt(p1, "reMP", 100)
				},
				["starterEquipmentRole"] = num
			};
		}
	}

	private static JsonObject BuildTakeSkillsSnapshot(JsonObject? keyboard)
	{
		JsonObject jsonObject = new JsonObject();
		if (keyboard == null)
		{
			return jsonObject;
		}
		foreach (KeyValuePair<string, JsonNode> item in keyboard)
		{
			int num = ReadNodeInt(item.Value, 0);
			if (num > 0)
			{
				jsonObject[item.Key] = new JsonObject
				{
					["acname"] = item.Key,
					["skid"] = num,
					["itemId"] = -1
				};
			}
		}
		return jsonObject;
	}

	private void UpdateActiveRecordSummary(JsonObject p1)
	{
		if (user["records"] is JsonArray jsonArray && activeRecordIndex >= 0 && activeRecordIndex < jsonArray.Count && jsonArray[activeRecordIndex] is JsonObject jsonObject)
		{
			JsonObject jsonObject2 = (JsonObject)(jsonObject["p1"] = jsonObject["p1"]?.AsObject() ?? new JsonObject());
			jsonObject2["charId"] = ReadInt(p1, "charId", 2001 + activeRecordIndex);
			jsonObject2["level"] = ReadInt(p1, "level", 1);
			jsonObject2["name"] = ReadString(p1, "name", "Local Player");
			jsonObject["sceneId"] = ReadInt(info, "sceneId", 1);
			jsonObject["_id"] = $"local-record-{activeRecordIndex}";
		}
	}

	private static int ReadNodeInt(JsonNode? value, int fallback)
	{
		if (value == null)
		{
			return fallback;
		}
		try
		{
			return value.GetValue<int>();
		}
		catch
		{
		}
		try
		{
			int result;
			return int.TryParse(value.GetValue<string>(), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
		}
		catch
		{
			return fallback;
		}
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

	private bool RestoreRoleLoadout(JsonObject p1, int baseCharId)
	{
		if (!(RoleLoadouts()[baseCharId.ToString()] is JsonObject jsonObject))
		{
			return false;
		}
		int jobId = ReadInt(jsonObject, "jobId", GetDefaultJobId(baseCharId));
		if (jsonObject["skill"] is JsonObject jsonObject2)
		{
			p1["skill"] = jsonObject2.DeepClone();
		}
		p1["keyboard"] = ((jsonObject["keyboard"] is JsonObject jsonObject3) ? jsonObject3.DeepClone() : new JsonObject());
		if (!StoryPrototype.IsStory(this))
		{
			ApplyJobLoadout(p1, baseCharId, jobId);
		}
		if (jsonObject["equipments"] is JsonObject jsonObject4)
		{
			p1["equipments"] = jsonObject4.DeepClone();
		}
		p1["takeSkills"] = BuildTakeSkillsSnapshot(p1["keyboard"]?.AsObject());
		if (jsonObject["learnSkill"] is JsonArray jsonArray)
		{
			p1["learnSkill"] = jsonArray.DeepClone();
		}
		else
		{
			p1["learnSkill"] = new JsonArray();
		}
		if (jsonObject["heart"] is JsonObject jsonObject5)
		{
			p1["heart"] = jsonObject5.DeepClone();
		}
		if (jsonObject["medical"] is JsonObject jsonObject6)
		{
			p1["medical"] = jsonObject6.DeepClone();
		}
		p1["level"] = Math.Clamp(ReadInt(jsonObject, "level", ReadInt(p1, "level", 1)), 1, MaxRoleLevel);
		p1["exp"] = Math.Max(0, ReadInt(jsonObject, "exp", 0));
		p1["expMax"] = Math.Max(1, ReadInt(jsonObject, "expMax", expCatalog.GetUpgradeExp(ReadInt(p1, "level", 1))));
		NormalizeRoleExperience(p1);
		if (jsonObject["attributes"] is JsonObject jsonObject7)
		{
			string[] array = new string[9] { "hp", "hpMax", "mp", "mpMax", "atk", "phyDef", "magRes", "reHP", "reMP" };
			foreach (string propertyName in array)
			{
				if (jsonObject7[propertyName] != null)
				{
					p1[propertyName] = jsonObject7[propertyName].DeepClone();
				}
			}
		}
		p1["starterEquipmentRole"] = baseCharId;
		return true;
	}

}
