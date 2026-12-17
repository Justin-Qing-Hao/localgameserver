using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private IEnumerable<JsonObject> OwnedWings()
	{
		if (info["bag"]?["wing"] is JsonObject bag)
			foreach (var entry in bag)
				if (entry.Value is JsonObject wing) yield return wing;
		foreach (string key in new[] { "p1", "p2" })
			if (info[key]?["equipments"]?["wing"] is JsonObject worn) yield return worn;
	}

	private double WingActivationAttribute(string attribute)
	{
		double total = 0;
		var seen = new HashSet<int>();
		foreach (var wing in OwnedWings())
		{
			int id = ReadInt(wing,"originalWingId",ReadInt(wing,"id",0));
			if (!seen.Add(id)) continue;
			for (int level=1; level<=ReadInt(wing,"level",1); level++)
			{
				if (!wingCatalog.TryGetWing(id,level,out var config)) break;
				if (ReadString(config,"attributeT","")==attribute)
					total += ReadDouble(config,"attributeV",0);
			}
		}
		return total;
	}

	private double WingAttribute(JsonObject role, string attribute)
	{
		double total = WingActivationAttribute(attribute);
		if (role["equipments"]?["wing"] is JsonObject equipped &&
			(equipped["inlayInfo"] ?? equipped["featherInfo"]) is JsonArray feathers)
			foreach (var feather in feathers.OfType<JsonObject>())
				total += ReadDouble(feather,attribute,0);
		return total;
	}

	private void PersistWing(JsonObject wing)
	{
		wing["featherInfo"] = wing["inlayInfo"]?.DeepClone() ?? new JsonArray();
		string text = ReadString(wing, "entityId", "");
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (info[propertyName]?["equipments"]?["wing"] is JsonObject obj && ReadString(obj, "entityId", "") == text)
			{
				info[propertyName]["equipments"]["wing"] = BuildClientWing(wing);
			}
		}
		if (info["roleLoadouts"] is JsonObject source)
		{
			foreach (JsonObject item in source.Select((KeyValuePair<string, JsonNode> p) => p.Value).OfType<JsonObject>())
			{
				if (item["equipments"]?["wing"] is JsonObject obj2 && ReadString(obj2, "entityId", "") == text)
				{
					item["equipments"]["wing"] = BuildClientWing(wing);
				}
			}
		}
		Save();
	}

	private JsonObject RepairWingUpgrade(JsonObject payload)
	{
		JsonObject jsonObject = ChangeWingQuality(payload);
		if (ReadInt(jsonObject, "code", 500) != 200)
		{
			return jsonObject;
		}
		JsonObject jsonObject2 = jsonObject["wing"].AsObject();
		jsonObject["give"] = new JsonArray(new JsonObject
		{
			["type"] = "wing",
			["data"] = jsonObject2.DeepClone(),
			["entityId"] = ReadString(jsonObject2, "entityId", ""),
			["count"] = 1
		});
		return jsonObject;
	}

	private JsonObject RepairWingFacade(JsonObject payload, bool activate)
	{
		JsonObject jsonObject = UpdateWingFace(payload, activate);
		if (ReadInt(jsonObject, "code", 500) != 200)
		{
			return jsonObject;
		}
		JsonObject jsonObject2 = FindWing(payload);
		if (activate)
		{
			jsonObject2["wingFacade"] = ReadInt(payload, "facadeId", ReadInt(payload, "face", 0));
			jsonObject2["face"] = jsonObject2["wingFacade"].DeepClone();
		}
		PersistWing(jsonObject2);
		jsonObject["wing"] = BuildClientWing(jsonObject2);
		return jsonObject;
	}

	private JsonObject RepairWingInlay(JsonObject payload, bool inlay)
	{
		JsonObject jsonObject = FindWing(payload);
		if (jsonObject == null)
		{
			return Error(404, "Wing was not found");
		}
		int slot = ReadInt(payload, "i", ReadInt(payload, "pos", 0));
		int quality = Math.Max(1, ReadInt(jsonObject, "level", 1));
		if (!wingCatalog.TryGetWing(ReadInt(jsonObject, "originalWingId", ReadInt(jsonObject, "id", 0)), quality, out JsonObject value))
		{
			return Error(400, "Wing configuration is missing");
		}
		if (slot < 0 || slot >= ReadInt(value, "hole", 0))
		{
			return Error(400, "Wing slot is locked");
		}
		JsonArray jsonArray = (JsonArray)(jsonObject["inlayInfo"] = (jsonObject["inlayInfo"] as JsonArray) ?? new JsonArray());
		JsonObject jsonObject2 = jsonArray.OfType<JsonObject>().FirstOrDefault((JsonObject f) => ReadInt(f, "pos", -1) == slot);
		JsonObject jsonObject3 = (info["bag"]?["feather"] as JsonObject) ?? new JsonObject();
		info["bag"]["feather"] = jsonObject3;
		JsonArray jsonArray2 = new JsonArray();
		string text;
		if (inlay)
		{
			if (jsonObject2 != null)
			{
				return Error(409, "Wing slot is occupied");
			}
			text = ReadString(payload, "featherEntityId", "");
			if (!(jsonObject3[text] is JsonObject jsonObject4))
			{
				return Error(404, "Feather was not found in the bag");
			}
			NormalizeFeather(jsonObject4);
			JsonObject jsonObject5 = jsonObject4.DeepClone().AsObject();
			jsonObject5["pos"] = slot;
			jsonArray.Add(jsonObject5);
			jsonObject3.Remove(text);
		}
		else
		{
			if (jsonObject2 == null)
			{
				return Error(404, "Wing slot is empty");
			}
			text = ReadString(jsonObject2, "entityId", "");
			JsonObject jsonObject6 = jsonObject2.DeepClone().AsObject();
			jsonObject6.Remove("pos");
			if (jsonObject3.Count >= ReadInt(info["bag"].AsObject(),"featherBagMax",24)) return Error(400,"羽毛背包已满");
			jsonObject3[text] = jsonObject6;
			jsonArray.Remove(jsonObject2);
			jsonArray2.Add(new JsonObject
			{
				["type"] = "feather",
				["subType"] = ReadInt(jsonObject6, "id", 0),
				["entityId"] = text,
				["count"] = 1,
				["data"] = jsonObject6.DeepClone()
			});
		}
		PersistWing(jsonObject);
		return new JsonObject
		{
			["code"] = 200,
			["wing"] = BuildClientWing(jsonObject),
			["featherEntityId"] = text,
			["entityId"] = text,
			["feather"] = jsonArray2.FirstOrDefault()?["data"]?.DeepClone(),
			["id"] = ReadInt(jsonArray2.FirstOrDefault() as JsonObject, "subType", 0),
			["i"] = slot,
			["consume"] = new JsonArray(),
			["give"] = jsonArray2
		};
	}

	private JsonObject? FindOwnedFeather(string entity, out JsonObject? wing)
	{
		wing = null;
		if (info["bag"]?["feather"]?[entity] is JsonObject result)
		{
			return result;
		}
		foreach (var item in OwnedWings())
		{
			if (item["inlayInfo"] is not JsonArray list) continue;
			foreach (var feather in list.OfType<JsonObject>())
				if (ReadString(feather,"entityId","")==entity)
				{
					wing=item;
					return feather;
				}
		}
		return null;
	}

	private void NormalizeFeather(JsonObject feather)
	{
		JsonObject jsonObject = FeatureRow("Feather", ReadInt(feather, "id", 0));
		if (jsonObject != null)
		{
			feather["type"] = "feather";
			feather["part"] = "feather";
			feather["quality"] = ReadInt(jsonObject, "quality", 1);
			feather["resourceId"] = ReadInt(jsonObject, "resourceId", 0);
			feather["count"] = 1;
		}
	}

	private JsonObject RepairFeatherAdvance(JsonObject payload)
	{
		string entity = ReadString(payload, "entityId", ReadString(payload, "featherEntityId", ""));
		JsonObject jsonObject = FindOwnedFeather(entity, out JsonObject wing);
		if (jsonObject == null)
		{
			return Error(404, "Feather was not found");
		}
		JsonObject jsonObject2 = FeatureRow("FeatherAdvance", ReadInt(jsonObject, "id", 0));
		if (jsonObject2 == null)
		{
			return Error(400, "Feather has reached its maximum quality");
		}
		if (!CanConsumeConfigured(jsonObject2, DetectConsumeSeparator(jsonObject2), out string error))
		{
			return Error(400, error);
		}
		JsonObject jsonObject3 = FeatureRow("Feather", ReadInt(jsonObject2, "targetId", 0));
		if (jsonObject3 == null)
		{
			return Error(400, "Target feather is missing");
		}
		int num = ((ReadInt(payload, "useTicket", 0) == 1) ? ReadInt(jsonObject2, "advanceTicket", 0) : 0);
		if (num > 0 && GetMoney("ticket") < num)
		{
			return Error(400, "Not enough ticket");
		}
		JsonArray jsonArray = ConsumeConfigured(jsonObject2, DetectConsumeSeparator(jsonObject2));
		if (num > 0)
		{
			SetMoney("ticket", GetMoney("ticket") - num);
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = "ticket",
				["count"] = num
			});
		}
		jsonObject["id"] = ReadInt(jsonObject2, "targetId", 0);
		NormalizeFeather(jsonObject);
		RollFeatherAttributes(jsonObject, jsonObject3, vip: false, new HashSet<string>());
		if (wing != null)
		{
			PersistWing(wing);
		}
		else
		{
			Save();
		}
		return new JsonObject
		{
			["code"] = 200,
			["feather"] = jsonObject.DeepClone(),
			["wing"] = ((wing == null) ? null : BuildClientWing(wing)),
			["consume"] = jsonArray,
			["give"] = new JsonArray()
		};
	}

	private void RollFeatherAttributes(JsonObject feather, JsonObject rule, bool vip, HashSet<string> locked)
	{
		string[] array = EquipmentAttributeNames.Where((string k) => rule[k] != null && !locked.Contains(k)).ToArray();
		int count = Math.Clamp(ReadInt(rule, "attributeNum", 1) - locked.Count, 0, array.Length);
		string[] equipmentAttributeNames = EquipmentAttributeNames;
		foreach (string text in equipmentAttributeNames)
		{
			if (!locked.Contains(text))
			{
				feather[text] = 0;
			}
		}
		foreach (string item in array.OrderBy((string _) => Random.Shared.Next()).Take(count))
		{
			int[] array2 = ParseIntRange(ReadString(rule, (vip && rule[item + "_VIP"] != null) ? (item + "_VIP") : item, "0;0"), ';');
			int num2 = ((array2.Length != 0) ? Math.Max(0, array2[0]) : 0);
			int num3 = ((array2.Length > 1) ? Math.Max(num2, array2[1]) : num2);
			feather[item] = Random.Shared.Next(num2, num3 + 1);
		}
	}

	private JsonObject RepairFeatherWash(JsonObject payload, int mode)
	{
		string text = ReadString(payload, "entityId", ReadString(payload, "featherEntityId", ""));
		JsonObject jsonObject = FindOwnedFeather(text, out JsonObject _);
		if (jsonObject == null)
		{
			return Error(404, "Feather was not found");
		}
		JsonObject jsonObject2 = FeatureRow("Feather", ReadInt(jsonObject, "id", 0));
		if (jsonObject2 == null)
		{
			return Error(400, "Feather configuration is missing");
		}
		HashSet<string> hashSet = new HashSet<string>();
		if (payload["lock"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				string text2 = ReadNodeString(item, "");
				if (Enumerable.Contains(EquipmentAttributeNames, text2) && ReadInt(jsonObject, text2, 0) > 0)
				{
					hashSet.Add(text2);
				}
			}
		}
		if (hashSet.Count >= ReadInt(jsonObject2, "attributeNum", 1))
		{
			return Error(400, "At least one attribute must remain unlocked");
		}
		JsonArray jsonArray2 = new JsonArray();
		SyncFeatherDaily();
		int num = Math.Max(0, ReadInt(FeatureRow("VIP", ReadInt(info["vip"] as JsonObject, "level", 0)), "featherResetNum", 1));
		if (mode == 0)
		{
			if (ReadInt(info, "freeFeatherWashUsed", 0) >= num)
			{
				return Error(400, "No free washes remain today");
			}
			info["freeFeatherWashUsed"] = ReadInt(info, "freeFeatherWashUsed", 0) + 1;
			info["everyDaySetting"]["featherResetNum"] = ReadInt(info, "freeFeatherWashUsed", 0);
		}
		else
		{
			JsonObject config = ((mode == 1) ? new JsonObject
			{
				["consume_type"] = "item",
				["consume_subType"] = ReadInt(jsonObject2, "washItemId", 101026002),
				["consume_count"] = ReadInt(jsonObject2, "washNum", 1) * (hashSet.Count + 1)
			} : ParseCommonCost(ReadString(jsonObject2, "itemWash", "")));
			if (mode == 2 && ReadInt(jsonObject2, "washTicket", 0) == 0)
			{
				return Error(400, "This feather does not support ticket washing");
			}
			if (!CanConsumeConfigured(config, DetectConsumeSeparator(config), out string error))
			{
				return Error(400, error);
			}
			if (mode == 2 && GetMoney("ticket") < ReadInt(jsonObject2, "washTicket", 0))
			{
				return Error(400, "Not enough ticket");
			}
			jsonArray2 = ConsumeConfigured(config, DetectConsumeSeparator(config));
			if (mode == 2)
			{
				int num2 = ReadInt(jsonObject2, "washTicket", 0);
				SetMoney("ticket", GetMoney("ticket") - num2);
				jsonArray2.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "ticket",
					["count"] = num2
				});
			}
		}
		JsonObject jsonObject3 = jsonObject.DeepClone().AsObject();
		NormalizeFeather(jsonObject3);
		RollFeatherAttributes(jsonObject3, jsonObject2, mode == 2, hashSet);
		JsonObject jsonObject4 = (info["pendingFeatherWashes"] as JsonObject) ?? new JsonObject();
		info["pendingFeatherWashes"] = jsonObject4;
		jsonObject4[text] = jsonObject3.DeepClone();
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["feather"] = jsonObject3,
			["consume"] = jsonArray2,
			["give"] = new JsonArray(),
			["needReplace"] = true,
			["freeFeatherResetNum"] = Math.Max(0, num - ReadInt(info, "freeFeatherWashUsed", 0)),
			["everyDaySetting"] = info["everyDaySetting"].DeepClone(),
			["ticket"] = GetMoney("ticket")
		};
	}

	private void SyncFeatherDaily()
	{
		string text = DateTime.UtcNow.AddHours(8.0).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
		if (ReadString(info, "featherWashDay", "") != text)
		{
			info["featherWashDay"] = text;
			info["freeFeatherWashUsed"] = 0;
		}
		if (!(info["everyDaySetting"] is JsonObject))
		{
			info["everyDaySetting"] = new JsonObject();
		}
		info["everyDaySetting"]["featherResetNum"] = ReadInt(info, "freeFeatherWashUsed", 0);
	}

	private JsonObject RepairConfirmFeather(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", "");
		JsonObject jsonObject = FindOwnedFeather(text, out JsonObject wing);
		if (jsonObject == null)
		{
			return Error(404, "Feather was not found");
		}
		JsonObject jsonObject2 = info["pendingFeatherWashes"] as JsonObject;
		if (!(jsonObject2?[text] is JsonObject jsonObject3))
		{
			return Error(400, "There is no pending wash");
		}
		JsonNode? jsonNode = payload["replace"];
		if ((jsonNode != null && jsonNode.ToString().Equals("true", StringComparison.OrdinalIgnoreCase)) || ReadInt(payload, "replace", 0) == 1)
		{
			string[] equipmentAttributeNames = EquipmentAttributeNames;
			foreach (string propertyName in equipmentAttributeNames)
			{
				jsonObject[propertyName] = jsonObject3[propertyName]?.DeepClone() ?? JsonValue.Create(0);
			}
		}
		jsonObject2.Remove(text);
		if (wing != null)
		{
			PersistWing(wing);
		}
		else
		{
			Save();
		}
		return new JsonObject
		{
			["code"] = 200,
			["feather"] = jsonObject.DeepClone(),
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

	private JsonObject RepairDiscardFeather(JsonObject payload, bool batch)
	{
		string[] array = ((batch && payload["ids"] is JsonArray source) ? source.Select((JsonNode n) => ReadNodeString(n, "")).Distinct().ToArray() : new string[1] { ReadString(payload, "entityId", ReadString(payload, "featherEntityId", "")) });
		if (array.Length == 0 || array.Any(string.IsNullOrWhiteSpace))
		{
			return Error(400, "Select a feather");
		}
		JsonObject jsonObject = info["bag"]?["feather"] as JsonObject;
		int num = 0;
		string[] array2 = array;
		foreach (string propertyName in array2)
		{
			if (!(jsonObject?[propertyName] is JsonObject obj))
			{
				return Error(404, "Only feathers in the bag can be dismantled");
			}
			JsonObject jsonObject2 = FeatureRow("Feather", ReadInt(obj, "id", 0));
			if (jsonObject2 == null || ReadInt(jsonObject2, "isResolve", 0) != 1)
			{
				return Error(400, "Feather cannot be dismantled");
			}
			num = checked(num + ReadInt(jsonObject2, "resolveNum", 0));
		}
		array2 = array;
		foreach (string propertyName2 in array2)
		{
			jsonObject.Remove(propertyName2);
		}
		JsonObject jsonObject3 = new JsonObject
		{
			["type"] = "item",
			["subType"] = 101026002,
			["count"] = num
		};
		AddGiveToBag(jsonObject3);
		Save();
		JsonObject jsonObject4 = new JsonObject();
		jsonObject4["code"] = 200;
		jsonObject4["featherEntityId"] = array[0];
		jsonObject4["ids"] = new JsonArray(((IEnumerable<string>)array).Select((Func<string, JsonNode>)((string x) => JsonValue.Create(x))).ToArray());
		jsonObject4["consume"] = new JsonArray();
		jsonObject4["give"] = new JsonArray(jsonObject3);
		return jsonObject4;
	}

	private JsonObject RepairWingSkill(JsonObject payload)
	{
		JsonObject jsonObject = FindWing(payload);
		if (jsonObject == null)
		{
			return Error(404, "Wing was not found");
		}
		int num = ReadInt(jsonObject, "wingSkillId", 0);
		JsonObject jsonObject2 = ((num > 0) ? FeatureRow("WingSkill", num) : null);
		int originalId = ReadInt(jsonObject, "originalWingId", ReadInt(jsonObject, "id", 0));
		wingCatalog.TryGetWing(originalId, Math.Max(1, ReadInt(jsonObject, "level", 1)), out JsonObject value);
		int num2 = ((jsonObject2 == null) ? ReadInt(value, "originalWingSkillId", 0) : ReadInt(jsonObject2, "nextSkillId", -1));
		JsonObject jsonObject3 = ((num2 > 0) ? FeatureRow("WingSkill", num2) : null);
		if (jsonObject3 == null)
		{
			return Error(400, "Wing skill has reached its maximum level");
		}
		string[] array = ReadString(jsonObject3, "wingLev", "").Split('_');
		if (array.Length > 1 && int.TryParse(array[1], out var result) && ReadInt(jsonObject, "level", 1) < result)
		{
			return Error(400, "Upgrade the wing before upgrading this skill");
		}
		if (!CanConsumeConfigured(jsonObject3, DetectConsumeSeparator(jsonObject3), out string error))
		{
			return Error(400, error);
		}
		JsonArray value2 = ConsumeConfigured(jsonObject3, DetectConsumeSeparator(jsonObject3));
		jsonObject["wingSkillId"] = num2;
		JsonObject jsonObject4 = info["p1"] as JsonObject;
		if (jsonObject4 != null && ReadInt(jsonObject4, "wingSkill", 0) == num && num > 0)
		{
			jsonObject4["wingSkill"] = num2;
		}
		PersistWing(jsonObject);
		return new JsonObject
		{
			["code"] = 200,
			["wing"] = BuildClientWing(jsonObject),
			["p1SkillId"] = ReadInt(jsonObject4, "wingSkill", 0),
			["p2SkillId"] = 0,
			["consume"] = value2,
			["give"] = new JsonArray()
		};
	}

	private JsonObject RepairWingSkillEquip(JsonObject payload)
	{
		int num = ReadInt(payload, "index", 0);
		if (!(info[(num == 1) ? "p2" : "p1"] is JsonObject jsonObject))
		{
			return Error(400, "Player was not found");
		}
		int skill = ReadInt(payload, "skillId", 0);
		if (skill > 0 && !((info["bag"]?["wing"] as JsonObject) ?? new JsonObject()).Any((KeyValuePair<string, JsonNode> p) => p.Value is JsonObject obj && ReadInt(obj, "wingSkillId", 0) == skill))
		{
			return Error(400, "Wing skill is not unlocked");
		}
		jsonObject["wingSkill"] = skill;
		SaveActiveRoleLoadout(jsonObject);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["index"] = num,
			["skillId"] = skill
		};
	}

	private JsonObject RepairWingVisibility(JsonObject payload)
	{
		int num = ReadInt(payload, "index", 0);
		bool flag = ((num < 0 || num > 1) ? true : false);
		if (flag || !(info[(num == 0) ? "p1" : "p2"] is JsonObject jsonObject))
		{
			return Error(400, "Player was not found");
		}
		int num2 = ReadInt(payload, "show", 1);
		if ((uint)(num2 - 0) > 1u)
		{
			return Error(400, "Invalid wing visibility");
		}
		jsonObject["showWing"] = num2;
		if (num == 0)
		{
			info["showWing"] = num2;
		}
		SaveActiveRoleLoadout(jsonObject);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["index"] = num,
			["show"] = num2
		};
	}

}
