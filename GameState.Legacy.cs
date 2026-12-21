using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	// 保留原玩法调用的接口，余额、物品与发奖规则由同一组服务实现。
	internal void AddGiveToBag(JsonObject give) => Rewards.Grant(give);
	internal int GetMoney(string subType) => Wallet.Get(subType);
	internal void SetMoney(string subType, int value) => Wallet.Set(subType, value);

	internal static JsonObject CreateInfo(JsonObject user)
	{
		return new JsonObject
		{
			["uid"] = 100,
			["name"] = "本地玩家",
			["sceneId"] = 1,
			["serverTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
			["gmLevel"] = 0,
			["newPlayerStartTime"] = 0,
			["newRank"] = 0,
			["dungeon"] = new JsonArray(),
			["energyOfflineDay"] = 0,
			["masterUid"] = 0,
			["teacherMoneyReward"] = 0,
			["power"] = 0,
			["ticket"] = 0,
			["pointTicket"] = 0,
			["yuanbao"] = 0,
			["jingshu"] = 0,
			["spirit"] = 0,
			["baoquan"] = 0,
			["roleLoadouts"] = new JsonObject(),
			["matchTown"] = new JsonObject(),
			["bag"] = CreateBag(),
			["socialSetting"] = new JsonObject(),
			["clientStore"] = new JsonObject(),
			["task"] = new JsonObject { ["quest"] = new JsonArray() },
			["activityOther"] = new JsonObject(),
			["compose"] = new JsonObject
			{
				["exp"] = 0,
				["level"] = 1
			},
			["stove"] = new JsonObject
			{
				["fire"] = 0,
				["level"] = 0,
				["id"] = 0
			},
			["landingReward"] = new JsonObject(),
			["landingRewardOther"] = new JsonObject(),
			["landingRewardOtherUser"] = new JsonObject(),
			["calendarSignIn"] = new JsonObject(),
			["nationalSignIn"] = new JsonObject(),
			["double11LandingReward"] = new JsonObject(),
			["vip"] = new JsonObject
			{
				["level"] = 0,
				["exp"] = 0
			},
			["buffs"] = new JsonArray(),
			["dailyTaskSpecial"] = new JsonObject(),
			["monthCard"] = new JsonObject(),
			["cloudLadder"] = new JsonObject(),
			["relicTreasure"] = new JsonObject(),
			["halo"] = CreateHaloState(),
			["p1"] = new JsonObject
			{
				["charId"] = 2001,
				["userId"] = 100,
				["level"] = 1,
				["name"] = "本地玩家",
				["hp"] = 250000,
				["hpMax"] = 250000,
				["mp"] = 1000,
				["mpMax"] = 1000,
				["atk"] = 523,
				["phyDef"] = 20,
				["magRes"] = 20,
				["reHP"] = 0,
				["reMP"] = 1000,
				["campId"] = 1,
				["ps"] = 1,
				["protectPoint"] = -1,
				["walkSpeed"] = 80,
				["equipments"] = new JsonObject(),
				["skill"] = new JsonObject(),
				["keyboard"] = new JsonObject(),
				["heart"] = new JsonObject(),
				["medical"] = new JsonObject(),
				["type"] = 0,
				["hpLoseDict"] = new JsonArray(),
				["hurtSkills"] = new JsonObject(),
				["halo"] = CreateHaloState()
			}
		};
	}

	internal JsonObject SellItemLegacy(JsonObject P_0)
	{
		string text = ReadString(P_0, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text) || !(info["bag"] is JsonObject jsonObject))
		{
			return Error(404, "Item was not found");
		}
		JsonObject jsonObject2 = null;
		JsonObject jsonObject3 = null;
		string[] array = new string[10] { "equip", "magicWeapon", "rune", "item", "fashion", "pet", "petElf", "wing", "fairy", "title" };
		foreach (string propertyName in array)
		{
			if (jsonObject[propertyName] is JsonObject jsonObject4 && jsonObject4[text] is JsonObject jsonObject5)
			{
				jsonObject2 = jsonObject5;
				jsonObject3 = jsonObject4;
				break;
			}
		}
		if (jsonObject2 == null || jsonObject3 == null)
		{
			return Error(404, "Item was not found");
		}
		if (string.Equals(ReadString(jsonObject2, "type", string.Empty), "equipment", StringComparison.OrdinalIgnoreCase) && ReadInt(jsonObject2, "lock", 0) != 0)
		{
			return Error(400, "Locked equipment cannot be sold");
		}
		int num = Math.Max(1, ReadInt(jsonObject2, "count", 1));
		int num2 = ReadInt(P_0, "count", num);
		if (num2 <= 0 || num2 > num)
		{
			return Error(400, "Invalid sell count");
		}
		int num3 = num2;
		if (num3 == num)
		{
			jsonObject3.Remove(text);
		}
		else
		{
			jsonObject2["count"] = num - num3;
		}
		JsonObject value = new JsonObject
		{
			["type"] = "coin",
			["subType"] = "spirit",
			["count"] = num3 * 10
		};
		SetMoney("spirit", GetMoney("spirit") + num3 * 10);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["consume"] = new JsonArray
			{
				new JsonObject
				{
					["type"] = ReadString(jsonObject2, "type", "item"),
					["subType"] = ReadInt(jsonObject2, "id", 0),
					["count"] = num3
				}
			},
			["give"] = new JsonArray { value }
		};
	}

	internal JsonObject BuildSceneResponse(JsonObject P_0)
	{
		int num = ReadInt(P_0, "sceneId", 1);
		info["sceneId"] = num;
		info["serverTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
		Save();
		JsonObject jsonObject = new JsonObject
		{
			["code"] = 200,
			["sceneId"] = num
		};
		JsonObject value = BuildClientSceneRecord();
		jsonObject["user"] = user.DeepClone();
		jsonObject["curRecord"] = value;
		return jsonObject;
	}


	internal void CreateInventoryEntity(JsonObject give, JsonObject bucket, string type, int id, int count)
	{
		if (BagKeyForType(type) == "pet" && petDefinitions.TryGetValue(id, out PetSeed value))
		{
			string petId = ReadString(give, "entityId", $"local_pet_{id}_{Guid.NewGuid():N}");
			JsonObject value2 = CreateLocalPet(value, petId, -1);
			bucket[petId] = value2;
			give["entityId"] = petId;
			return;
		}
		string entityId = ReadString(give, "entityId", $"local_{type}_{id}_{Guid.NewGuid():N}");
		string part = PartForType(type);
		FashionDefinition fashionDefinition = null;
		if (type == "fashion" && fashionCatalog.TryGet(id, out FashionDefinition definition))
		{
			fashionDefinition = definition;
			part = definition.Part;
		}
		else if (type == "fashion")
		{
			part = (id % 10) switch
			{
				1 => "fashionWeapon",
				2 => "fashionArmor",
				_ => "fashionHelmet",
			};
		}
		JsonObject item = CreateBagItem(id, entityId, type, part);
		NormalizeForgeItem(item, initializeBaseAttributes: true);
		item["count"] = count;
		if (type == "feather")
		{
			NormalizeFeather(item);
			JsonObject featherRow = FeatureRow("Feather", id);
			if (featherRow != null)
			{
				RollFeatherAttributes(item, featherRow, vip: false, new HashSet<string>());
			}
			string[] equipmentAttributeNames = EquipmentAttributeNames;
			foreach (string propertyName in equipmentAttributeNames)
			{
				give[propertyName] = item[propertyName]?.DeepClone();
			}
		}
		checked
		{
			if ((object)fashionDefinition != null)
			{
				long now = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
				item["startTime"] = now;
				item["expiredTime"] = ((fashionDefinition.UsefulLife < 0) ? (-1) : (now + unchecked((long)fashionDefinition.UsefulLife) * 24L * 60 * 60 * 1000));
				item["isRenew"] = fashionDefinition.IsRenew;
				item["renewTime"] = fashionDefinition.RenewTime;
				item["renewTicket"] = fashionDefinition.RenewTicket;
				item["usefulLife"] = fashionDefinition.UsefulLife;
				// 新获得的时装要有基础合成值，否则商城购买/开礼盒后显示“合成值 0”
				JsonObject? fashionRow = FeatureRow("Fashion", id);
				if (fashionRow != null)
				{
					// 新时装带配置里的 fashionExp（累计经验），等级按 FashionGrade 反算，避免 0 级显示异常
					string fashionGrade = ReadString(fashionRow, "fashionGrade", "grade1");
					int refineMax = ReadInt(FeatureRow("Common", 1), "fashionRefineMaxLev", 47);
					int totalExp = Math.Max(0, ReadInt(fashionRow, "fashionExp", 0));
					item["exp"] = totalExp;
					item["level"] = FashionLevelOf(fashionGrade, totalExp, refineMax);
					// 新获得的时装也要立刻带宝珠等级，客户端给 give 的 item 才会显示加成
					item["baoZhuLv"] = ReadInt(info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
					CopyFashionAttributes(item, fashionRow);
				}
			}
			bucket[entityId] = item;
			give["entityId"] = entityId;
			give["id"] = id;
			give["part"] = part;
			string[] equipmentAttributeNames = new string[8] { "level", "quality", "startTime", "expiredTime", "isRenew", "renewTime", "renewTicket", "usefulLife" };
			foreach (string propertyName2 in equipmentAttributeNames)
			{
				if (item[propertyName2] != null)
				{
					give[propertyName2] = item[propertyName2].DeepClone();
				}
			}
		}
	}

	internal JsonObject BuildEntrySnapshot()
	{
		SyncFeatherDaily();
		JsonObject jsonObject = info.DeepClone().AsObject();
		jsonObject.Remove("formation");
		int value = ReadInt(info, "showWing", ReadInt(info["p1"]?.AsObject(), "showWing", 1));
		jsonObject["showWing"] = Math.Clamp(value, 0, 1);
		jsonObject["task"] = BuildClientTaskSnapshot();
		JsonArray jsonArray = BuildClientQuestSnapshot();
		jsonObject["quest"] = jsonArray.DeepClone();
		if (jsonObject["task"] is JsonObject jsonObject2)
		{
			jsonObject2["quest"] = jsonArray.DeepClone();
		}
		if (jsonObject["bag"] is JsonObject jsonObject3)
		{
			jsonObject3["equip"] = BuildClientEntryEquipmentMap();
			JsonObject jsonObject4 = new JsonObject();
			if (info["bag"]?["wing"] is JsonObject jsonObject5)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject5)
				{
					if (item.Value is JsonObject jsonObject6 && ReadInt(jsonObject6, "status", 0) <= 0)
					{
						jsonObject4[item.Key] = BuildClientWing(jsonObject6);
					}
				}
			}
			jsonObject3["wing"] = jsonObject4;
			jsonObject3["feather"] = ((jsonObject["bag"] is JsonObject jsonObject7 && jsonObject7["feather"] is JsonObject jsonObject8) ? jsonObject8.DeepClone() : new JsonObject());
			jsonObject3["formationFlag"] = new JsonObject();
			NormalizeClientStackedItems(jsonObject3);
			NormalizeClientFashionItems(jsonObject);
		}
		jsonObject["halo"] = CreateHaloState();
		if (jsonObject["p1"] is JsonObject jsonObject9)
		{
			string[] array = new string[3] { "showHalo", "haloId", "haloFacadeId" };
			foreach (string propertyName in array)
			{
				jsonObject9.Remove(propertyName);
			}
			jsonObject9["showWing"] = jsonObject["showWing"].DeepClone();
		}
		return jsonObject;
	}

	internal JsonObject PutOnSpecialEquip(JsonObject P_0)
	{
		string text = ReadString(P_0, "type", "equipment");
		string text2 = ReadString(P_0, "entityId", string.Empty);
		int num = Math.Clamp(ReadInt(P_0, "index", 0), 0, 1);
		if (string.IsNullOrWhiteSpace(text2))
		{
			return Error(400, "Missing entityId");
		}
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		info["bag"] = jsonObject;
		JsonObject jsonObject2 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = jsonObject2;
		JsonObject jsonObject3 = (JsonObject)(jsonObject2["equipments"] = jsonObject2["equipments"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject4 = FindBagItem(jsonObject, text2, text, out string bagKey);
		if (jsonObject4 == null)
		{
			JsonObject jsonObject5 = FindEquippedItem(jsonObject3, text2);
			if (jsonObject5 == null)
			{
				return Error(404, "Equipment " + text2 + " was not found");
			}
			return new JsonObject
			{
				["code"] = 200,
				["type"] = text,
				["index"] = num,
				["equipEntityId"] = text2,
				["equip"] = jsonObject5.DeepClone()
			};
		}
		string text3 = ReadString(jsonObject4, "part", PartForType(text));
		JsonObject jsonObject6 = new JsonObject
		{
			["code"] = 200,
			["type"] = text,
			["index"] = num,
			["equipEntityId"] = text2
		};
		if (jsonObject3[text3] is JsonObject jsonObject7)
		{
			string text4 = ReadString(jsonObject7, "entityId", string.Empty);
			if (!string.IsNullOrWhiteSpace(text4))
			{
				jsonObject6["oldEntityId"] = text4;
				JsonObject jsonObject8 = jsonObject7.DeepClone().AsObject();
				jsonObject8["fightStatus"] = -1;
				AddItemObjectToBag(jsonObject, jsonObject8);
			}
		}
		jsonObject[bagKey]?.AsObject().Remove(text2);
		JsonObject jsonObject9 = jsonObject4.DeepClone().AsObject();
		jsonObject9["index"] = num;
		if (text3 == "pet")
		{
			jsonObject9["fightStatus"] = 1;
		}
		if (string.Equals(text, "title", StringComparison.OrdinalIgnoreCase) || string.Equals(text3, "title", StringComparison.OrdinalIgnoreCase))
		{
			if (jsonObject3["title"] is JsonObject obj)
			{
				int previousId = ReadInt(obj, "id", 0);
				if (previousId > 0 && info["bag"]?["title"] is JsonObject source)
				{
					JsonObject jsonObject10 = source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == previousId);
					if (jsonObject10 != null)
					{
						jsonObject10["status"] = -1;
						jsonObject10["equipPNum"] = 0;
					}
				}
			}
			jsonObject9["status"] = 1;
			jsonObject9["equipPNum"] = Math.Clamp(ReadInt(P_0, "pNum", num + 1), 1, 2);
			text3 = "title";
		}
		jsonObject3[text3] = jsonObject9;
		jsonObject6["equip"] = jsonObject9.DeepClone();
		SaveActiveRoleLoadout(jsonObject2);
		Save();
		return jsonObject6;
	}

	internal JsonObject TakeOffSpecialEquip(JsonObject P_0)
	{
		string text = ReadString(P_0, "type", "equipment");
		string text2 = ReadString(P_0, "part", PartForType(text));
		int num = Math.Clamp(ReadInt(P_0, "index", 0), 0, 1);
		JsonObject jsonObject = info["p1"]?.AsObject();
		JsonObject jsonObject2 = jsonObject?["equipments"]?.AsObject();
		if (!(jsonObject2?[text2] is JsonObject jsonObject3))
		{
			return Error(404, "Nothing equipped in " + text2);
		}
		string text3 = ReadString(jsonObject3, "entityId", string.Empty);
		jsonObject2.Remove(text2);
		jsonObject3["fightStatus"] = -1;
		if (string.Equals(text, "title", StringComparison.OrdinalIgnoreCase) || string.Equals(text2, "title", StringComparison.OrdinalIgnoreCase))
		{
			jsonObject3["status"] = -1;
			jsonObject3["equipPNum"] = 0;
		}
		AddItemObjectToBag(info["bag"]?.AsObject() ?? CreateBag(), jsonObject3);
		if (jsonObject != null)
		{
			SaveActiveRoleLoadout(jsonObject);
		}
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["type"] = text,
			["index"] = num,
			["entityId"] = text3
		};
	}

}
