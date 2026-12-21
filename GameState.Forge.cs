using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{

	internal void SaveEquipmentMutation(JsonObject gear = null)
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

	internal int GetBagItemCount(int id) => Inventory.Count(id);

	internal void ConsumeBagItem(int id, int count) => Inventory.Consume(id, count);

	internal static string[] SplitConfig(JsonObject config, string key, char separator)
	{
		return ReadString(config, key, string.Empty).Split(separator, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
	}

	internal static int[] ParseIdList(string value, char separator)
	{
		return (from part in value.Split(separator, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select int.TryParse(part, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0 into id
			where id > 0
			select id).ToArray();
	}

	internal static int ParsePositiveInt(string value)
	{
		if (!int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return 0;
		}
		return Math.Max(0, result);
	}

	internal static bool TryReadRange(JsonObject config, string key, out int min, out int max)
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

	internal static int GetInlaidItemId(JsonNode? node)
	{
		if (node is JsonObject obj)
		{
			return ReadInt(obj, "id", 0);
		}
		return ReadNodeInt(node, 0);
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

	internal void NormalizeForgeItem(JsonObject item, bool initializeBaseAttributes)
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

	internal bool CanConsumeConfigured(JsonObject config, char separator, out string error)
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

	internal JsonArray ConsumeConfigured(JsonObject config, char separator)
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

	internal static char DetectConsumeSeparator(JsonObject config)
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

	internal static JsonObject BuildTakeSkillsSnapshot(JsonObject? keyboard)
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

	internal void UpdateActiveRecordSummary(JsonObject p1)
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

	internal static int ReadNodeInt(JsonNode? value, int fallback)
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
