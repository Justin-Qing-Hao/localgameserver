using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;

internal sealed partial class PetModule
{
	internal static readonly IReadOnlyList<string> ElfAttributes = [ "hpMax", "atk", "phyDef", "reHP", "hit", "dodge", "critical", "toughness", "lucky", "guardian" ];

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return int.TryParse(S(n), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
	}

	private static JsonObject Failure(string message)
	{
		return new JsonObject
		{
			["code"] = 400,
			["message"] = message,
			["msg"] = message
		};
	}

	private static double Attribute(string encoded, int quality, int species)
	{
		string[] array = encoded.Split(';');
		if (!double.TryParse(array[0], NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return 0.0;
		}
		if (array.Length == 1)
		{
			return result;
		}
		string[] array2 = array[1].Split(',');
		if (array2.Length != 2 || !int.TryParse(array2[0], out var result2) || !int.TryParse(array2[1], out var result3))
		{
			throw new InvalidDataException("Unknown PetElfAtt condition");
		}
		return result2 switch
		{
			2 => (quality >= result3) ? result : 0.0,
			3 => (species == result3) ? result : 0.0,
			_ => throw new InvalidDataException("Unsupported PetElfAtt condition type"),
		};
	}

	private JsonObject PreparedElf(JsonObject item, JsonObject pet)
	{
		JsonObject prepared = (JsonObject)item.DeepClone();
		int id = N(item["id"]);
		JsonNode elfConfig = game.Config.Game("PetElf")[id.ToString(CultureInfo.InvariantCulture)];
		JsonNode petConfig = game.Config.Game("Pet")[N(pet["id"]).ToString(CultureInfo.InvariantCulture)];
		int quality = N(pet["quality"], N(petConfig?["quality"]));
		int species = N(petConfig?["wearELfType"], -1);
		JsonObject attributes = game.Config.Game("PetElfAtt");
		JsonNode baseRow = attributes[N(elfConfig["baseId"]).ToString(CultureInfo.InvariantCulture)];
		foreach (string propertyName in ElfAttributes)
		{
			double basis = Attribute(S(baseRow?[propertyName]), quality, species);
			prepared[propertyName] = basis==0 ? 0 : (int)(basis + N(item["level"])*N(baseRow?[propertyName+"Add"]));
		}
		JsonObject special = new JsonObject();
		JsonNode specialRow = attributes[N(elfConfig["specialId"], -1).ToString(CultureInfo.InvariantCulture)];
		if (specialRow != null)
		{
			foreach (string propertyName in ElfAttributes)
			{
				special[propertyName] = Attribute(S(specialRow[propertyName]), quality, species);
			}
		}
		prepared["petElfAtt"] = new JsonObject { ["special"] = special };
		return prepared;
	}

	// 真灵与普通装备共用穿脱入口。替换前先按当前宠物星级和种族计算词条，穿戴失败时恢复原物品。
	private JsonObject ChangeElfEquipment(JsonObject payload, bool takeOff)
	{
		string petId = S(payload["petEntityId"]);
		string entityId = S(payload["entityId"]);
		if (!(FindPet(petId) is JsonObject pet))
		{
			return Failure("灵宠不存在");
		}
		JsonObject bag = game.info["bag"]?["petElf"] as JsonObject;
		JsonObject equipped = pet["equipments"]?["petElf"] as JsonObject;
		if (takeOff)
		{
			if (equipped == null)
			{
				return Failure("未穿戴真灵");
			}
			if (!string.IsNullOrEmpty(entityId) && entityId != S(equipped["entityId"]))
			{
				return Failure("真灵穿戴状态已变化，请刷新后重试");
			}
			if ((bag?.Count ?? 0) >= RecordHandlerContract.Capacity(game, "petElf"))
			{
				return Failure("真灵背包空间不足");
			}
			if (S(payload["part"]) != "" && S(payload["part"]) != "petElf")
			{
				return Failure("真灵部位不匹配");
			}
			return TakeOffPetEquip(payload);
		}
		if (equipped != null && entityId == S(equipped["entityId"]))
		{
			return PutOnPetEquip(payload);
		}
		if (!(bag?[entityId] is JsonObject elf) || S(elf["type"]) != "petElf" || S(elf["part"]) != "petElf")
		{
			return Failure("真灵不存在");
		}
		JsonObject elfConfig = game.Config.Game("PetElf")[N(elf["id"]).ToString(CultureInfo.InvariantCulture)] as JsonObject;
		JsonObject petConfig = game.Config.Game("Pet")[N(pet["id"]).ToString(CultureInfo.InvariantCulture)] as JsonObject;
		if (elfConfig == null || petConfig == null)
		{
			return Failure("真灵或灵宠配置缺失");
		}
		if (N(pet["quality"], N(petConfig["quality"])) < N(elfConfig["petQuality"]))
		{
			return Failure("灵宠星级不足，无法穿戴此真灵");
		}
		if (S(payload["part"]) != "" && S(payload["part"]) != "petElf")
		{
			return Failure("真灵部位不匹配");
		}
		JsonObject value = PreparedElf(elf, pet);
		JsonObject originalBag = (JsonObject)bag.DeepClone();
		JsonObject originalPet = (JsonObject)pet.DeepClone();
		bag[entityId] = value;
		try
		{
			JsonObject reply = PutOnPetEquip(payload);
			if (N(reply["code"]) != 200)
			{
				RestoreEquip(pet, originalPet, originalBag);
			}
			return reply;
		}
		catch
		{
			RestoreEquip(pet, originalPet, originalBag);
			throw;
		}
	}

	private void RestoreEquip(JsonObject pet, JsonObject originalPet, JsonObject originalBag)
	{
		game.info["bag"]["petElf"] = originalBag;
		pet.Clear();
		foreach (KeyValuePair<string, JsonNode> item in originalPet)
		{
			pet[item.Key] = item.Value?.DeepClone();
		}
	}
}
