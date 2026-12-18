using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject UpgradeWing(JsonObject payload)
	{
		JsonObject jsonObject = FindWing(payload);
		if (jsonObject == null)
		{
			int num = ReadInt(payload, "wingId", ReadInt(payload, "id", 0));
			if (num <= 0)
			{
				return Error(400, "Missing wingId");
			}
			if (!wingCatalog.TryGetWing(num, 1, out JsonObject value))
			{
				return Error(404, "Wing configuration was not found");
			}
			if (!wingCatalog.TryGetWingId(num, out JsonObject value2))
			{
				return Error(404, "Wing resource configuration was not found");
			}
			int num2 = ReadInt(value, "taskId", -1);
			bool flag = num2 == 1 && ShouldBridgeLegacyWingTask();
			if (num2 > 0 && !IsQuestCompleted(num2) && !flag)
			{
				return Error(403, $"Complete task {num2} before activating this wing");
			}
			int num3 = ReadInt(value, "consume_subType", -1);
			int num4 = Math.Max(0, ReadInt(value, "consume_count", 0));
			char separator = DetectConsumeSeparator(value);
			if (num3 > 0 && num4 > 0 && !CanConsumeConfigured(value, separator, out string error))
			{
				return Error(500, error);
			}
			JsonObject jsonObject2 = info["bag"]?["wing"]?.AsObject() ?? new JsonObject();
			info["bag"]["wing"] = jsonObject2;
			jsonObject = CreateConfiguredWing(value, value2);
			jsonObject["id"] = num;
			jsonObject["entityId"] = $"local_wing_{num}";
			jsonObject["status"] = 0;
			jsonObject2[ReadString(jsonObject, "entityId", $"local_wing_{num}")] = jsonObject;
			JsonArray value3 = ((num3 > 0 && num4 > 0) ? ConsumeConfigured(value, separator) : new JsonArray());
			Save();
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray
				{
					new JsonObject
					{
						["type"] = "wing",
						["data"] = BuildClientWing(jsonObject),
						["entityId"] = ReadString(jsonObject, "entityId", string.Empty),
						["count"] = 1
					}
				},
				["wing"] = BuildClientWing(jsonObject),
				["consume"] = value3
			};
		}
		return RepairWingUpgrade(payload);
	}

	private JsonObject ActivateWing(JsonObject payload)
	{
		int num = ReadInt(payload, "wingId", ReadInt(payload, "id", 0));
		if (num <= 0)
		{
			return Error(400, "Missing wingId");
		}
		int num2 = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2);
		JsonObject jsonObject = FindWingById(num);
		if (jsonObject != null)
		{
			NormalizeWingItem(jsonObject);
			Save();
			return new JsonObject
			{
				["code"] = 200,
				["wingId"] = num,
				["pNum"] = num2,
				["wing1"] = BuildClientWing(jsonObject),
				["itemId"] = 0,
				["num"] = 0
			};
		}
		if (!wingCatalog.TryGetWing(num, 1, out JsonObject value))
		{
			return Error(404, "Wing configuration was not found");
		}
		if (!wingCatalog.TryGetWingId(num, out JsonObject value2))
		{
			return Error(404, "Wing resource configuration was not found");
		}
		int num3 = ReadInt(value, "consume_subType", -1);
		int num4 = Math.Max(0, ReadInt(value, "consume_count", 0));
		if (num3 > 0 && num4 > 0 && !CanConsumeConfigured(value, DetectConsumeSeparator(value), out string error))
		{
			return Error(500, error);
		}
		JsonObject jsonObject2 = info["bag"]?["wing"]?.AsObject() ?? new JsonObject();
		info["bag"]["wing"] = jsonObject2;
		jsonObject = CreateConfiguredWing(value, value2);
		jsonObject["id"] = num;
		jsonObject["entityId"] = $"local_wing_{num}";
		jsonObject["status"] = 0;
		jsonObject2[ReadString(jsonObject, "entityId", $"local_wing_{num}")] = jsonObject;
		JsonArray value3 = ((num3 > 0 && num4 > 0) ? ConsumeConfigured(value, DetectConsumeSeparator(value)) : new JsonArray());
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["wingId"] = num,
			["pNum"] = num2,
			["wing1"] = BuildClientWing(jsonObject),
			["itemId"] = ((num3 > 0) ? num3 : 0),
			["num"] = num4,
			["consume"] = value3
		};
	}

	private static JsonObject CreateConfiguredWing(JsonObject definition, JsonObject wingIdDefinition)
	{
		int num = ReadInt(definition, "originalWingId", ReadInt(definition, "wingId", 0));
		int num2 = Math.Max(1, ReadInt(definition, "quality", 1));
		int num3 = num;
		int num4 = ReadInt(definition, "wingFacade", 0);
		int num5 = ReadInt(definition, "originalWingSkillId", 0);
		JsonObject jsonObject = CreateWingItem();
		jsonObject["id"] = num3;
		jsonObject["resourceId"] = ReadInt(wingIdDefinition, "resourceId", ReadInt(jsonObject, "resourceId", 0));
		jsonObject["originalWingId"] = num;
		jsonObject["level"] = Math.Max(1, ReadInt(definition, "level", 1));
		jsonObject["quality"] = num2;
		jsonObject["wingFacade"] = num4;
		jsonObject["face"] = num4;
		jsonObject["wingSkillId"] = num5;
		jsonObject["hole"] = Math.Max(0, ReadInt(definition, "hole", 0));
		string[] equipmentAttributeNames = EquipmentAttributeNames;
		foreach (string propertyName in equipmentAttributeNames)
		{
			jsonObject[propertyName] = 0;
		}
		jsonObject["facades"] = new JsonObject();
		jsonObject["faceList"] = new JsonArray();
		if (num4 > 0)
		{
			jsonObject["facades"].AsObject()[num4.ToString(CultureInfo.InvariantCulture)] = 1;
			jsonObject["faceList"].AsArray().Add(num4);
		}
		string[] array = ReadString(definition, "attributeT", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		string[] array2 = ReadString(definition, "attributeV", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		for (int j = 0; j < array.Length; j++)
		{
			if (int.TryParse((j < array2.Length) ? array2[j] : "0", NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
			{
				jsonObject[array[j]] = result;
			}
		}
		return jsonObject;
	}

	private JsonObject EquipWing(JsonObject payload, bool equip)
	{
		int num = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2);
		if (num != 1)
		{
			return Error(400, "Only the active local player can equip a wing");
		}
		JsonObject jsonObject = FindWing(payload);
		if (jsonObject == null)
		{
			return Error(404, "Wing was not found");
		}
		JsonObject jsonObject2 = info["bag"]?["wing"]?.AsObject();
		if (jsonObject2 == null)
		{
			return Error(404, "Wing bag was not found");
		}
		JsonObject jsonObject3 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = jsonObject3;
		JsonObject jsonObject4 = (JsonObject)(jsonObject3["equipments"] = jsonObject3["equipments"]?.AsObject() ?? new JsonObject());
		foreach (JsonObject item in jsonObject2.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>())
		{
			item["status"] = 0;
		}
		if (equip)
		{
			jsonObject["status"] = 1;
			jsonObject4["wing"] = BuildClientWing(jsonObject);
		}
		else
		{
			jsonObject["status"] = 0;
			if (jsonObject4["wing"] is JsonObject obj && ReadString(obj, "entityId", string.Empty) == ReadString(jsonObject, "entityId", string.Empty))
			{
				jsonObject4.Remove("wing");
			}
		}
		SaveActiveRoleLoadout(jsonObject3);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["pNum"] = num,
			["wingId"] = ReadInt(jsonObject, "id", 0),
			["status"] = (equip ? 1 : 0),
			["wing"] = BuildClientWing(jsonObject)
		};
	}

	private JsonObject UpdateWingFace(JsonObject payload, bool activate)
	{
		JsonObject jsonObject = FindWing(payload);
		if (jsonObject == null)
		{
			return Error(404, "Wing was not found");
		}
		int face = ReadInt(payload, "face", ReadInt(payload, "facadeId", 0));
		if (face <= 0)
		{
			return Error(400, "Missing wing face");
		}
		int currentFace = ReadInt(jsonObject, "wingFacade", ReadInt(jsonObject, "face", 0));
		JsonObject jsonObject2 = (JsonObject)(jsonObject["facades"] = jsonObject["facades"]?.AsObject() ?? new JsonObject());
		bool flag = face == currentFace || jsonObject2[face.ToString(CultureInfo.InvariantCulture)] != null;
		int num = 0;
		int num2 = 0;
		if (activate)
		{
			if (!wingCatalog.TryGetFacade(face, out JsonObject value))
			{
				return Error(404, "Wing face configuration was not found");
			}
			int num3 = ReadInt(jsonObject, "originalWingId", ReadInt(jsonObject, "id", 0));
			if (ReadInt(value, "wingId", num3) != num3)
			{
				return Error(400, "Wing face does not belong to this wing");
			}
			num = ReadInt(value, "consume_subType", -1);
			num2 = Math.Max(0, ReadInt(value, "consume_count", 0));
			if (num > 0 && num2 > 0 && !CanConsumeConfigured(value, DetectConsumeSeparator(value), out string error))
			{
				return Error(500, error);
			}
			jsonObject2[face.ToString(CultureInfo.InvariantCulture)] = 1;
			JsonArray jsonArray = (JsonArray)(jsonObject["faceList"] = jsonObject["faceList"]?.AsArray() ?? new JsonArray());
			if (currentFace > 0 && !jsonArray.Any((JsonNode node) => ReadNodeInt(node, 0) == currentFace))
			{
				jsonArray.Add(currentFace);
			}
			if (!jsonArray.Any((JsonNode node) => ReadNodeInt(node, 0) == face))
			{
				jsonArray.Add(face);
			}
			JsonArray value2 = ((num > 0 && num2 > 0) ? ConsumeConfigured(value, DetectConsumeSeparator(value)) : new JsonArray());
			Save();
			return new JsonObject
			{
				["code"] = 200,
				["pNum"] = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2),
				["wingId"] = ReadInt(jsonObject, "id", 0),
				["face"] = face,
				["wing1"] = BuildClientWing(jsonObject),
				["itemId"] = ((num > 0) ? num : 0),
				["num"] = num2,
				["consume"] = value2
			};
		}
		if (!flag)
		{
			return Error(400, "Wing face is not activated");
		}
		jsonObject["wingFacade"] = face;
		jsonObject["face"] = face;
		if (info["p1"]?["equipments"]?["wing"] is JsonObject obj && ReadString(obj, "entityId", string.Empty) == ReadString(jsonObject, "entityId", string.Empty))
		{
			info["p1"]["equipments"]["wing"] = BuildClientWing(jsonObject);
		}
		SaveActiveRoleLoadout(info["p1"].AsObject());
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["pNum"] = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2),
			["wingId"] = ReadInt(jsonObject, "id", 0),
			["face"] = face,
			["wing"] = BuildClientWing(jsonObject)
		};
	}

	private JsonObject ChangeWingQuality(JsonObject payload)
	{
		JsonObject jsonObject = FindWing(payload);
		if (jsonObject == null)
		{
			return Error(404, "Wing was not found");
		}
		int num = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2);
		int num2 = ReadInt(jsonObject, "originalWingId", ReadInt(jsonObject, "id", 0));
		int quality = Math.Max(1, ReadInt(jsonObject, "quality", 1)) + 1;
		if (!wingCatalog.TryGetWing(num2, quality, out JsonObject value))
		{
			return Error(400, "Wing has reached its configured maximum quality");
		}
		if (!wingCatalog.TryGetWingId(num2, out JsonObject value2))
		{
			return Error(400, "Wing resource configuration was not found");
		}
		int num3 = ReadInt(value, "taskId", -1);
		if (num3 > 1 && !IsQuestCompleted(num3))
		{
			return Error(403, $"Complete task {num3} before evolving this wing");
		}
		int num4 = ReadInt(value, "consume_subType", -1);
		int num5 = Math.Max(0, ReadInt(value, "consume_count", 0));
		if (num4 > 0 && num5 > 0 && !CanConsumeConfigured(value, DetectConsumeSeparator(value), out string error))
		{
			return Error(500, error);
		}
		JsonObject jsonObject2 = CreateConfiguredWing(value, value2);
		jsonObject2["originalWingId"] = num2;
		jsonObject2["entityId"] = ReadString(jsonObject, "entityId", $"local_wing_{num2}");
		jsonObject2["status"] = ReadInt(jsonObject, "status", 0);
		if (jsonObject["inlayInfo"] is JsonArray jsonArray)
		{
			jsonObject2["inlayInfo"] = jsonArray.DeepClone();
		}
		if (jsonObject["featherInfo"] is JsonArray jsonArray2)
		{
			jsonObject2["featherInfo"] = jsonArray2.DeepClone();
		}
		if (jsonObject["facades"] is JsonObject jsonObject3)
		{
			jsonObject2["facades"] = jsonObject3.DeepClone();
		}
		if (jsonObject["faceList"] is JsonArray jsonArray3)
		{
			jsonObject2["faceList"] = jsonArray3.DeepClone();
		}
		if (jsonObject["wingSkillId"] != null)
		{
			jsonObject2["wingSkillId"] = jsonObject["wingSkillId"].DeepClone();
		}
		int oldFace = ReadInt(jsonObject, "face", ReadInt(jsonObject, "wingFacade", 0));
		if (oldFace > 0 && jsonObject2["facades"] is JsonObject jsonObject4 && jsonObject2["faceList"] is JsonArray jsonArray4)
		{
			jsonObject4[oldFace.ToString(CultureInfo.InvariantCulture)] = 1;
			if (!jsonArray4.Any((JsonNode node) => ReadNodeInt(node, 0) == oldFace))
			{
				jsonArray4.Add(oldFace);
			}
			jsonObject2["face"] = oldFace;
			jsonObject2["wingFacade"] = oldFace;
		}
		JsonObject jsonObject5 = info["bag"]["wing"].AsObject();
		jsonObject5.Remove(ReadString(jsonObject, "entityId", string.Empty));
		jsonObject5[ReadString(jsonObject2, "entityId", $"local_wing_{num2}")] = jsonObject2;
		if (info["p1"]?["equipments"]?["wing"] is JsonObject obj && ReadString(obj, "entityId", string.Empty) == ReadString(jsonObject, "entityId", string.Empty))
		{
			info["p1"]["equipments"]["wing"] = BuildClientWing(jsonObject2);
		}
		JsonArray value3 = ((num4 > 0 && num5 > 0) ? ConsumeConfigured(value, DetectConsumeSeparator(value)) : new JsonArray());
		SaveActiveRoleLoadout(info["p1"].AsObject());
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["pNum"] = num,
			["wing"] = BuildClientWing(jsonObject2),
			["needItem"] = ((num4 > 0) ? num4 : 0),
			["needNum"] = num5,
			["consume"] = value3
		};
	}

	private JsonObject DisassembleWingFeather(JsonObject payload)
	{
		List<string> list = new List<string>();
		if (payload["ids"] is JsonArray source)
		{
			list.AddRange(from node in source
				select ReadNodeString(node, string.Empty) into id
				where !string.IsNullOrWhiteSpace(id)
				select id);
		}
		string text = ReadString(payload, "entityId", string.Empty);
		if (!string.IsNullOrWhiteSpace(text))
		{
			list.Add(text);
		}
		JsonArray jsonArray = new JsonArray();
		foreach (string item in list.Distinct(StringComparer.Ordinal))
		{
			if (info["bag"]?["feather"]?[item] is JsonObject)
			{
				info["bag"]["feather"].AsObject().Remove(item);
				jsonArray.Add(item);
			}
		}
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["removeItems"] = jsonArray,
			["ids"] = jsonArray.DeepClone(),
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

	private JsonObject? FindWing(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		int id = ReadInt(payload, "wingId", ReadInt(payload, "id", 0));
		if (!string.IsNullOrWhiteSpace(text))
			return OwnedWings().FirstOrDefault(wing => ReadString(wing, "entityId", "") == text);
		return FindWingById(id);
	}

	private JsonObject? FindWingById(int id)
	{
		int id2 = id;
		if (id2 <= 0)
		{
			return WingClientFix.FindEquippedById(null, this, id);
		}
		JsonObject jsonObject = info["bag"]?["wing"]?.AsObject();
		if (jsonObject == null)
		{
			return WingClientFix.FindEquippedById(null, this, id);
		}
		return WingClientFix.FindEquippedById(jsonObject.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == id2 || ReadInt(item, "originalWingId", 0) == id2), this, id);
	}

	// The client sums the flat attributes of every active halo, regardless of wear.
	private void RefreshHalos()
	{
		var bag = info["halo"]["bag"].AsObject();
		if (bag.Count == 0) return;
		var halos = ClientTable("Halo");
		var skins = ClientTable("HaloFacade");
		var nodes = ClientTable("HaloTrain");
		var bonuses = new Dictionary<string,List<JsonObject>>();
		foreach (var (key, value) in bag)
		{
			if (value is not JsonObject item || halos[key] is not JsonObject config) continue;
			item["quality"] = config["quality"].DeepClone();
			item["resourceId"] = config["resourceId"].DeepClone();
			EnsureObjectOn(item,"facades");
			EnsureObjectOn(item,"train");
			string initial = config["initFacadeIdID"].ToString();
			var facades = item["facades"].AsObject();
			facades[initial] = 1;
			bonuses[key] = new List<JsonObject> { config };
			// Older saves placed upgrades on the equipped halo instead of their owner.
			void Collect(string field, JsonObject table, Func<string,JsonObject,string> owner)
			{
				var entries = item[field].AsObject();
				foreach (var (id, data) in entries.ToArray())
				{
					if (table[id] is not JsonObject row || data == null) continue;
					string target = owner(id,row);
					if (target == key) continue;
					if (bag[target] is not JsonObject other) continue;
					EnsureObjectOn(other,field);
					other[field][id] ??= data.DeepClone();
					entries.Remove(id);
				}
			}
			Collect("train",nodes,(id,_) => id.Split('_')[0]);
			Collect("facades",skins,(_,row) => row["haloId"].ToString());
			if (facades[ReadString(item,"haloFacade","")] == null)
				item["haloFacade"] = config["initFacadeIdID"].DeepClone();
		}
		foreach (var (key,rows) in bonuses)
		{
			var item = bag[key].AsObject();
			foreach (var node in item["train"].AsObject())
				if (node.Key.StartsWith(key+"_",StringComparison.Ordinal) && nodes[node.Key] is JsonObject nodeRow)
					rows.Add(nodeRow);
			foreach (var skin in item["facades"].AsObject())
				if (skins[skin.Key] is JsonObject skinRow && skinRow["haloId"].ToString()==key && skin.Value != null)
					rows.Add(skinRow);
			foreach (string attr in PowerAttributeNames)
				item[attr] = rows.Sum(row => ReadInt(row,attr,0));
		}
	}

	private JsonObject HaloResult(JsonObject cost = null)
	{
		RefreshHalos();
		var power = GiftHandlerContract.Power(this);
		var consumed = cost == null ? new JsonArray() : ConsumeConfigured(cost,',');
		Save();
		return new JsonObject {
			["code"]=200, ["halo"]=info["halo"].DeepClone(), ["haloId"]=info["halo"]["body"].DeepClone(),
			["consume"]=consumed,
			["give"]=new JsonArray(), ["power"]=power["power"].DeepClone(), ["fightPower"]=power["fightPower"].DeepClone()
		};
	}

	private JsonObject ActivateHalo(JsonObject payload)
	{
		int id = ReadInt(payload,"haloId",0);
		if (ClientTable("Halo")[id.ToString()] is not JsonObject config || IsHaloActive(id))
			return Error(400,"光环不存在或已经激活");
		if (!CanConsumeConfigured(config,',',out _)) return Error(400,"光环激活材料不足");
		info["halo"]["bag"][id.ToString()] = CreateHaloItem(id);
		return HaloResult(config);
	}

	private JsonObject TrainHalo(JsonObject payload)
	{
		string key = ReadString(payload,"trainId","");
		string owner = key.Split('_')[0];
		if (ClientTable("HaloTrain")[key] is not JsonObject row ||
			info["halo"]["bag"][owner]?["train"] is not JsonObject train)
			return Error(400,"请先激活对应光环");
		string prev = row["prevId"].ToString();
		if (train[key] != null || (prev != "-1" && train[prev] == null))
			return Error(400,"请按顺序培养光环");
		if (!CanConsumeConfigured(row,',',out _)) return Error(400,"光环培养材料不足");
		train[key] = new JsonObject { ["level"]=1, ["id"]=key };
		return HaloResult(row);
	}

	private JsonObject EquipHalo(JsonObject payload)
	{
		int id = ReadInt(payload,"haloId",0);
		if (id > 0 && !IsHaloActive(id)) return Error(400,"光环尚未激活");
		info["halo"]["body"] = id;
		return HaloResult();
	}

	private JsonObject UpdateHaloFacade(JsonObject payload, bool active)
	{
		int id = ReadInt(payload,"facadeId",0);
		if (ClientTable("HaloFacade")[id.ToString()] is not JsonObject row ||
			info["halo"]["bag"][row["haloId"].ToString()] is not JsonObject item)
			return Error(400,"请先激活对应光环");
		var skins = item["facades"].AsObject();
		if (active)
		{
			if (skins[id.ToString()] != null) return Error(400,"外观已激活");
			if (!CanConsumeConfigured(row,',',out _)) return Error(400,"外观激活材料不足");
			skins[id.ToString()] = 1;
		}
		else
		{
			if (skins[id.ToString()] == null) return Error(400,"外观尚未激活");
			item["haloFacade"] = id;
		}
		var result = HaloResult(active ? row : null);
		result["active"] = active;
		return result;
	}

	private JsonObject BuyHaloReward(JsonObject payload)
	{
		int num = Math.Clamp(ReadInt(payload, "count", 1), 1, 99);
		JsonObject jsonObject = info["halo"].AsObject();
		jsonObject["haloRewardCnt"] = ReadInt(jsonObject, "haloRewardCnt", 0) + num;
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["haloRewardCnt"] = jsonObject["haloRewardCnt"].DeepClone(),
			["consume"] = new JsonArray()
		};
	}

	private JsonObject SetFeatureVisibility(JsonObject payload, string key)
	{
		int num = Math.Clamp(ReadInt(payload, "index", 0), 0, 1);
		int num2 = Math.Clamp(ReadInt(payload, "show", 0), 0, 1);
		JsonObject jsonObject = ((num != 0) ? null : info["p1"]?.AsObject());
		if (jsonObject != null)
		{
			jsonObject[key] = num2;
		}
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["index"] = num,
			["show"] = num2
		};
	}

	private JsonObject EchoFeatureMutation(JsonObject payload, string type)
	{
		return new JsonObject
		{
			["code"] = 200,
			[type] = payload[type]?.DeepClone() ?? new JsonObject(),
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

}
