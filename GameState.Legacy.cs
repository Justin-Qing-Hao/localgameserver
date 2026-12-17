using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private static JsonObject CreateInfo(JsonObject user)
	{
		return new JsonObject
		{
			["uid"] = 100,
			["name"] = "本地玩家",
			["sceneId"] = 1,
			["serverTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
			["gmLevel"] = 9,
			["newPlayerStartTime"] = 0,
			["newRank"] = 0,
			["dungeon"] = new JsonArray(),
			["energyOfflineDay"] = 0,
			["masterUid"] = 0,
			["teacherMoneyReward"] = 0,
			["power"] = 0,
			["ticket"] = 1000000,
			["pointTicket"] = 1000000,
			["yuanbao"] = 1000000,
			["jingshu"] = 1000000,
			["spirit"] = 1000000,
			["baoquan"] = 1000000,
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

	private JsonObject SellItemLegacy(JsonObject P_0)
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

	private JsonObject EnterSceneBeforeHeartFix(JsonObject P_0)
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

	private JsonObject UseItemBeforeGiftNameFix(JsonObject P_0)
	{
		JsonObject jsonObject = FindPetFromPayload(P_0);
		int num = ReadInt(P_0, "id", ReadInt(P_0, "itemId", 0));
		string text = ReadString(P_0, "subType", ReadString(P_0, "subtype", string.Empty));
		int num2 = Math.Clamp(ReadInt(P_0, "count", ReadInt(P_0, "num", 1)), 1, 999);
		if (jsonObject != null)
		{
			if (PetTrainingCatalog.IsTrainingFruit(num))
			{
				if (!petTrainingCatalog.TryGetFruit(num, out var fruit))
				{
					return Error(500, $"Pet training configuration for {num} is unavailable");
				}
				return UsePetTrainingFruit(jsonObject, fruit);
			}
			bool flag;
			switch (text)
			{
			case "physicalProgress":
			case "boneProgress":
			case "capacityProgress":
				flag = true;
				break;
			default:
				flag = false;
				break;
			}
			if (flag)
			{
				JsonObject jsonObject2 = (JsonObject)(jsonObject[text] = jsonObject[text]?.AsObject() ?? new JsonObject());
				jsonObject2["exp"] = ReadInt(jsonObject2, "exp", 0) + num2 * 10;
				string text2 = text;
				string text3 = text2.Substring(0, text2.Length - 8);
				jsonObject[text3] = Math.Min(10, ReadInt(jsonObject, text3, 0) + num2);
			}
			else if ((text == "petEXP" || text == "exp") ? true : false)
			{
				jsonObject["petEXP"] = ReadInt(jsonObject, "petEXP", 0) + num2 * 100;
				jsonObject["level"] = Math.Min(100, ReadInt(jsonObject, "level", 30) + ReadInt(jsonObject, "petEXP", 0) / 1000);
			}
			RecalculatePetFightPower(jsonObject);
			SavePetState(jsonObject);
			return new JsonObject
			{
				["code"] = 200,
				["pet"] = jsonObject.DeepClone(),
				["give"] = new JsonArray(),
				["consume"] = new JsonArray()
			};
		}
		string text4 = ReadString(P_0, "entityId", string.Empty);
		JsonObject jsonObject3 = FindItemByEntityId(text4);
		if (jsonObject3 != null && num == 0)
		{
			num = ReadInt(jsonObject3, "id", 0);
		}
		return new JsonObject
		{
			["code"] = 200,
			["id"] = num,
			["entityId"] = text4,
			["give"] = new JsonArray(),
			["consume"] = new JsonArray()
		};
	}

	private void AddGiveToBagBeforeEquipmentContract(JsonObject P_0)
	{
		string text = ReadString(P_0, "type", "item");
		int num = ReadInt(P_0, "subType", ReadInt(P_0, "id", 0));
		int num2 = Math.Max(1, ReadInt(P_0, "count", 1));
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		info["bag"] = jsonObject;
		if (text == "formationFlag")
		{
			var reward = ExtraEquipmentGrants.Grant(this, text, num);
			P_0["entityId"] = reward["entityId"].DeepClone();
			P_0["data"] = reward["data"].DeepClone();
			return;
		}
		string text2 = BagKeyForType(text);
		JsonObject jsonObject2 = (JsonObject)(jsonObject[text2] = jsonObject[text2]?.AsObject() ?? new JsonObject());
		if (text == "item")
		{
			string text3 = $"local_item_{num}";
			JsonObject jsonObject3 = jsonObject2[text3]?.AsObject();
			if (jsonObject3 == null)
			{
				jsonObject3 = new JsonObject
				{
					["id"] = num,
					["entityId"] = text3,
					["type"] = "item",
					["part"] = "item",
					["count"] = num2
				};
				jsonObject2[text3] = jsonObject3;
			}
			else
			{
				jsonObject3["count"] = ReadInt(jsonObject3, "count", 0) + num2;
			}
			return;
		}
		if (text2 == "pet" && petDefinitions.TryGetValue(num, out PetSeed value))
		{
			string text4 = ReadString(P_0, "entityId", $"local_pet_{num}_{Guid.NewGuid():N}");
			JsonObject value2 = CreateLocalPet(value, text4, -1);
			jsonObject["pet"].AsObject()[text4] = value2;
			P_0["entityId"] = text4;
			return;
		}
		string text5 = ReadString(P_0, "entityId", $"local_{text}_{num}_{Guid.NewGuid():N}");
		string text6 = PartForType(text);
		FashionDefinition fashionDefinition = null;
		if (text == "fashion" && fashionCatalog.TryGet(num, out FashionDefinition definition))
		{
			fashionDefinition = definition;
			text6 = definition.Part;
		}
		else if (text == "fashion")
		{
			text6 = (num % 10) switch
			{
				1 => "fashionWeapon", 
				2 => "fashionArmor", 
				_ => "fashionHelmet", 
			};
		}
		JsonObject jsonObject4 = CreateBagItem(num, text5, text, text6);
		NormalizeForgeItem(jsonObject4, initializeBaseAttributes: true);
		jsonObject4["count"] = num2;
		if (text == "feather")
		{
			NormalizeFeather(jsonObject4);
			JsonObject jsonObject5 = FeatureRow("Feather", num);
			if (jsonObject5 != null)
			{
				RollFeatherAttributes(jsonObject4, jsonObject5, vip: false, new HashSet<string>());
			}
			string[] equipmentAttributeNames = EquipmentAttributeNames;
			foreach (string propertyName in equipmentAttributeNames)
			{
				P_0[propertyName] = jsonObject4[propertyName]?.DeepClone();
			}
		}
		checked
		{
			if ((object)fashionDefinition != null)
			{
				long num3 = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
				jsonObject4["startTime"] = num3;
				jsonObject4["expiredTime"] = ((fashionDefinition.UsefulLife < 0) ? (-1) : (num3 + unchecked((long)fashionDefinition.UsefulLife) * 24L * 60 * 60 * 1000));
				jsonObject4["isRenew"] = fashionDefinition.IsRenew;
				jsonObject4["renewTime"] = fashionDefinition.RenewTime;
				jsonObject4["renewTicket"] = fashionDefinition.RenewTicket;
				jsonObject4["usefulLife"] = fashionDefinition.UsefulLife;
				// 新获得的时装要有基础合成值，否则商城购买/开礼盒后显示“合成值 0”
				JsonObject? fashionRow = FeatureRow("Fashion", num);
				if (fashionRow != null)
				{
					// 新时装带配置里的 fashionExp（累计经验），等级按 FashionGrade 反算，避免 0 级显示异常
					string fashionGrade = ReadString(fashionRow, "fashionGrade", "grade1");
					int refineMax = ReadInt(FeatureRow("Common", 1), "fashionRefineMaxLev", 47);
					int totalExp = Math.Max(0, ReadInt(fashionRow, "fashionExp", 0));
					jsonObject4["exp"] = totalExp;
					jsonObject4["level"] = FashionLevelOf(fashionGrade, totalExp, refineMax);
					// 新获得的时装也要立刻带宝珠等级，客户端给 give 的 item 才会显示加成
					jsonObject4["baoZhuLv"] = ReadInt(info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
					CopyFashionAttributes(jsonObject4, fashionRow);
				}
			}
			jsonObject2[text5] = jsonObject4;
			P_0["entityId"] = text5;
			P_0["id"] = num;
			P_0["part"] = text6;
			string[] equipmentAttributeNames = new string[8] { "level", "quality", "startTime", "expiredTime", "isRenew", "renewTime", "renewTicket", "usefulLife" };
			foreach (string propertyName2 in equipmentAttributeNames)
			{
				if (jsonObject4[propertyName2] != null)
				{
					P_0[propertyName2] = jsonObject4[propertyName2].DeepClone();
				}
			}
		}
	}

	private JsonObject BuildClientEntryInfoBeforeEquipmentContract()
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

	private JsonObject PutOnEquipBeforeEquipmentContract(JsonObject P_0)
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

	private JsonObject TakeOffEquipBeforeEquipmentContract(JsonObject P_0)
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

	private JsonObject CreateSinglePlayerCopyBeforeStageFix(JsonObject P_0)
	{
		int num = ReadInt(P_0, "mid", 11);
		int num2 = ReadNodeInt(P_0["rnd"], Random.Shared.Next(1, 10001));
		JsonArray jsonArray = BuildCopyDrops(num, num2);
		activeCopy = new JsonObject
		{
			["mid"] = num,
			["rnd"] = num2,
			["serverRnd"] = num2,
			["createdAt"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
			["drops"] = jsonArray.DeepClone(),
			["claimed"] = new JsonArray()
		};
		DiagnosticLog.Write($"[drop] copy mid={num} rnd={num2} generated={jsonArray.Count}");
		return new JsonObject
		{
			["code"] = 200,
			["rnd"] = num2,
			["mid"] = num,
			["drops"] = jsonArray,
			["selectMonster"] = new JsonObject()
		};
	}

	private JsonObject SyncDropInfoBeforeStageFix(JsonObject P_0)
	{
		if (!(activeCopy?["drops"] is JsonArray jsonArray))
		{
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray(),
				["drops"] = new JsonArray()
			};
		}
		int dropIndex = DecodeDropIndex(P_0, activeCopy, jsonArray.Count);
		if (dropIndex < 0 || dropIndex >= jsonArray.Count || !(jsonArray[dropIndex] is JsonObject jsonObject))
		{
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray(),
				["drops"] = new JsonArray()
			};
		}
		JsonArray jsonArray2 = (activeCopy["claimed"] as JsonArray) ?? new JsonArray();
		activeCopy["claimed"] = jsonArray2;
		if (jsonArray2.Any((JsonNode node) => ReadNodeInt(node, -1) == dropIndex))
		{
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray(),
				["drops"] = new JsonArray(),
				["alreadyClaimed"] = true
			};
		}
		jsonArray2.Add(dropIndex);
		JsonObject value = ApplyDropGive(jsonObject);
		Save();
		DiagnosticLog.Write($"[drop] picked mid={ReadInt(activeCopy, "mid", 0)} dropIndex={dropIndex} {ReadString(jsonObject, "type", "")}:{ReadString(jsonObject, "subType", "")} x{ReadInt(jsonObject, "count", 0)}");
		return new JsonObject
		{
			["code"] = 200,
			["give"] = new JsonArray { value },
			["drops"] = new JsonArray()
		};
	}

	private JsonObject FinishCopyBeforeStageFix(JsonObject P_0)
	{
		return ProgressConsistency.Finish(this, P_0);
	}

}
