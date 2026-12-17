using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject GetPower()
	{
		return BuildPowerResponse();
	}

	private JsonObject GetAtkPoint(JsonObject payload)
	{
		return BuildPowerResponse();
	}

	private JsonObject BuildPowerResponse()
	{
		return GiftHandlerContract.Power(this);
	}

	internal double GetEffectiveRoleAttribute(JsonObject p1, string attribute)
	{
		return CollectionBonus.RoleAttribute(this, p1, attribute) + FairyHaloBonus(p1, attribute);
	}

	private int FairyHaloBonus(JsonObject role, string attribute)
	{
		int index = ReferenceEquals(role, info["p2"]) ? 1 : ReadInt(role, "ps", 1) - 1;
		var seen = new System.Collections.Generic.HashSet<string>();
		int total = 0;
		void Add(JsonObject fairy)
		{
			if (fairy == null || ReadInt(fairy, "index", index) != index) return;
			int id = ReadInt(fairy, "id", 0);
			int level = ReadInt(fairy, "haloLevel", 0);
			if (level <= 0 || !seen.Add(ReadString(fairy, "entityId", id.ToString()))) return;
			for (int i = 1; i <= level; i++)
			{
				var halo = fairyCatalog.GetHalo(id, i);
				if (halo == null) break;
				if (halo.AttributeT == attribute) total += halo.AttributeV;
			}
		}
		Add(role["equipments"]?["fairy"] as JsonObject);
		if (info["bag"]?["fairy"] is JsonObject bag)
			foreach (var entry in bag) Add(entry.Value as JsonObject);
		return total;
	}

	private static bool IsRoleEquipmentForPower(string slot, JsonObject item)
	{
		if (string.Equals(slot, "pet", StringComparison.OrdinalIgnoreCase))
		{
			return false;
		}
		string a = ReadString(item, "type", string.Empty);
		if (string.Equals(a, "wing", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "halo", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "formationFlag", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "fairy", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "pet", StringComparison.OrdinalIgnoreCase))
		{
			return false;
		}
		if (a == "weaponSpirit") return true;
		if (string.Equals(a, "fashion", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "equipment", StringComparison.OrdinalIgnoreCase) || string.Equals(a, "amulet", StringComparison.OrdinalIgnoreCase))
		{
			return true;
		}
		if (string.Equals(a, "title", StringComparison.OrdinalIgnoreCase))
		{
			return ReadInt(item, "status", 1) > 0;
		}
		string text = ReadString(item, "part", string.Empty);
		if (string.Equals(text, "title", StringComparison.OrdinalIgnoreCase))
		{
			return ReadInt(item, "status", 1) > 0;
		}
		switch (text)
		{
		case "amulet":
		case "helmet":
		case "weapon":
		case "armor":
		case "title":
		case "necklace":
		case "ornament":
		case "ring":
		case "amulet2":
		case "fashionWeapon":
		case "fashionArmor":
		case "fashionHelmet":
			return true;
		default:
			return false;
		}
	}

	internal static int ClampPowerToInt(double value)
	{
		if (double.IsNaN(value) || value <= 0.0)
		{
			return 0;
		}
		if (value >= 2147483647.0)
		{
			return int.MaxValue;
		}
		return (int)Math.Round(value, MidpointRounding.AwayFromZero);
	}

	internal int GetEquipmentAttributeTotal(JsonObject item, string attribute)
	{
		double num = ReadDouble(item, attribute, 0.0);
		if (equipmentForgeCatalog.TryGetEquipment(ReadInt(item, "id", 0), out JsonObject value) && double.TryParse(ReadString(value, attribute + "Add", "0"), NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			num += Math.Round((double)Math.Max(0, ReadInt(item, "level", 0)) * result, MidpointRounding.AwayFromZero);
		}
		if (!(item["inlay"] is JsonObject source))
		{
			return checked((int)Math.Round(num, MidpointRounding.AwayFromZero));
		}
		foreach (int item2 in source.Select((KeyValuePair<string, JsonNode> pair) => GetInlaidItemId(pair.Value)))
		{
			if (item2 > 0 && equipmentForgeCatalog.TryGetProp(item2, out JsonObject value2) && !(ReadString(value2, "attributeV1", string.Empty) != attribute))
			{
				int num2 = ReadInt(value2, "attributeV2", 0);
				int num3 = num2;
				if (ReadInt(item, "injectLevel", 0) > 0 && equipmentForgeCatalog.TryGetInject(ReadInt(item, "id", 0), ReadInt(item, "injectLevel", 0), out JsonObject value3))
				{
					num3 += (int)Math.Round((double)num2 * Math.Max(0.0, ReadDouble(value3, attribute, 0.0)), MidpointRounding.AwayFromZero);
				}
				int num4 = ReadInt(value, "equExtractId", 0);
				if (item["extract"] is JsonObject obj && ReadInt(obj, "level", 0) > 0 && num4 > 0 && equipmentForgeCatalog.TryGetExtract(num4, out JsonObject value4))
				{
					int index = Math.Max(0, ReadInt(obj, "level", 0));
					double val = ReadIndexedDouble(value4, attribute, index, 0.0);
					num3 += (int)Math.Round((double)num2 * Math.Max(0.0, val), MidpointRounding.AwayFromZero);
				}
				num += (double)num3;
			}
		}
		if (item["recast"] is JsonObject jsonObject)
		{
			num += Math.Round(ReadDouble(jsonObject[attribute]?.AsObject(), "add", 0.0), MidpointRounding.AwayFromZero);
		}
		if (ReadString(item, "type", string.Empty) == "fashion")
		{
			JsonObject? fashionRow = FeatureRow("Fashion", ReadInt(item, "id", 0));
			if (fashionRow != null && double.TryParse(ReadString(fashionRow, attribute + "Add", "0"), NumberStyles.Float, CultureInfo.InvariantCulture, out double add))
			{
				num += Math.Round((double)(Math.Max(0, ReadInt(item, "level", 0)) % 6) * add, MidpointRounding.AwayFromZero);
			}
			int baoZhuLevel = ReadInt(item, "baoZhuLv", 0);
			if (baoZhuLevel <= 0)
			{
				baoZhuLevel = ReadInt(info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
			}
			JsonObject? extract = FeatureRow("FashionExtract", 1);
			string[] basicAtt = ReadString(extract, "basicAtt", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries);
			if (baoZhuLevel > 0 && baoZhuLevel < basicAtt.Length && double.TryParse(basicAtt[baoZhuLevel], NumberStyles.Float, CultureInfo.InvariantCulture, out double ratio))
			{
				num += Math.Round(num * ratio, MidpointRounding.AwayFromZero);
			}
		}
		return checked((int)Math.Round(num, MidpointRounding.AwayFromZero));
	}

	private JsonObject GetPetFightPower(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing entityId");
		}
		JsonObject jsonObject = FindPet(text);
		if (jsonObject == null)
		{
			return new JsonObject
			{
				["code"] = 200,
				["entityId"] = text,
				["fightPower"] = 0,
				["pet"] = null
			};
		}
		RecalculatePetFightPower(jsonObject);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["fightPower"] = ReadInt(jsonObject, "fightPower", 0),
			["pet"] = jsonObject.DeepClone()
		};
	}

	private JsonObject ChangeJob(JsonObject payload)
	{
		return SkillLifecycle.ChangeProfession(this, payload);
	}

	private JsonObject UpgradeSkill(JsonObject payload)
	{
		JsonObject jsonObject = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = jsonObject;
		int num = ReadInt(payload, "skillId", 0);
		int num2 = Math.Clamp(ReadInt(payload, "index", 0), 0, 1);
		if (num <= 0)
		{
			return Error(400, "Missing skillId");
		}
		JsonObject jsonObject2 = (JsonObject)(jsonObject["skill"] = jsonObject["skill"]?.AsObject() ?? new JsonObject());
		int num3 = Math.Clamp(ReadInt(jsonObject2, num.ToString(), 0) + 1, 1, 10);
		jsonObject2[num.ToString()] = num3;
		JsonObject jsonObject3 = (JsonObject)(jsonObject["keyboard"] = jsonObject["keyboard"]?.AsObject() ?? new JsonObject());
		if (num3 == 1 && jsonObject3["skill1"] == null)
		{
			jsonObject3["skill1"] = num;
		}
		SaveActiveRoleLoadout(jsonObject);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["skillId"] = num,
			["level"] = num3,
			["index"] = num2,
			["consume"] = new JsonArray(),
			["role"] = jsonObject.DeepClone()
		};
	}

	private JsonObject ResetAllSkill(JsonObject payload)
	{
		return SkillLifecycle.ResetSkills(this, payload);
	}

	private JsonObject ResetJob(JsonObject payload)
	{
		return SkillLifecycle.ResetProfession(this, payload);
	}

	private JsonObject SaveKeyboard(JsonObject payload)
	{
		return ProgressConsistency.SaveKeyboard(this, payload);
	}

	private JsonObject UpgradeHeart(JsonObject payload)
	{
		return HeartLifecycle.Upgrade(this, payload);
	}

	private JsonObject UseMedical(JsonObject payload)
	{
		return HeartLifecycle.Medical(this, payload);
	}

	private static (string Attribute, int Value) HeartAttribute(int heartId)
	{
		return heartId switch
		{
			10001 => (Attribute: "hpMax", Value: 100), 
			10002 => (Attribute: "mpMax", Value: 50), 
			10003 => (Attribute: "atk", Value: 10), 
			10004 => (Attribute: "phyDef", Value: 2), 
			10005 => (Attribute: "reHP", Value: 2), 
			10006 => (Attribute: "reMP", Value: 1), 
			_ => (Attribute: "hpMax", Value: 0), 
		};
	}

	private static JsonObject BasicAttributeGive(string attribute, int value)
	{
		return new JsonObject
		{
			["type"] = "basic",
			["subType"] = attribute,
			["count"] = value
		};
	}

	private JsonObject UseItem(JsonObject payload)
	{
		return GiftNicknameContract.Use(this, payload);
	}

	private JsonObject UsePetTrainingFruit(JsonObject pet, PetTrainingFruit fruit)
	{
		if (GetBagItemCount(fruit.Id) < 1)
		{
			return Error(500, $"Not enough pet training fruit ({fruit.Id})");
		}
		int totalTraining = GetPetTrainingTotal(pet);
		if (totalTraining >= petTrainingCatalog.TotalTrainingLimit)
		{
			return Error(500, "Pet total training has reached its limit");
		}
		PetTrainingRoll[] array = fruit.Rolls.Where((PetTrainingRoll roll) => CanStartPetTraining(pet, roll.ProgressAttribute, fruit.LevelLimit, totalTraining)).ToArray();
		if (array.Length == 0)
		{
			return Error(500, "Pet training has reached its configured limit");
		}
		PetTrainingRoll petTrainingRoll = SelectPetTrainingRoll(array);
		JsonObject jsonObject = pet[petTrainingRoll.ProgressAttribute]?.AsObject() ?? new JsonObject();
		pet[petTrainingRoll.ProgressAttribute] = jsonObject;
		int num = Math.Max(0, ReadInt(jsonObject, "level", 0));
		int num2 = Math.Max(0, ReadInt(jsonObject, "exp", 0)) + petTrainingRoll.Experience;
		int num3 = 0;
		int num4 = Math.Max(0, ReadInt(pet, "quality", 0));
		PetTrainingRequirement requirement;
		while (num < fruit.LevelLimit && totalTraining + num3 < petTrainingCatalog.TotalTrainingLimit && petTrainingCatalog.TryGetLevelRequirement(num, out requirement) && num4 >= requirement.Quality && num2 >= requirement.Experience)
		{
			num2 -= requirement.Experience;
			num++;
			num3++;
		}
		jsonObject["level"] = num;
		jsonObject["exp"] = num2;
		if (num3 > 0)
		{
			string progressAttribute = petTrainingRoll.ProgressAttribute;
			string text = progressAttribute.Substring(0, progressAttribute.Length - 8);
			pet[text] = Math.Max(0, ReadInt(pet, text, 0)) + num3;
		}
		ConsumeBagItem(fruit.Id, 1);
		SavePetState(pet);
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = pet.DeepClone(),
			["consume"] = new JsonArray
			{
				new JsonObject
				{
					["type"] = "item",
					["subType"] = fruit.Id,
					["count"] = 1
				}
			},
			["give"] = new JsonArray { BasicAttributeGive(petTrainingRoll.ProgressAttribute, petTrainingRoll.Experience) }
		};
	}

	private bool CanStartPetTraining(JsonObject pet, string progressAttribute, int fruitLevelLimit, int totalTraining)
	{
		if (totalTraining >= petTrainingCatalog.TotalTrainingLimit)
		{
			return false;
		}
		JsonObject obj = pet[progressAttribute]?.AsObject();
		int num = Math.Max(0, ReadInt(obj, "level", 0));
		if (num >= fruitLevelLimit)
		{
			return false;
		}
		if (petTrainingCatalog.TryGetLevelRequirement(num, out var requirement))
		{
			return Math.Max(0, ReadInt(pet, "quality", 0)) >= requirement.Quality;
		}
		return false;
	}

	private static int GetPetTrainingTotal(JsonObject pet)
	{
		return Math.Max(0, ReadInt(pet["physicalProgress"]?.AsObject(), "level", 0)) + Math.Max(0, ReadInt(pet["boneProgress"]?.AsObject(), "level", 0)) + Math.Max(0, ReadInt(pet["capacityProgress"]?.AsObject(), "level", 0));
	}

	private static PetTrainingRoll SelectPetTrainingRoll(IReadOnlyList<PetTrainingRoll> rolls)
	{
		int maxValue = rolls.Sum((PetTrainingRoll roll) => Math.Max(1, roll.Weight));
		int num = Random.Shared.Next(maxValue);
		foreach (PetTrainingRoll roll in rolls)
		{
			num -= Math.Max(1, roll.Weight);
			if (num < 0)
			{
				return roll;
			}
		}
		return rolls[rolls.Count - 1];
	}

	private JsonObject SellItem(JsonObject payload)
	{
		if (payload?["type"]?.ToString() == "item" && payload["id"] != null)
            return SellStack(payload);
        return EquipmentSales.Sell(this, payload);
	}

}
