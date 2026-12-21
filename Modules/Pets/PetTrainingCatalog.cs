using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed class PetTrainingCatalog
{
	private static readonly HashSet<int> TrainingFruitIds = new HashSet<int> { 101711001, 101711002, 101711003, 101711004 };

	private readonly Dictionary<int, PetTrainingFruit> fruits = new Dictionary<int, PetTrainingFruit>();

	private readonly Dictionary<int, PetTrainingRequirement> requirements = new Dictionary<int, PetTrainingRequirement>();

	internal PetTrainingCatalog(string configRoot)
	{
		LoadRequirements(Path.Combine(configRoot, "PetTrain.json"));
		LoadFruits(Path.Combine(configRoot, "Prop.json"));
		DiagnosticLog.Write($"[pet] loaded {fruits.Count} training fruits, {requirements.Count} training levels");
	}

	internal static bool IsTrainingFruit(int id)
	{
		return TrainingFruitIds.Contains(id);
	}

	internal bool TryGetFruit(int id, out PetTrainingFruit fruit)
	{
		return fruits.TryGetValue(id, out fruit);
	}

	internal bool TryGetLevelRequirement(int level, int quality, out PetTrainingRequirement requirement)
	{
		return requirements.TryGetValue(level, out requirement) && quality >= requirement.Quality;
	}

	private void LoadRequirements(string path)
	{
		foreach (var item3 in ReadRows(path))
		{
			int item = item3.Id;
			JsonObject item2 = item3.Value;
			int num = ReadInt(item2, "trainValue", 0);
			if (num > 0)
			{
				requirements[item] = new PetTrainingRequirement(num, Math.Max(0, ReadInt(item2, "quality", 0)));
			}
		}
	}

	private void LoadFruits(string path)
	{
		Dictionary<int, JsonObject> props = ReadRows(path).ToDictionary(((int Id, JsonObject Value) pair) => pair.Id, ((int Id, JsonObject Value) pair) => pair.Value);
		foreach (int trainingFruitId in TrainingFruitIds)
		{
			if (!props.TryGetValue(trainingFruitId, out var value))
			{
				continue;
			}
			string[] array = Split(ReadString(value, "attributeV1", string.Empty));
			int[] array2 = SplitInt(ReadString(value, "attributeV3", string.Empty));
			int[] array3 = SplitInt(ReadString(value, "attributeV2", string.Empty));
			int num = Math.Min(array.Length, Math.Min(array2.Length, array3.Length));
			if (num == 0)
			{
				continue;
			}
			List<PetTrainingRoll> list = new List<PetTrainingRoll>(num);
			for (int num2 = 0; num2 < num; num2++)
			{
				bool flag;
				switch (array[num2])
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
				if (flag && array2[num2] > 0 && array3[num2] > 0)
				{
					list.Add(new PetTrainingRoll(array[num2], array2[num2], array3[num2]));
				}
			}
			if (list.Count != 0)
			{
				fruits[trainingFruitId] = new PetTrainingFruit(trainingFruitId, list.ToArray());
			}
		}
	}

	private static IReadOnlyList<(int Id, JsonObject Value)> ReadRows(string path)
	{
		List<(int, JsonObject)> list = new List<(int, JsonObject)>();
		try
		{
			JsonObject jsonObject = JsonNode.Parse(ConfigFiles.ReadAllText(path))?.AsObject();
			if (jsonObject != null)
			{
				foreach (KeyValuePair<string, JsonNode> item2 in jsonObject)
				{
					if (int.TryParse(item2.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) && item2.Value is JsonObject item)
					{
						list.Add((result, item));
					}
				}
			}
		}
		catch
		{
		}
		return list;
	}

	private static string[] Split(string value)
	{
		return value.Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
	}

	private static int[] SplitInt(string value)
	{
		return (from part in Split(value)
			select int.TryParse(part, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0).ToArray();
	}

	private static int ReadInt(JsonObject value, string key, int fallback)
	{
		if (value[key] == null)
		{
			return fallback;
		}
		try
		{
			return value[key].GetValue<int>();
		}
		catch
		{
		}
		if (!int.TryParse(value[key].ToString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static string ReadString(JsonObject value, string key, string fallback)
	{
		if (value[key] == null)
		{
			return fallback;
		}
		try
		{
			return value[key].GetValue<string>();
		}
		catch
		{
			return value[key].ToString();
		}
	}
}
