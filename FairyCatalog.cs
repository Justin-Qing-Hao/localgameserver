using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using System.Text.RegularExpressions;

internal sealed class FairyCatalog
{
	private readonly Dictionary<(int Id, int Step), FairyDefinition> definitions = new Dictionary<(int, int), FairyDefinition>();

	private readonly Dictionary<string, FairyEvolveDefinition> evolves = new Dictionary<string, FairyEvolveDefinition>(StringComparer.Ordinal);

	private readonly Dictionary<int, FairyFeedDefinition> feeds = new Dictionary<int, FairyFeedDefinition>();

	private readonly Dictionary<int, int> experience = new Dictionary<int, int>();

	private readonly Dictionary<int, FairyTrainDefinition> trains = new Dictionary<int, FairyTrainDefinition>();

	private readonly Dictionary<string, FairyHaloDefinition> halos = new Dictionary<string, FairyHaloDefinition>(StringComparer.Ordinal);

	private static readonly IReadOnlyDictionary<int, string> DefaultNames = new Dictionary<int, string>
	{
		[190010001] = "守护魔童",
		[190020001] = "足球",
		[190030001] = "小魔女",
		[190040001] = "青莲子",
		[190050001] = "飞天猪",
		[190060001] = "机甲兽",
		[190070001] = "顽皮鼠宝",
		[190080001] = "五毒兽",
		[190090001] = "大力牛",
		[190100001] = "萌虎",
		[190110001] = "飞天兔",
		[190120001] = "飞天龙仔"
	};

	internal FairyTrainHelperDefinition TrainHelper { get; }

	internal IReadOnlyList<FairyDefinition> BaseDefinitions => (from value in definitions.Values
		where value.Step == 1
		orderby value.OriginalId
		select value).ToArray();

	internal FairyCatalog(string configRoot)
	{
		LoadFairies(Path.Combine(configRoot, "Fairy.json"));
		LoadEvolves(Path.Combine(configRoot, "FairyEvolve.json"));
		LoadFeeds(Path.Combine(configRoot, "FairyFeed.json"));
		LoadExperience(Path.Combine(configRoot, "FairyExp.json"));
		LoadTrains(Path.Combine(configRoot, "FairyTrain.json"));
		TrainHelper = LoadTrainHelper(Path.Combine(configRoot, "FairyTrainHelper.json"));
		LoadHalos(Path.Combine(configRoot, "FairyHalo.json"));
		DiagnosticLog.Write($"[fairy] loaded {definitions.Count} stages, {evolves.Count} evolve rows, {halos.Count} halo rows");
	}

	internal bool TryGetDefinition(int id, int step, out FairyDefinition definition)
	{
		return definitions.TryGetValue((id, step), out definition);
	}

	internal FairyDefinition? GetDefinition(int id, int step)
	{
		return definitions.GetValueOrDefault((id, step));
	}

	internal FairyEvolveDefinition? GetEvolve(int id, int step)
	{
		return evolves.GetValueOrDefault($"{id}_{step}");
	}

	internal bool TryGetFeed(int id, out FairyFeedDefinition feed)
	{
		return feeds.TryGetValue(id, out feed);
	}

	internal int GetExpMax(int level)
	{
		return experience.GetValueOrDefault(Math.Clamp(level, 1, 200), experience.GetValueOrDefault(1, 22));
	}

	internal bool TryGetTrain(int step, out FairyTrainDefinition train)
	{
		return trains.TryGetValue(step, out train);
	}

	internal FairyHaloDefinition? GetHalo(int id, int level)
	{
		return halos.GetValueOrDefault($"{id}_{level}");
	}

	private void LoadFairies(string path)
	{
		string input = ReadText(path);
		foreach (Match item in new Regex("\\\"(?<key>190\\d+001_[1-5])\\\"\\s*:\\s*\\{(?<body>.*?)\\r?\\n\\s*\\}", RegexOptions.Singleline).Matches(input))
		{
			string[] array = item.Groups["key"].Value.Split('_');
			if (array.Length == 2 && int.TryParse(array[0], out var result) && int.TryParse(array[1], out var result2))
			{
				string value = item.Groups["body"].Value;
				FairyDefinition value2 = new FairyDefinition(result, result2, ReadFieldString(value, "name", DefaultNames.GetValueOrDefault(result, $"幻兽{result}")), ReadFieldInt(value, "resourceId", result + result2 - 1), ReadFieldInt(value, "quality", Math.Min(7, result2 + 2)), ReadFieldDouble(value, "atk", 90.0), ReadFieldDouble(value, "critical", 66.0), ReadFieldDouble(value, "hit", 66.0), ReadFieldDouble(value, "lucky", 66.0), ReadFieldString(value, "skills", string.Empty), ReadFieldInt(value, "haloSkill", -1), ReadFieldString(value, "classType", string.Empty), ReadFieldInt(value, "walkSpeed", 250), ReadFieldString(value, "followOffset", "-160;-100"), ReadFieldInt(value, "summonHideMySelf", 0));
				definitions[(result, result2)] = value2;
			}
		}
		if (definitions.Count == 0)
		{
			DiagnosticLog.Write("[fairy] no fairy stage rows found in " + path);
		}
	}

	private void LoadEvolves(string path)
	{
		foreach (KeyValuePair<string, JsonObject> item in ReadRows(path))
		{
			JsonObject value = item.Value;
			string text = ReadString(value, "id", item.Key);
			evolves[text] = new FairyEvolveDefinition(text, ReadString(value, "targetId", string.Empty), ReadString(value, "consume_type", "item"), ReadString(value, "consume_subType", string.Empty), ReadString(value, "consume_count", string.Empty), ReadInt(value, "evolveLevel", 1));
		}
	}

	private void LoadFeeds(string path)
	{
		foreach (KeyValuePair<string, JsonObject> item in ReadRows(path))
		{
			JsonObject value = item.Value;
			int num = ReadInt(value, "id", 0);
			if (num > 0)
			{
				feeds[num] = new FairyFeedDefinition(num, ReadString(value, "consume_type", "coin"), ReadString(value, "consume_subType", "spirit"), ReadInt(value, "consume_count", 0), ReadInt(value, "fairyExpAdd", 10), ReadDouble(value, "critRate", 0.0));
			}
		}
	}

	private void LoadExperience(string path)
	{
		foreach (KeyValuePair<string, JsonObject> item in ReadRows(path))
		{
			int num = ReadInt(item.Value, "id", 0);
			int num2 = ReadInt(item.Value, "fairyExp", 0);
			if (num > 0 && num2 > 0)
			{
				experience[num] = num2;
			}
		}
	}

	private void LoadTrains(string path)
	{
		foreach (KeyValuePair<string, JsonObject> item in ReadRows(path))
		{
			int num = ReadInt(item.Value, "id", 0);
			if (num > 0)
			{
				trains[num] = new FairyTrainDefinition(num, ReadInt(item.Value, "atk", 0), ReadInt(item.Value, "critical", 0), ReadInt(item.Value, "hit", 0), ReadInt(item.Value, "lucky", 0), ReadInt(item.Value, "trainMax", 0));
			}
		}
	}

	private FairyTrainHelperDefinition LoadTrainHelper(string path)
	{
		JsonObject value = ReadRows(path).FirstOrDefault().Value;
		return new FairyTrainHelperDefinition(ReadInt(value, "attribute_fix", 5), ReadInt(value, "attribute_random", 5), ReadInt(value, "subType_random", 101035002), ReadInt(value, "count_random", 1), ReadInt(value, "subType_fix_0", 101035002), ReadInt(value, "count_fix_0", 4), ReadInt(value, "subType_fix_1", 101035002), ReadInt(value, "count_fix_1", 2), ReadInt(value, "atkCoefficient", 5), ReadInt(value, "criticalCoefficient", 10), ReadInt(value, "hitCoefficient", 10), ReadInt(value, "luckyCoefficient", 10));
	}

	private void LoadHalos(string path)
	{
		foreach (KeyValuePair<string, JsonObject> item in ReadRows(path))
		{
			JsonObject value = item.Value;
			string text = ReadString(value, "id", item.Key);
			halos[text] = new FairyHaloDefinition(text, ReadInt(value, "fairy", 0), ReadString(value, "attributeT", "atk"), ReadString(value, "consume_subType", string.Empty), ReadString(value, "consume_count", string.Empty), ReadInt(value, "trainMax", 0), ReadInt(value, "haloLevel", 0), ReadInt(value, "attributeV", 0));
		}
	}

	private static Dictionary<string, JsonObject> ReadRows(string path)
	{
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>(StringComparer.Ordinal);
		try
		{
			JsonObject jsonObject = JsonNode.Parse(ReadText(path))?.AsObject();
			if (jsonObject == null)
			{
				return dictionary;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (item.Value is JsonObject value)
				{
					dictionary[item.Key] = value;
				}
			}
		}
		catch (Exception ex)
		{
			DiagnosticLog.Write("[fairy] failed to parse " + path + ": " + ex.Message);
		}
		return dictionary;
	}

	private static string ReadText(string path)
	{
		try
		{
			return ConfigFiles.ReadAllText(path);
		}
		catch
		{
			return string.Empty;
		}
	}

	private static string ReadFieldString(string body, string key, string fallback)
	{
		Match match = Regex.Match(body, "\\\"" + Regex.Escape(key) + "\\\"\\s*:\\s*\\\"(?<value>.*?)\\\"", RegexOptions.Singleline);
		if (!match.Success)
		{
			return fallback;
		}
		return match.Groups["value"].Value;
	}

	private static int ReadFieldInt(string body, string key, int fallback)
	{
		if (int.TryParse(ReadFieldString(body, key, string.Empty), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return result;
		}
		Match match = Regex.Match(body, "\\\"" + Regex.Escape(key) + "\\\"\\s*:\\s*(?<value>-?\\d+)");
		if (!match.Success || !int.TryParse(match.Groups["value"].Value, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result2))
		{
			return fallback;
		}
		return result2;
	}

	private static double ReadFieldDouble(string body, string key, double fallback)
	{
		if (double.TryParse(ReadFieldString(body, key, string.Empty), NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return result;
		}
		Match match = Regex.Match(body, "\\\"" + Regex.Escape(key) + "\\\"\\s*:\\s*(?<value>-?\\d+(?:\\.\\d+)?)");
		if (!match.Success || !double.TryParse(match.Groups["value"].Value, NumberStyles.Float, CultureInfo.InvariantCulture, out var result2))
		{
			return fallback;
		}
		return result2;
	}

	private static int ReadInt(JsonObject? obj, string key, int fallback)
	{
		if (obj?[key] == null)
		{
			return fallback;
		}
		try
		{
			return obj[key].GetValue<int>();
		}
		catch
		{
		}
		if (!int.TryParse(obj[key].ToString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static double ReadDouble(JsonObject? obj, string key, double fallback)
	{
		if (obj?[key] == null)
		{
			return fallback;
		}
		try
		{
			return obj[key].GetValue<double>();
		}
		catch
		{
		}
		if (!double.TryParse(obj[key].ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static string ReadString(JsonObject? obj, string key, string fallback)
	{
		if (obj?[key] == null)
		{
			return fallback;
		}
		try
		{
			return obj[key].GetValue<string>();
		}
		catch
		{
			return obj[key].ToString();
		}
	}
}
