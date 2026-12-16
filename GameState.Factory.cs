using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject HandleLocalEntityRoute(string route, JsonObject payload)
	{
		if (route.StartsWith("scene.petHandler.", StringComparison.Ordinal))
		{
			if (route.EndsWith("save", StringComparison.OrdinalIgnoreCase) || route.EndsWith("update", StringComparison.OrdinalIgnoreCase))
			{
				Save();
			}
			return new JsonObject
			{
				["code"] = 200,
				["pet"] = info["p1"]?["equipments"]?["pet"]?.DeepClone()
			};
		}
		if (route.StartsWith("scene.activityHandler.", StringComparison.Ordinal) || route.StartsWith("scene.dungeonHandler.", StringComparison.Ordinal))
		{
			return new JsonObject
			{
				["code"] = 200,
				["open"] = false,
				["enabled"] = false,
				["list"] = new JsonArray(),
				["rewards"] = new JsonArray()
			};
		}
		return new JsonObject { ["code"] = 200 };
	}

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
		RecordHandlerContract.Save(this);
	}

	private static JsonObject CreateUser()
	{
		return new JsonObject
		{
			["status"] = 1,
			["uid"] = 100,
			["name"] = "本地玩家",
			["ticket"] = 0,
			["yuanbao"] = 999999,
			["jingshu"] = 999999,
			["baoquan"] = 1000000,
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
			user["ticket"] = 1000000;
		}
		if (user["yuanbao"] == null)
		{
			user["yuanbao"] = 1000000;
		}
		if (user["jingshu"] == null)
		{
			user["jingshu"] = 1000000;
		}
		if (user["baoquan"] == null)
		{
			user["baoquan"] = 1000000;
		}
		ExtraRecords.FinishRecords(this);
	}
	private void NormalizeInfo(JsonObject user)
	{
		RecordHandlerContract.NormalizeInfo(this, user);
	}

	private static void ApplyRoleLoadout(JsonObject p1, int charId)
	{
		SkillLifecycle.LoadRole(p1, charId);
	}

	private static void ApplyJobLoadout(JsonObject p1, int baseCharId, int jobId)
	{
		SkillLifecycle.RestoreLoadout(p1, baseCharId, jobId);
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

	private static int GetJobIndex(int jobId)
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

	private static void EnsureStarterEquipment(JsonObject info, JsonObject p1, int baseCharId)
	{
		if (StoryPrototype.IsStoryInfo(info))
		{
			return;
		}
		int num = Math.Clamp(baseCharId - 2000, 1, 8);
		JsonObject jsonObject = (JsonObject)(p1["equipments"] = p1["equipments"]?.AsObject() ?? new JsonObject());
		if (ReadInt(p1, "starterEquipmentRole", 0) == baseCharId)
		{
			return;
		}
		int[] array = new int[3]
		{
			110200000 + num * 1000 + 1,
			110200000 + num * 1000 + 2,
			110200000 + num * 1000 + 3
		};
		string[] array2 = new string[3] { "armor", "helmet", "weapon" };
		for (int i = 0; i < array2.Length; i++)
		{
			string text = array2[i];
			int num2 = ReadInt(jsonObject[text]?.AsObject(), "id", 0);
			if (num2 <= 0 || IsStarterEquipment(num2))
			{
				jsonObject[text] = CreateBagItem(array[i], $"local_role_{num}_{text}", "equipment", text);
			}
		}
		if (jsonObject["amulet"] == null)
		{
			jsonObject["amulet"] = CreateMagicWeapon(130010001, "local_magicweapon_130010001", 0);
		}
		JsonObject jsonObject2 = (JsonObject)(info["bag"] = info["bag"]?.AsObject() ?? CreateBag());
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			if (!(item.Value is JsonObject obj))
			{
				continue;
			}
			string text2 = ReadString(obj, "entityId", string.Empty);
			if (!string.IsNullOrWhiteSpace(text2))
			{
				string[] array3 = new string[2] { "equip", "magicWeapon" };
				foreach (string propertyName in array3)
				{
					jsonObject2[propertyName]?.AsObject().Remove(text2);
				}
			}
		}
		p1["starterEquipmentRole"] = baseCharId;
	}

	private static bool IsStarterEquipment(int id)
	{
		if (id < 110201001 || id > 110208003)
		{
			return false;
		}
		int num = id % 1000;
		if (num >= 1)
		{
			return num <= 3;
		}
		return false;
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

	private static (IReadOnlyDictionary<int, PetSeed> Definitions, IReadOnlyList<PetSeed> WarehouseSeeds) LoadPetCatalog(string configRoot)
	{
		Dictionary<int, PetSeed> dictionary = new Dictionary<int, PetSeed>();
		string text = Path.Combine(configRoot, "Pet.json");
		try
		{
			JsonObject jsonObject = JsonNode.Parse(ConfigFiles.ReadAllText(text))?.AsObject();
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
		PetSeed[] array = (from @group in dictionary.Values.GroupBy((PetSeed seed) => seed.Name, StringComparer.Ordinal)
			select @group.OrderBy((PetSeed seed) => seed.Id).First() into seed
			orderby seed.Id
			select seed).ToArray();
		DiagnosticLog.Write($"[pet] loaded {dictionary.Count} pet forms across {array.Length} named pets");
		return (Definitions: dictionary, WarehouseSeeds: array);
	}

	private static IReadOnlyDictionary<int, PetRelation> LoadPetRelations(string configRoot)
	{
		Dictionary<int, PetRelation> dictionary = new Dictionary<int, PetRelation>();
		string text = Path.Combine(configRoot, "Pet.json");
		try
		{
			JsonObject jsonObject = JsonNode.Parse(ConfigFiles.ReadAllText(text))?.AsObject();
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

	private void AddStarterPets(JsonObject info, JsonObject p1)
	{
		if (StoryPrototype.IsStory(this))
		{
			return;
		}
		JsonObject jsonObject = (JsonObject)(info["bag"] = info["bag"]?.AsObject() ?? CreateBag());
		JsonObject jsonObject2 = (JsonObject)(jsonObject["pet"] = jsonObject["pet"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject3 = (JsonObject)(p1["equipments"] = p1["equipments"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject4 = jsonObject3["pet"]?.AsObject();
		int num = ReadInt(jsonObject4, "id", StarterPets[0].Id);
		if (!petDefinitions.TryGetValue(num, out PetSeed value))
		{
			value = StarterPets[0];
			num = value.Id;
		}
		string text = ReadString(jsonObject4, "entityId", $"local_pet_{num}");
		if (jsonObject4 == null)
		{
			jsonObject4 = CreateLocalPet(value, text, 1);
		}
		JsonObject jsonObject5 = jsonObject4;
		MergePetDefaults(jsonObject5, value, text, 1);
		jsonObject3["pet"] = jsonObject5;
		jsonObject2.Remove(text);
		PetSeed[] starterPets = StarterPets;
		foreach (PetSeed petSeed in starterPets)
		{
			if (petSeed.Id != num)
			{
				string text2 = $"local_pet_{petSeed.Id}";
				JsonObject jsonObject6 = jsonObject2[text2]?.AsObject() ?? CreateLocalPet(petSeed, text2, -1);
				MergePetDefaults(jsonObject6, petSeed, text2, -1);
				jsonObject2[text2] = jsonObject6;
			}
		}
		HashSet<string> hashSet = StarterPets.Select((PetSeed seed) => seed.Name).ToHashSet(StringComparer.Ordinal);
		if (petWarehouseSeeds.Count > hashSet.Count && ReadInt(info, "localPetWarehouseSeeded", 0) == 0)
		{
			HashSet<string> hashSet2 = new HashSet<string>(StringComparer.Ordinal);
			AddOwnedPetName(jsonObject5, hashSet2);
			foreach (JsonObject item in jsonObject2.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>())
			{
				AddOwnedPetName(item, hashSet2);
			}
			int num2 = 0;
			foreach (PetSeed petWarehouseSeed in petWarehouseSeeds)
			{
				if (!hashSet.Contains(petWarehouseSeed.Name) && !hashSet2.Contains(petWarehouseSeed.Name))
				{
					string text3 = $"local_pet_{petWarehouseSeed.Id}";
					if (jsonObject2[text3] != null)
					{
						text3 = $"{text3}_{Guid.NewGuid():N}";
					}
					jsonObject2[text3] = CreateLocalPet(petWarehouseSeed, text3, -1);
					hashSet2.Add(petWarehouseSeed.Name);
					num2++;
				}
			}
			info["localPetWarehouseSeeded"] = 1;
			DiagnosticLog.Write($"[pet] seeded {num2} approved pets into bag.pet; active={num}");
		}
		EnsureStarterPetEquipment(info);
	}

	private void AddOwnedPetName(JsonObject pet, ISet<string> names)
	{
		int key = ReadInt(pet, "id", 0);
		if (petDefinitions.TryGetValue(key, out PetSeed value))
		{
			names.Add(value.Name);
		}
	}

	private void NormalizePetMountState()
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

	private void NormalizePetMountFields(JsonObject pet, bool active)
	{
		int key = ReadInt(pet, "id", 0);
		if (!petRelations.TryGetValue(key, out PetRelation value))
		{
			return;
		}
		Ensure(pet, "_isHeTi", false);
		Ensure(pet, "isInHeti", false);
		if (active)
		{
			pet["fightStatus"] = 1;
			if (ReadInt(pet, "switchAble", 0) == 0 && HasPetFormTarget(value))
			{
				pet["switchAble"] = 1;
			}
			if (ReadBool(pet, "_isHeTi", fallback: false))
			{
				pet["isInHeti"] = true;
			}
		}
		else
		{
			pet["fightStatus"] = -1;
			pet["isInHeti"] = false;
			pet["_isHeTi"] = false;
		}
	}

	private bool HasPetFormTarget(PetRelation relation)
	{
		if (relation.SwitchId <= 0 || !petRelations.ContainsKey(relation.SwitchId))
		{
			if (relation.HetiId > 0)
			{
				return petRelations.ContainsKey(relation.HetiId);
			}
			return false;
		}
		return true;
	}

	private static bool IsFusionForm(PetRelation relation)
	{
		if (relation.Type == 2)
		{
			return relation.HetiId > 0;
		}
		return false;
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

	private static void MergePetDefaults(JsonObject pet, PetSeed seed, string entityId, int fightStatus)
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

	private static void RecalculatePetFightPower(JsonObject pet)
	{
		int num = ReadInt(pet, "hpMax", 0) + ReadInt(pet, "atk", 0) * 20 + ReadInt(pet, "phyDef", 0) * 10;
		if (pet["equipments"] is JsonObject jsonObject)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (item.Value is JsonObject obj)
				{
					num += ReadInt(obj, "hpMax", 0) + ReadInt(obj, "atk", 0) * 20 + ReadInt(obj, "phyDef", 0) * 10;
				}
			}
		}
		pet["fightPower"] = num;
	}

	private static void EnsureStarterPetEquipment(JsonObject info)
	{
		JsonObject jsonObject = (JsonObject)(info["bag"] = info["bag"]?.AsObject() ?? CreateBag());
		JsonObject jsonObject2 = (JsonObject)(jsonObject["equip"] = jsonObject["equip"]?.AsObject() ?? new JsonObject());
		PetEquipmentSeed[] starterPetEquipment = StarterPetEquipment;
		foreach (PetEquipmentSeed seed in starterPetEquipment)
		{
			string text = $"local_petequip_{seed.Id}";
			if (HasPetEquipment(info, seed.Id))
			{
				jsonObject2.Remove(text);
			}
			else if (!(jsonObject2[text] is JsonObject) && !jsonObject2.Any((KeyValuePair<string, JsonNode> pair) => ReadInt(pair.Value?.AsObject(), "id", 0) == seed.Id) && !HasPetEquipment(info, seed.Id))
			{
				jsonObject2[text] = CreatePetEquipment(seed, text);
			}
		}
	}

	private static bool HasPetEquipment(JsonObject info, int id)
	{
		if ((info["p1"]?["equipments"]?["pet"]?.AsObject())?["equipments"] is JsonObject source && source.Any((KeyValuePair<string, JsonNode> pair) => ReadInt(pair.Value?.AsObject(), "id", 0) == id))
		{
			return true;
		}
		if (!(info["bag"]?["pet"] is JsonObject jsonObject))
		{
			return false;
		}
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			if (item.Value?["equipments"] is JsonObject source2 && source2.Any((KeyValuePair<string, JsonNode> equip) => ReadInt(equip.Value?.AsObject(), "id", 0) == id))
			{
				return true;
			}
		}
		return false;
	}

	private static JsonObject CreatePetEquipment(PetEquipmentSeed seed, string entityId)
	{
		return new JsonObject
		{
			["id"] = seed.Id,
			["entityId"] = entityId,
			["type"] = "equipment",
			["part"] = seed.Part,
			["index"] = 0,
			["count"] = 1,
			["name"] = seed.Name,
			["level"] = 1,
			["quality"] = 1,
			["hpMax"] = seed.HpMax,
			["mpMax"] = 0,
			["atk"] = seed.Atk,
			["phyDef"] = seed.PhyDef,
			["magRes"] = seed.PhyDef,
			["reHP"] = 0,
			["reMP"] = 0,
			["hit"] = seed.Hit,
			["dodge"] = 0,
			["critical"] = 0,
			["toughness"] = 0,
			["lucky"] = 0,
			["guardian"] = 0,
			["inlay"] = new JsonObject(),
			["gemHole"] = new JsonObject(),
			["recast"] = new JsonObject(),
			["recastSkill"] = new JsonObject(),
			["extract"] = new JsonObject(),
			["fightStatus"] = -1
		};
	}

	private static JsonObject CreateLocalPet(PetSeed seed, string entityId, int fightStatus)
	{
		JsonObject jsonObject = new JsonObject();
		int[] skills = seed.Skills;
		foreach (int num in skills)
		{
			jsonObject[num.ToString()] = 10;
		}
		return new JsonObject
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
			["fightPower"] = seed.HpMax + seed.Atk * 20 + seed.PhyDef * 10,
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

	private static void EnsureObjectOn(JsonObject obj, string key)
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

	private static JsonObject CreateFormationState()
	{
		return new JsonObject { ["1"] = new JsonObject
		{
			["101"] = CreateFormationFlag(220010501, "101", "local_formation_220010501_equipped"),
			["201"] = CreateFormationFlag(220010502, "201", "local_formation_220010502_equipped"),
			["301"] = CreateFormationFlag(220010503, "301", "local_formation_220010503_equipped"),
			["401"] = CreateFormationFlag(220010504, "401", "local_formation_220010504_equipped"),
			["501"] = CreateFormationFlag(220010505, "501", "local_formation_220010505_equipped"),
			["601"] = CreateFormationFlag(220010506, "601", "local_formation_220010506_equipped")
		} };
	}

	private static JsonObject CreateFormationFlag(int id, string part, string entityId)
	{
		return new JsonObject
		{
			["id"] = id,
			["resourceId"] = id,
			["entityId"] = entityId,
			["type"] = "formationFlag",
			["part"] = part,
			["count"] = 1,
			["quality"] = 2,
			["hpMax"] = ((part == "101") ? 248 : 0),
			["reHP"] = ((part == "101") ? 2 : 0),
			["dodge"] = ((part == "101") ? 50 : 0),
			["atk"] = ((part == "301") ? 25 : 0),
			["critical"] = ((part == "301") ? 50 : 0),
			["lucky"] = ((part == "301") ? 50 : 0),
			["phyDef"] = ((part == "401") ? 5 : 0),
			["toughness"] = ((part == "401") ? 50 : 0),
			["guardian"] = ((part == "401") ? 50 : 0),
			["mpMax"] = ((part == "201") ? 124 : 0),
			["reMP"] = ((part == "201") ? 1 : 0),
			["hit"] = ((part == "201") ? 50 : 0)
		};
	}

	private static JsonObject CreateWingItem()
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

	private static void NormalizeWingItem(JsonObject wing)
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

	private static JsonObject CreateHaloItem(int id)
	{
		return new JsonObject
		{
			["id"] = id,
			["resourceId"] = id,
			["entityId"] = $"local_halo_{id}",
			["type"] = "halo",
			["part"] = "halo",
			["count"] = 1,
			["level"] = 1,
			["quality"] = 3,
			["haloFacade"] = 231010001,
			["hpMax"] = 412,
			["reHP"] = 2,
			["hit"] = 83,
			["facades"] = new JsonObject { ["231010001"] = 1 },
			["train"] = new JsonObject()
		};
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
		JsonObject jsonObject2 = (JsonObject)(jsonObject["formationFlag"] = jsonObject["formationFlag"]?.AsObject() ?? new JsonObject());
		if (jsonObject2.Count == 0 && !StoryPrototype.IsStory(this))
		{
			string[] array2 = new string[6] { "101", "201", "301", "401", "501", "601" };
			foreach (string text in array2)
			{
				int.Parse(text[0].ToString(), CultureInfo.InvariantCulture);
				int num = text switch
				{
					"101" => 220010501, 
					"201" => 220010502, 
					"301" => 220010503, 
					"401" => 220010504, 
					"501" => 220010505, 
					_ => 220010506, 
				};
				jsonObject2[$"local_formation_{num}"] = CreateFormationFlag(num, text, $"local_formation_{num}");
			}
		}
		JsonObject jsonObject3 = info["formation"]?.AsObject() ?? CreateFormationState();
		info["formation"] = jsonObject3;
		if (jsonObject3.Count == 0 && !StoryPrototype.IsStory(this))
		{
			info["formation"] = CreateFormationState();
		}
		JsonObject jsonObject4 = info["halo"]?.AsObject() ?? CreateHaloState();
		info["halo"] = jsonObject4;
		JsonObject jsonObject5 = (JsonObject)(jsonObject4["bag"] = jsonObject4["bag"]?.AsObject() ?? new JsonObject());
		if (jsonObject5.Count == 0)
		{
			if (StoryPrototype.IsStory(this))
			{
				return;
			}
			jsonObject5["230010001"] = CreateHaloItem(230010001);
		}
		if (ReadInt(jsonObject4, "body", -1) <= 0)
		{
			jsonObject4["body"] = 230010001;
		}
		jsonObject4["haloRewardCnt"] = Math.Max(99, ReadInt(jsonObject4, "haloRewardCnt", 0));
		jsonObject4["haloMoney"] = Math.Max(999999, ReadInt(jsonObject4, "haloMoney", 0));
	}

}
