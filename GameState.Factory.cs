using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private static JsonObject? ParseObject(JsonNode? value)
	{
		if (value is JsonObject result)
		{
			return result;
		}
		if (!(value is JsonValue jsonValue))
		{
			return null;
		}
		try
		{
			return JsonNode.Parse(jsonValue.GetValue<string>())?.AsObject();
		}
		catch
		{
			return null;
		}
	}

	internal static int ReadInt(JsonObject? obj, string key, int fallback)
	{
		JsonNode jsonNode = obj?[key];
		if (jsonNode == null)
		{
			return fallback;
		}
		try
		{
			return jsonNode.GetValue<int>();
		}
		catch
		{
		}
		try
		{
			int result;
			return int.TryParse(jsonNode.GetValue<string>(), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
		}
		catch
		{
			return fallback;
		}
	}

	internal void Save()
	{
		Storage.Save();
	}

	internal static JsonObject CreateUser()
	{
		return new JsonObject
		{
			["status"] = 1,
			["uid"] = 100,
			["name"] = "本地玩家",
			["ticket"] = 0,
			["yuanbao"] = 0,
			["jingshu"] = 0,
			["baoquan"] = 0,
			["recordCount"] = 0,
			["rechargeMoney"] = 0,
			["rechargeMoney2"] = 0,
			["totalRechargeMoney"] = 0,
			["createTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
			["records"] = new JsonArray()
		};
	}
	private void NormalizeUserRecords()
	{
		user["status"] = 1;
		if (user["ticket"] == null)
		{
			user["ticket"] = 0;
		}
		if (user["yuanbao"] == null)
		{
			user["yuanbao"] = 0;
		}
		if (user["jingshu"] == null)
		{
			user["jingshu"] = 0;
		}
		if (user["baoquan"] == null)
		{
			user["baoquan"] = 0;
		}
		ExtraRecords.FinishRecords(this);
	}
	private void NormalizeInfo(JsonObject user)
	{
		RecordHandlerContract.NormalizeInfo(this, user);
	}

	internal void ApplyRoleLoadout(JsonObject p1, int charId)
	{
		SkillLifecycle.LoadRole(Config.Game("LocalSkillRules"), p1, charId);
	}

	private void ApplyJobLoadout(JsonObject p1, int baseCharId, int jobId)
	{
		SkillLifecycle.RestoreLoadout(Config.Game("LocalSkillRules"), p1, baseCharId, jobId);
	}

	private static int GetDefaultJobId(int baseCharId)
	{
		return 2010 + (baseCharId - 2000);
	}

	internal static int GetBaseRoleId(int charId)
	{
		if (charId >= 2001 && charId <= 2008)
		{
			return charId;
		}
		int num = Math.Abs(charId) % 10;
		if (num < 1 || num > 8)
		{
			return 2001;
		}
		return 2000 + num;
	}

	internal static int GetJobIndex(int jobId)
	{
		switch (jobId / 10)
		{
		case 201:
			return 0;
		case 202:
			return 1;
		case 208:
			return 2;
		case 209:
			return 3;
		case 203:
			if (jobId == 2031)
			{
				return 4;
			}
			break;
		}
		return 0;
	}

	private static JsonObject CreateBagItem(int id, string entityId, string type, string part, int index = 0)
	{
		return new JsonObject
		{
			["id"] = id,
			["entityId"] = entityId,
			["type"] = type,
			["part"] = part,
			["index"] = index,
			["count"] = 1,
			["level"] = 30,
			["quality"] = 3,
			["hpMax"] = ((part == "armor") ? 1800 : 0),
			["mpMax"] = ((part == "helmet") ? 800 : 0),
			["atk"] = ((part == "weapon") ? 260 : 0),
			["phyDef"] = ((part == "armor") ? 80 : ((part == "helmet") ? 50 : 0)),
			["magRes"] = ((part == "armor") ? 80 : ((part == "helmet") ? 50 : 0)),
			["reHP"] = 0,
			["reMP"] = 0,
			["hit"] = 0,
			["dodge"] = 0,
			["critical"] = ((part == "weapon") ? 30 : 0),
			["toughness"] = 0,
			["lucky"] = 0,
			["guardian"] = 0,
			["inlay"] = new JsonObject(),
			["gemHole"] = new JsonObject(),
			["recast"] = new JsonObject(),
			["recastSkill"] = new JsonObject(),
			["extract"] = new JsonObject()
		};
	}

	private static JsonObject CreateMagicWeapon(int id, string entityId, int index)
	{
		return new JsonObject
		{
			["id"] = id,
			["entityId"] = entityId,
			["type"] = "amulet",
			["part"] = "amulet",
			["index"] = index,
			["count"] = 1,
			["name"] = "九环圣经",
			["level"] = 0,
			["step"] = 1,
			["quality"] = 1,
			["exp"] = 0,
			["hpMax"] = 1000,
			["mpMax"] = 200,
			["atk"] = 100,
			["phyDef"] = 30,
			["magRes"] = 30,
			["growthRate"] = 1,
			["fiveElements"] = "1",
			["cd"] = 0,
			["inlay"] = new JsonObject(),
			["gemHole"] = new JsonObject()
		};
	}

	private IReadOnlyDictionary<int, PetSeed> LoadPetCatalog(string configRoot)
	{
		Dictionary<int, PetSeed> dictionary = new Dictionary<int, PetSeed>();
		string text = Path.Combine(configRoot, "Pet.json");
		try
		{
			JsonObject jsonObject = Config.Server("Pet");
			if (jsonObject != null)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject)
				{
					if (!(item.Value is JsonObject jsonObject2))
					{
						continue;
					}
					int result = ReadInt(jsonObject2, "id", 0);
					if (result > 0 || int.TryParse(item.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out result))
					{
						string text2 = ReadString(jsonObject2, "name", string.Empty).Trim();
						if (!string.IsNullOrWhiteSpace(text2))
						{
							int val = Math.Max(ParseDelimitedIntMaximum(jsonObject2, "physical", 1), Math.Max(ParseDelimitedIntMaximum(jsonObject2, "bone", 1), ParseDelimitedIntMaximum(jsonObject2, "capacity", 1)));
							dictionary[result] = new PetSeed(result, text2, ParsePetSkillIds(ReadString(jsonObject2, "skills", string.Empty)), Math.Max(1, ReadInt(jsonObject2, "quality", 1)), Math.Max(1, ReadInt(jsonObject2, "hpMax", 1)), Math.Max(1, ReadInt(jsonObject2, "atk", 1)), Math.Max(0, ReadInt(jsonObject2, "phyDef", 0)), Math.Max(0, ReadInt(jsonObject2, "reHP", 0)), Math.Max(1, ParseDelimitedIntMaximum(jsonObject2, "hpQualification", 1)), Math.Max(1, ParseDelimitedIntMaximum(jsonObject2, "reHpQualification", 1)), Math.Max(1, ParseDelimitedIntMaximum(jsonObject2, "atkQualification", 1)), Math.Max(1, ParseDelimitedIntMaximum(jsonObject2, "defQualification", 1)), Math.Max(1, val), Math.Max(1, ReadInt(jsonObject2, "grow", 1)));
						}
					}
				}
			}
		}
		catch (Exception ex)
		{
			DiagnosticLog.Write("[pet] failed to load " + text + ": " + ex.Message);
		}
		if (dictionary.Count == 0)
		{
			PetSeed[] starterPets = StarterPets;
			foreach (PetSeed petSeed in starterPets)
			{
				dictionary[petSeed.Id] = petSeed;
			}
			DiagnosticLog.Write("[pet] Pet.json unavailable; using the eight built-in pets only");
		}
		return dictionary;
	}

	private IReadOnlyDictionary<int, PetRelation> LoadPetRelations(string configRoot)
	{
		Dictionary<int, PetRelation> dictionary = new Dictionary<int, PetRelation>();
		string text = Path.Combine(configRoot, "Pet.json");
		try
		{
			JsonObject jsonObject = Config.Server("Pet");
			if (jsonObject != null)
			{
				foreach (KeyValuePair<string, JsonNode> item in jsonObject)
				{
					if (item.Value is JsonObject obj)
					{
						int result = ReadInt(obj, "id", 0);
						if ((result > 0 || int.TryParse(item.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out result)) && result > 0)
						{
							dictionary[result] = new PetRelation(result, ReadInt(obj, "type", -1), ReadInt(obj, "switchId", -1), ReadInt(obj, "hetiId", -1), ReadInt(obj, "roost", -1), ReadString(obj, "name", string.Empty), ReadInt(obj, "resourceId", -1), ReadInt(obj, "resource_male", -1), ReadInt(obj, "resource_female", -1));
						}
					}
				}
			}
		}
		catch (Exception ex)
		{
			DiagnosticLog.Write("[pet] failed to load relation catalog " + text + ": " + ex.Message);
		}
		DiagnosticLog.Write($"[pet] loaded {dictionary.Count} form relations");
		return dictionary;
	}

	private static int[] ParsePetSkillIds(string text)
	{
		if (string.IsNullOrWhiteSpace(text))
		{
			return Array.Empty<int>();
		}
		return (from value in text.Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0 into id
			where id > 0
			select id).Distinct().ToArray();
	}

	private static int ParseDelimitedIntMaximum(JsonObject value, string key, int fallback)
	{
		int num = int.MinValue;
		string[] array = ReadString(value, key, string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		for (int i = 0; i < array.Length; i++)
		{
			if (int.TryParse(array[i], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
			{
				num = Math.Max(num, result);
			}
		}
		if (num != int.MinValue)
		{
			return num;
		}
		return fallback;
	}

	private void AddOwnedPetName(JsonObject pet, ISet<string> names)
	{
		int key = ReadInt(pet, "id", 0);
		if (petDefinitions.TryGetValue(key, out PetSeed value))
		{
			names.Add(value.Name);
		}
	}

	internal void NormalizePetMountState()
	{
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		info["bag"] = jsonObject;
		JsonObject source = (JsonObject)(jsonObject["pet"] = jsonObject["pet"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject2 = info["p1"]?["equipments"]?["pet"]?.AsObject();
		KeyValuePair<string, JsonNode>[] array = source.ToArray();
		foreach (KeyValuePair<string, JsonNode> keyValuePair in array)
		{
			if (keyValuePair.Value is JsonObject pet)
			{
				NormalizePetMountFields(pet, active: false);
			}
		}
		if (jsonObject2 != null)
		{
			NormalizePetMountFields(jsonObject2, active: true);
		}
	}

	internal void NormalizePetMountFields(JsonObject pet, bool active)
	{
		foreach (string field in new[] { "physical", "bone", "capacity" })
		{
			string keyName = field + "Progress";
			EnsureObjectOn(pet, keyName);
			var progress = pet[keyName].AsObject();
			Ensure(progress, "level", 0);
			Ensure(progress, "exp", 0);
			if (ReadInt(pet, field, 0) <= ReadInt(progress, "level", 0))
				pet[field] = 1 + ReadInt(progress, "level", 0);
		}
		int key = ReadInt(pet, "id", 0);
		RecalculatePetFightPower(pet);
		if (!petRelations.TryGetValue(key, out PetRelation value))
		{
			return;
		}
		Ensure(pet, "_isHeTi", false);
		Ensure(pet, "isInHeti", false);
		if (active)
		{
			pet["fightStatus"] = 0;
			pet["_isHeTi"] = false;
			pet["isInHeti"] = false;
		}
		else
		{
			pet["fightStatus"] = -1;
			pet["isInHeti"] = false;
			pet["_isHeTi"] = false;
		}
	}

	private static bool ReadBool(JsonObject obj, string key, bool fallback)
	{
		JsonNode jsonNode = obj[key];
		if (jsonNode == null)
		{
			return fallback;
		}
		try
		{
			return jsonNode.GetValue<bool>();
		}
		catch
		{
			return ReadInt(obj, key, fallback ? 1 : 0) != 0;
		}
	}

	internal void MergePetDefaults(JsonObject pet, PetSeed seed, string entityId, int fightStatus)
	{
		Ensure(pet, "id", seed.Id);
		Ensure(pet, "charId", seed.Id);
		Ensure(pet, "entityId", entityId);
		Ensure(pet, "type", 1);
		Ensure(pet, "part", "pet");
		Ensure(pet, "name", seed.Name);
		Ensure(pet, "nickName", "");
		if (IsPlaceholderName(ReadString(pet, "name", string.Empty)))
		{
			pet["name"] = seed.Name;
		}
		if (IsPlaceholderName(ReadString(pet, "nickName", string.Empty)))
		{
			pet["nickName"] = "";
		}
		Ensure(pet, "userName", "Local Player");
		Ensure(pet, "level", 30);
		Ensure(pet, "petEXP", 0);
		Ensure(pet, "quality", seed.Quality);
		Ensure(pet, "hp", seed.HpMax);
		Ensure(pet, "hpMax", seed.HpMax);
		Ensure(pet, "mp", 1000);
		Ensure(pet, "mpMax", 1000);
		Ensure(pet, "atk", seed.Atk);
		Ensure(pet, "phyDef", seed.PhyDef);
		Ensure(pet, "magRes", seed.PhyDef);
		Ensure(pet, "reHP", seed.ReHp);
		Ensure(pet, "reMP", 0);
		Ensure(pet, "hit", 0);
		Ensure(pet, "dodge", 0);
		Ensure(pet, "critical", 0);
		Ensure(pet, "toughness", 0);
		Ensure(pet, "guardian", 0);
		Ensure(pet, "lucky", 0);
		Ensure(pet, "hpQualification", seed.HpQualification);
		Ensure(pet, "reHpQualification", seed.ReHpQualification);
		Ensure(pet, "atkQualification", seed.AtkQualification);
		Ensure(pet, "defQualification", seed.DefQualification);
		Ensure(pet, "physical", seed.TrainMax);
		Ensure(pet, "bone", seed.TrainMax);
		Ensure(pet, "capacity", seed.TrainMax);
		EnsureObjectOn(pet, "physicalProgress");
		EnsureObjectOn(pet, "boneProgress");
		EnsureObjectOn(pet, "capacityProgress");
		Ensure(pet, "sex", 1);
		Ensure(pet, "roost", 2);
		Ensure(pet, "grow", seed.Grow);
		Ensure(pet, "character", 13);
		Ensure(pet, "switchAble", 0);
		Ensure(pet, "isInHeti", false);
		Ensure(pet, "_isHeTi", false);
		Ensure(pet, "facadeId", -1);
		Ensure(pet, "showFace", 1);
		EnsureObjectOn(pet, "facades");
		EnsureObjectOn(pet, "equipments");
		EnsureObjectOn(pet, "petPerks");
		EnsureObjectOn(pet, "skill");
		JsonObject jsonObject = pet["skill"].AsObject();
		EnsureObjectOn(jsonObject, "pet");
		EnsureObjectOn(jsonObject, "horse");
		EnsureObjectOn(jsonObject, "passivity");
		JsonObject jsonObject2 = jsonObject["pet"].AsObject();
		int[] skills = seed.Skills;
		for (int i = 0; i < skills.Length; i++)
		{
			int num = skills[i];
			if (jsonObject2[num.ToString()] == null)
			{
				jsonObject2[num.ToString()] = 10;
			}
		}
		EnsureObjectOn(pet, "aoyiSkill");
		JsonObject obj = pet["aoyiSkill"].AsObject();
		EnsureObjectOn(obj, "pet");
		EnsureObjectOn(obj, "horse");
		pet["fightStatus"] = fightStatus;
		RecalculatePetFightPower(pet);
	}

	private static bool IsPlaceholderName(string value)
	{
		if (value.Length > 0)
		{
			return value.All((char character) => character == '?');
		}
		return false;
	}

	internal void RecalculatePetFightPower(JsonObject pet)
	{
		Pets.ApplyPetLevelGrowth(pet);
		var previous = pet["localPerkBonus"] as JsonObject;
		var bonus = new JsonObject();
		if (pet["skill"]?["passivity"] is JsonObject learned)
		{
			var table = FeatureTable("PetPerks");
			foreach (var pair in learned)
			{
				if (table[pair.Key + "_" + pair.Value] is not JsonObject row) continue;
				string field = ReadString(row, "attributeT1", "");
				if (field.Length == 0) continue;
				bonus[field] = (int)Math.Floor(ReadDouble(row,"attributeV1",0) +
					ReadDouble(row,"boneValue",0) * ReadInt(pet,"bone",0));
			}
		}
		foreach (string key in PetPowerAttributes)
		{
			int added = ReadInt(bonus,key,0);
			int delta = added - ReadInt(previous,key,0);
			if (delta != 0) pet[key] = ReadInt(pet,key,0) + delta;
			if (key=="hpMax" && delta!=0)
				pet["hp"] = Math.Clamp(ReadInt(pet,"hp",0)+delta,0,ReadInt(pet,key,0));
		}
		pet["localPerkBonus"] = bonus;
		pet["petPerks"] = bonus.DeepClone();
		pet["fightPower"] = PetAttributePower(pet);
	}

	// Pet MP is a placeholder and does not appear on the pet panel.
	internal static readonly string[] PetPowerAttributes =
		{ "hpMax", "atk", "phyDef", "reHP", "critical", "hit", "dodge", "guardian", "lucky", "toughness" };

	internal int PetAttributePower(JsonObject pet)
	{
		double total = 0;
		foreach (string key in PetPowerAttributes)
		{
			// Passive bonuses have already been merged into the pet above.
			double value = ReadDouble(pet, key, 0);
			if (pet["equipments"] is JsonObject slots)
			{
				foreach (var slot in slots)
				{
					if (slot.Value is not JsonObject equipment) continue;
					value += slot.Key=="petElf" ? ReadDouble(equipment,key,0) : GetEquipmentAttributeTotal(equipment,key);
					if (slot.Key == "petElf" && equipment["petElfAtt"]?["special"] is JsonObject special)
						value += ReadDouble(special, key, 0);
				}
			}
			total += value * AttributePowerWeight(key);
		}
		return ClampPowerToInt(total);
	}

	internal double AttributePowerWeight(string key)
	{
		RolePowerWeightFallback.TryGetValue(key, out double fallback);
		return Math.Max(0, powerAttributeCatalog.GetWeight(1, key, fallback));
	}

	internal JsonObject CreateLocalPet(PetSeed seed, string entityId, int fightStatus)
	{
		JsonObject jsonObject = new JsonObject();
		int[] skills = seed.Skills;
		foreach (int num in skills)
		{
			jsonObject[num.ToString()] = 10;
		}
		var pet = new JsonObject
		{
			["id"] = seed.Id,
			["charId"] = seed.Id,
			["entityId"] = entityId,
			["type"] = 1,
			["part"] = "pet",
			["name"] = seed.Name,
			["nickName"] = "",
			["userName"] = "Local Player",
			["level"] = 30,
			["petEXP"] = 0,
			["quality"] = seed.Quality,
			["fightStatus"] = fightStatus,
			["hp"] = seed.HpMax,
			["hpMax"] = seed.HpMax,
			["mp"] = 1000,
			["mpMax"] = 1000,
			["atk"] = seed.Atk,
			["phyDef"] = seed.PhyDef,
			["magRes"] = seed.PhyDef,
			["reHP"] = seed.ReHp,
			["reMP"] = 0,
			["hit"] = 0,
			["dodge"] = 0,
			["critical"] = 0,
			["toughness"] = 0,
			["guardian"] = 0,
			["lucky"] = 0,
			["hpQualification"] = seed.HpQualification,
			["reHpQualification"] = seed.ReHpQualification,
			["atkQualification"] = seed.AtkQualification,
			["defQualification"] = seed.DefQualification,
			["physical"] = seed.TrainMax,
			["bone"] = seed.TrainMax,
			["capacity"] = seed.TrainMax,
			["physicalProgress"] = new JsonObject
			{
				["exp"] = 0,
				["level"] = 0
			},
			["boneProgress"] = new JsonObject
			{
				["exp"] = 0,
				["level"] = 0
			},
			["capacityProgress"] = new JsonObject
			{
				["exp"] = 0,
				["level"] = 0
			},
			["sex"] = 1,
			["roost"] = 2,
			["grow"] = seed.Grow,
			["character"] = 13,
			["switchAble"] = 0,
			["isInHeti"] = false,
			["_isHeTi"] = false,
			["facadeId"] = -1,
			["showFace"] = 1,
			["facades"] = new JsonObject(),
			["equipments"] = new JsonObject(),
			["petPerks"] = new JsonObject(),
			["skill"] = new JsonObject
			{
				["pet"] = jsonObject,
				["horse"] = new JsonObject(),
				["passivity"] = new JsonObject()
			},
			["aoyiSkill"] = new JsonObject
			{
				["pet"] = new JsonObject(),
				["horse"] = new JsonObject()
			}
		};
		RecalculatePetFightPower(pet);
		return pet;
	}

	private void Ensure(string key, JsonNode value)
	{
		if (info[key] == null)
		{
			info[key] = value;
		}
	}

	private void EnsureObject(string key, JsonObject? fallback = null)
	{
		if (info[key] == null || !(info[key] is JsonObject))
		{
			info[key] = fallback ?? new JsonObject();
		}
	}

	private void EnsureArray(string key)
	{
		if (info[key] == null || !(info[key] is JsonArray))
		{
			info[key] = new JsonArray();
		}
	}

	private static void Ensure(JsonObject obj, string key, JsonNode value)
	{
		if (obj[key] == null)
		{
			obj[key] = value;
		}
	}

	internal static void EnsureObjectOn(JsonObject obj, string key)
	{
		if (obj[key] == null || !(obj[key] is JsonObject))
		{
			obj[key] = new JsonObject();
		}
	}

	private static void EnsureArrayOn(JsonObject obj, string key)
	{
		if (obj[key] == null || !(obj[key] is JsonArray))
		{
			obj[key] = new JsonArray();
		}
	}

	private static void RemoveNumericKeysOutsideRange(JsonObject obj, int minimum, int maximum)
	{
		string[] array = obj.Select((KeyValuePair<string, JsonNode> pair) => pair.Key).ToArray();
		foreach (string text in array)
		{
			if (!int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) || result < minimum || result > maximum)
			{
				obj.Remove(text);
			}
		}
	}

	internal static JsonObject CreateBag()
	{
		return RecordHandlerContract.NewBag(CreateBagBeforeLocalBagCapacity());
	}

	private static JsonObject CreateHaloState()
	{
		return new JsonObject
		{
			["body"] = -1,
			["haloMoney"] = 0,
			["haloRewardCnt"] = 0,
			["bag"] = new JsonObject()
		};
	}

	private static JsonObject CreateFormationState() => new JsonObject();

	internal static JsonObject CreateWingItem()
	{
		return new JsonObject
		{
			["id"] = 150010001,
			["resourceId"] = 6000,
			["entityId"] = "local_wing_150010001",
			["type"] = "wing",
			["part"] = "wing",
			["count"] = 1,
			["level"] = 1,
			["quality"] = 1,
			["originalWingId"] = 150010001,
			["wingFacade"] = 259010001,
			["wingSkillId"] = 9000101,
			["facades"] = new JsonObject { ["259010001"] = 1 },
			["inlayInfo"] = new JsonArray(),
			["hole"] = 3,
			["atk"] = 53,
			["hit"] = 105
		};
	}

	internal static void NormalizeWingItem(JsonObject wing)
	{
		int num = ReadInt(wing, "id", 150010001);
		wing["id"] = num;
		if (wing["resourceId"] == null)
		{
			wing["resourceId"] = ((num == 150010001) ? 6000 : 0);
		}
		if (wing["entityId"] == null)
		{
			wing["entityId"] = $"local_wing_{num}";
		}
		if (wing["type"] == null)
		{
			wing["type"] = "wing";
		}
		if (wing["part"] == null)
		{
			wing["part"] = "wing";
		}
		if (wing["count"] == null)
		{
			wing["count"] = 1;
		}
		if (wing["level"] == null)
		{
			wing["level"] = 1;
		}
		if (wing["quality"] == null)
		{
			wing["quality"] = 1;
		}
		if (wing["originalWingId"] == null)
		{
			wing["originalWingId"] = num;
		}
		if (wing["wingSkillId"] == null)
		{
			wing["wingSkillId"] = 0;
		}
		if (!(wing["inlayInfo"] is JsonArray))
		{
			wing["inlayInfo"] = new JsonArray();
		}
		int face = ReadInt(wing, "face", ReadInt(wing, "wingFacade", 0));
		wing["face"] = face;
		if (wing["wingFacade"] == null)
		{
			wing["wingFacade"] = face;
		}
		JsonObject jsonObject = (JsonObject)(wing["facades"] = wing["facades"]?.AsObject() ?? new JsonObject());
		if (face > 0)
		{
			JsonObject jsonObject2 = jsonObject;
			string propertyName = face.ToString(CultureInfo.InvariantCulture);
			if (jsonObject2[propertyName] == null)
			{
				JsonNode jsonNode2 = (jsonObject2[propertyName] = 1);
			}
		}
		JsonArray jsonArray = (JsonArray)(wing["faceList"] = wing["faceList"]?.AsArray() ?? new JsonArray());
		if (face > 0 && !jsonArray.Any((JsonNode node) => ReadNodeInt(node, 0) == face))
		{
			jsonArray.Add(face);
		}
		if (!(wing["featherInfo"] is JsonArray))
		{
			wing["featherInfo"] = wing["inlayInfo"].DeepClone();
		}
		if (wing["status"] == null)
		{
			wing["status"] = 0;
		}
	}

	private void NormalizeFeatureData()
	{
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		info["bag"] = jsonObject;
		JsonObject source = (JsonObject)(jsonObject["wing"] = jsonObject["wing"]?.AsObject() ?? new JsonObject());
		KeyValuePair<string, JsonNode>[] array = source.ToArray();
		foreach (KeyValuePair<string, JsonNode> keyValuePair in array)
		{
			if (keyValuePair.Value is JsonObject wing)
			{
				NormalizeWingItem(wing);
			}
		}
		jsonObject["formationFlag"] ??= new JsonObject();
		info["formation"] ??= CreateFormationState();
		info["halo"] ??= CreateHaloState();
		info["halo"]["bag"] ??= new JsonObject();
		RefreshHalos();
	}

	internal void NormalizeInfoBeforeLocalBagCapacity(JsonObject recordInfo)
	{
		Ensure("uid", recordInfo["uid"]?.DeepClone() ?? ((JsonNode)100));
		Ensure("name", recordInfo["name"]?.DeepClone() ?? ((JsonNode?)"本地玩家"));
		Ensure("sceneId", 1);
		Ensure("serverTime", DateTimeOffset.UtcNow.ToUnixTimeMilliseconds());
		Ensure("gmLevel", 0);
		Ensure("newPlayerStartTime", 0);
		Ensure("newRank", 0);
		Ensure("dungeon", new JsonArray());
		Ensure("energyOfflineDay", 0);
		Ensure("masterUid", 0);
		Ensure("teacherMoneyReward", 0);
		Ensure("power", 0);
		Ensure("ticket", ReadInt(recordInfo, "ticket", 0));
		Ensure("pointTicket", ReadInt(recordInfo, "ticket", 0));
		Ensure("yuanbao", ReadInt(recordInfo, "yuanbao", 0));
		Ensure("jingshu", ReadInt(recordInfo, "jingshu", 0));
		Ensure("spirit", ReadInt(recordInfo, "jingshu", 0));
		Ensure("baoquan", ReadInt(recordInfo, "baoquan", 0));
		EnsureObject("matchTown");
		EnsureObject("socialSetting");
		EnsureObject("clientStore");
		string[] array;
		if (info["clientStore"] is JsonObject jsonObject2)
		{
			array = (from pair in jsonObject2
				select pair.Key into key
				where key.StartsWith("null-", StringComparison.OrdinalIgnoreCase)
				select key).ToArray();
			foreach (string propertyName in array)
			{
				jsonObject2.Remove(propertyName);
			}
		}
		EnsureObject("activityOther");
		EnsureObject("compose", new JsonObject
		{
			["exp"] = 0,
			["level"] = 1
		});
		EnsureObject("stove", new JsonObject
		{
			["fire"] = 0,
			["level"] = 0,
			["id"] = 0
		});
		EnsureObject("landingReward");
		EnsureObject("landingRewardOther");
		EnsureObject("landingRewardOtherUser");
		EnsureObject("calendarSignIn");
		EnsureObject("nationalSignIn");
		EnsureObject("double11LandingReward");
		EnsureObject("vip", new JsonObject
		{
			["level"] = 0,
			["exp"] = 0
		});
		EnsureArray("buffs");
		EnsureObject("dailyTaskSpecial");
		EnsureObject("monthCard");
		EnsureObject("cloudLadder");
		EnsureObject("relicTreasure");
		EnsureObject("halo", CreateHaloState());
		EnsureObject("formation", CreateFormationState());
		EnsureObject("task", new JsonObject { ["quest"] = new JsonArray() });
		EnsureObject("roleLoadouts");
		EnsureObject("bag", CreateBag());
		JsonObject jsonObject3 = info["bag"].AsObject();
		JsonObject jsonObject4 = CreateBag();
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject4)
		{
			if (jsonObject3[item2.Key] == null)
			{
				jsonObject3[item2.Key] = item2.Value?.DeepClone();
			}
		}
		array = BagCapacityKeys;
		foreach (string propertyName2 in array)
		{
			jsonObject3[propertyName2] = jsonObject4[propertyName2].DeepClone();
		}
		if (jsonObject3["1"] is JsonObject source)
		{
			JsonObject jsonObject5 = (JsonObject)(jsonObject3["pet"] = jsonObject3["pet"]?.AsObject() ?? new JsonObject());
			KeyValuePair<string, JsonNode>[] array2 = source.ToArray();
			for (int num = 0; num < array2.Length; num++)
			{
				KeyValuePair<string, JsonNode> keyValuePair = array2[num];
				if (keyValuePair.Value != null && jsonObject5[keyValuePair.Key] == null)
				{
					jsonObject5[keyValuePair.Key] = keyValuePair.Value.DeepClone();
				}
			}
			jsonObject3.Remove("1");
		}
		JsonObject jsonObject6 = (JsonObject)(jsonObject3["item"] = jsonObject3["item"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject7 = info["task"].AsObject();
		if (jsonObject7["quest"] == null || !(jsonObject7["quest"] is JsonArray))
		{
			jsonObject7["quest"] = new JsonArray();
		}
		Quests.SyncQuestAlias();
		JsonObject obj2 = info["halo"].AsObject();
		Ensure(obj2, "body", -1);
		Ensure(obj2, "haloMoney", 0);
		Ensure(obj2, "haloRewardCnt", 0);
		EnsureObjectOn(obj2, "bag");
		NormalizeFeatureData();
		JsonObject jsonObject8 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = jsonObject8;
		Ensure(jsonObject8, "charId", 2001);
		Ensure(jsonObject8, "userId", info["uid"]?.DeepClone() ?? ((JsonNode)100));
		Ensure(jsonObject8, "level", 1);
		Ensure(jsonObject8, "name", info["name"]?.DeepClone() ?? ((JsonNode?)"本地玩家"));
		Ensure(jsonObject8, "hp", 250000);
		Ensure(jsonObject8, "hpMax", 250000);
		Ensure(jsonObject8, "mp", 1000);
		Ensure(jsonObject8, "mpMax", 1000);
		Ensure(jsonObject8, "exp", 0);
		Ensure(jsonObject8, "expMax", 1000);
		Ensure(jsonObject8, "atk", 523);
		Ensure(jsonObject8, "phyDef", 20);
		Ensure(jsonObject8, "magRes", 20);
		Ensure(jsonObject8, "reHP", 0);
		Ensure(jsonObject8, "reMP", 1000);
		Ensure(jsonObject8, "baoquan", ReadInt(recordInfo, "baoquan", 0));
		Ensure(jsonObject8, "campId", 1);
		Ensure(jsonObject8, "ps", 1);
		Ensure(jsonObject8, "protectPoint", -1);
		Ensure(jsonObject8, "walkSpeed", 80);
		Ensure(jsonObject8, "showWing", 1);
		Ensure(jsonObject8, "showHalo", 1);
		Ensure(jsonObject8, "wingSkill", 9000101);
		Ensure(jsonObject8, "haloId", ReadInt(info["halo"]?.AsObject(), "body", 230010001));
		Ensure(jsonObject8, "haloFacadeId", 231010001);
		jsonObject8["pointTicket"] = ReadInt(recordInfo, "ticket", 0);
		jsonObject8["yuanbao"] = ReadInt(recordInfo, "yuanbao", 0);
		jsonObject8["spirit"] = recordInfo["jingshu"]?.DeepClone() ?? JsonValue.Create(0);
		EnsureObjectOn(jsonObject8, "equipments");
		EnsureObjectOn(jsonObject8, "skill");
		EnsureObjectOn(jsonObject8, "keyboard");
		EnsureObjectOn(jsonObject8, "heart");
		EnsureObjectOn(jsonObject8, "medical");
		RemoveNumericKeysOutsideRange(jsonObject8["heart"].AsObject(), 10001, 10006);
		Ensure(jsonObject8, "type", 0);
		EnsureArrayOn(jsonObject8, "hpLoseDict");
		EnsureObjectOn(jsonObject8, "hurtSkills");
		EnsureObjectOn(jsonObject8, "halo");
		JsonObject obj3 = jsonObject8["halo"].AsObject();
		Ensure(obj3, "body", -1);
		EnsureObjectOn(obj3, "bag");
		int num2 = 2001;
		try
		{
			num2 = jsonObject8["roleBaseId"]?.GetValue<int>() ?? jsonObject8["charId"]?.GetValue<int>() ?? 2001;
		}
		catch
		{
		}
		if (num2 > 2008)
		{
			num2 = 2001 + Math.Clamp(num2 / 10 - 200, 0, RoleSkills.Length - 1);
		}
		num2 = Math.Clamp(num2, 2001, 2008);
		jsonObject8["roleBaseId"] = num2;
		if (!StoryPrototype.IsStory(this))
		{
			ApplyRoleLoadout(jsonObject8, num2);
		}
		NormalizeRoleExperience(jsonObject8);
		NormalizePetMountState();
		FairyContract.NormalizeFairyState(this);
		CleanTitles();
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalBagCapacity()
	{
		return EquipmentContract.Entry(this);
	}

	private static JsonObject CreateBagBeforeLocalBagCapacity()
	{
		return new JsonObject
		{
			["equip"] = new JsonObject(),
			["fashion"] = new JsonObject(),
			["item"] = new JsonObject(),
			["title"] = new JsonObject(),
			["magicWeapon"] = new JsonObject(),
			["card"] = new JsonObject(),
			["cardItem"] = new JsonObject(),
			["feather"] = new JsonObject(),
			["wing"] = new JsonObject(),
			["fairy"] = new JsonObject(),
			["warehouseItem"] = new JsonObject(),
			["superWareHouseItem"] = new JsonObject(),
			["rune"] = new JsonObject(),
			["formationFlag"] = new JsonObject(),
			["petElf"] = new JsonObject(),
			["petBtlTianFu"] = new JsonObject(),
			["petBtlFuLu"] = new JsonObject(),
			["weaponSpirit"] = new JsonObject(),
			["emoji"] = new JsonObject(),
			["pet"] = new JsonObject(),
			["equipBagMax"] = 500,
			["fashionBagMax"] = 500,
			["itemBagMax"] = 500,
			["consumablesBagMax"] = 500,
			["featherBagMax"] = 24,
			["itemWarehouseMax"] = 250,
			["consumablesWarehouseMax"] = 250,
			["superWareHouseItemBagMax"] = 25,
			["superWareHouseConsumablesBagMax"] = 25,
			["runeBagMax"] = 96,
			["formationFlagBagMax"] = 120,
			["petElfBagMax"] = 20
		};
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalCyclicTrial()
	{
		return RecordHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalDailyFour()
	{
		return RebirthTowerHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalHoliday()
	{
		return DailyFourHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalStarMaze()
	{
		return HolidayHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalMaxCollection()
	{
		return RecordHandlerContract.Entry(this);
	}
}
