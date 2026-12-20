using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed class EquipmentForgeCatalog
{
	private readonly Dictionary<int, JsonObject> equipment;

	private readonly Dictionary<int, JsonObject> refine;

	private readonly Dictionary<int, JsonObject> advance;

	private readonly Dictionary<int, JsonObject> props;

	private readonly Dictionary<int, JsonObject> gemPunch;

	private readonly Dictionary<int, JsonObject> reset;

	private readonly Dictionary<string, JsonObject> inject;

	private readonly Dictionary<string, JsonObject> recast;

	private readonly Dictionary<string, JsonObject> recastOpen;

	private readonly Dictionary<int, JsonObject> recastExp;

	private readonly Dictionary<int, JsonObject> extract;

	private readonly Dictionary<int, JsonObject> extractItems;

	private readonly Dictionary<int, JsonObject> inherit;

	private readonly Dictionary<int, JsonObject> common;

	private readonly Dictionary<int, JsonObject> propExchange;

	private readonly Dictionary<int, JsonObject> compose;

	private readonly Dictionary<int, JsonObject> composeLevel;

	private readonly Dictionary<int, JsonObject> gemResolve;

	private readonly Dictionary<int, JsonObject> haloItemResolve;

	private readonly Dictionary<int, JsonObject> secretItemResolve;

	internal EquipmentForgeCatalog(string configRoot)
	{
		equipment = Load(Path.Combine(configRoot, "Equipment.json"));
		refine = Load(Path.Combine(configRoot, "EquRefine.json"));
		advance = Load(Path.Combine(configRoot, "EquAdvance.json"));
		props = Load(Path.Combine(configRoot, "Prop.json"));
		gemPunch = Load(Path.Combine(configRoot, "GemPunch.json"));
		reset = Load(Path.Combine(configRoot, "EquReset.json"));
		inject = LoadString(Path.Combine(configRoot, "EquInject.json"));
		recast = LoadString(Path.Combine(configRoot, "EquRecast.json"));
		recastOpen = LoadString(Path.Combine(configRoot, "EquRecastOpen.json"));
		recastExp = Load(Path.Combine(configRoot, "EquRecastExp.json"));
		extract = Load(Path.Combine(configRoot, "EquExtract.json"));
		extractItems = Load(Path.Combine(configRoot, "EquExtractItem.json"));
		inherit = LoadStringAsInt(Path.Combine(configRoot, "EquInherit.json"));
		common = Load(Path.Combine(configRoot, "Common.json"));
		propExchange = Load(Path.Combine(configRoot, "PropExchange.json"));
		compose = LoadStoveTable(configRoot, "Compose.json");
		composeLevel = LoadStoveTable(configRoot, "ComposeLevel.json");
		gemResolve = LoadStringAsInt(Path.Combine(configRoot, "GemResolve.json"));
		haloItemResolve = LoadStringAsInt(Path.Combine(configRoot, "HaloItemResolve.json"));
		secretItemResolve = LoadStringAsInt(Path.Combine(configRoot, "SecretItemResolve.json"));
		DiagnosticLog.Write($"[forge] equipment={equipment.Count}, refine={refine.Count}, advance={advance.Count}, props={props.Count}, gemPunch={gemPunch.Count}, reset={reset.Count}, inject={inject.Count}, recast={recast.Count}, recastOpen={recastOpen.Count}, extract={extract.Count}, inherit={inherit.Count}, propExchange={propExchange.Count}, compose={compose.Count}, composeLevel={composeLevel.Count}, gemResolve={gemResolve.Count}, haloResolve={haloItemResolve.Count}, secretResolve={secretItemResolve.Count}");
	}

	internal bool TryGetEquipment(int id, out JsonObject value)
	{
		return equipment.TryGetValue(id, out value);
	}

	internal bool TryGetAdvance(int id, out JsonObject value)
	{
		return advance.TryGetValue(id, out value);
	}

	internal bool TryGetProp(int id, out JsonObject value)
	{
		return props.TryGetValue(id, out value);
	}

	internal bool TryGetGemPunch(int quality, out JsonObject value)
	{
		return gemPunch.TryGetValue(quality, out value);
	}

	internal bool TryGetReset(int id, out JsonObject value)
	{
		return reset.TryGetValue(id, out value);
	}

	internal bool TryGetInject(int id, int level, out JsonObject value)
	{
		return inject.TryGetValue($"{id}_{level}", out value);
	}

	internal bool TryGetRecast(string key, out JsonObject value)
	{
		return recast.TryGetValue(key, out value);
	}

	internal bool TryGetRecastOpen(string key, out JsonObject value)
	{
		return recastOpen.TryGetValue(key, out value);
	}

	internal bool TryGetExtract(int id, out JsonObject value)
	{
		return extract.TryGetValue(id, out value);
	}

	internal bool TryGetExtractItem(int id, out JsonObject value)
	{
		return extractItems.TryGetValue(id, out value);
	}

	internal bool TryGetInherit(int id, out JsonObject value)
	{
		return inherit.TryGetValue(id, out value);
	}

	internal bool TryGetPropExchange(int id, out JsonObject value)
	{
		return propExchange.TryGetValue(id, out value);
	}

	internal bool TryGetCompose(int id, out JsonObject value)
	{
		return compose.TryGetValue(id, out value);
	}

	internal bool TryGetComposeLevel(int level, out JsonObject value)
	{
		return composeLevel.TryGetValue(level, out value);
	}

	internal bool TryGetResolve(int kind, int id, out JsonObject value)
	{
		value = null;
		return (kind switch
		{
			0 => gemResolve, 
			1 => haloItemResolve, 
			2 => secretItemResolve, 
			_ => null, 
		})?.TryGetValue(id, out value) ?? false;
	}

	internal int GetRecastExp(int level)
	{
		if (!recastExp.TryGetValue(level, out JsonObject value))
		{
			return 0;
		}
		return Math.Max(0, ReadInt(value, "exp", 0));
	}

	internal double GetRecastAttributeAdd(string attribute, int level, double experience)
	{
		if (!recastExp.TryGetValue(level, out JsonObject value))
		{
			return 0.0;
		}
		return Math.Floor(Math.Max(0, ReadDouble(value, attribute, 0)) * experience + 1e-8);
	}

	internal string GetCommon(string key, string fallback)
	{
		if (!common.TryGetValue(1, out JsonObject value))
		{
			return fallback;
		}
		return ReadString(value, key, fallback);
	}

	internal int GetComposeLevelExp(int level)
	{
		if (!composeLevel.TryGetValue(level, out JsonObject value))
		{
			return 0;
		}
		return Math.Max(0, ReadInt(value, "exp", 0));
	}

	internal int GetComposeMaxLevel()
	{
		int num = (int.TryParse(GetCommon("composeLevelMax", "8"), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? Math.Max(0, result) : 0);
		if (num > 0)
		{
			return num;
		}
		if (composeLevel.Count != 0)
		{
			return composeLevel.Keys.Max();
		}
		return 8;
	}

	internal bool TryGetRefine(int series, int level, out JsonObject value)
	{
		value = null;
		if (int.TryParse(series.ToString(CultureInfo.InvariantCulture) + "00" + level.ToString(CultureInfo.InvariantCulture), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return refine.TryGetValue(result, out value);
		}
		return false;
	}

	private static Dictionary<int, JsonObject> Load(string path)
	{
		Dictionary<int, JsonObject> dictionary = new Dictionary<int, JsonObject>();
		if (!ConfigFiles.Exists(path))
		{
			return dictionary;
		}
		try
		{
			JsonObject jsonObject = JsonNode.Parse(ConfigFiles.ReadAllText(path))?.AsObject();
			if (jsonObject == null)
			{
				return dictionary;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (int.TryParse(item.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) && item.Value is JsonObject value)
				{
					dictionary[result] = value;
				}
			}
		}
		catch (Exception ex)
		{
			DiagnosticLog.Write($"[forge] strict load failed for {path}: {ex.Message}; using tolerant parser");
			foreach (KeyValuePair<int, JsonObject> item2 in LoadStringAsInt(path))
			{
				dictionary[item2.Key] = item2.Value;
			}
		}
		return dictionary;
	}

	private static Dictionary<string, JsonObject> LoadString(string path)
	{
		Dictionary<string, JsonObject> dictionary = new Dictionary<string, JsonObject>(StringComparer.Ordinal);
		if (!ConfigFiles.Exists(path))
		{
			return dictionary;
		}
		try
		{
			string text = null;
			Dictionary<string, string> dictionary2 = new Dictionary<string, string>(StringComparer.Ordinal);
			foreach (string item in ConfigFiles.ReadLines(path))
			{
				string text2 = item.Trim();
				if (text == null)
				{
					if (text2.StartsWith('"') && text2.EndsWith("{", StringComparison.Ordinal))
					{
						int num = text2.IndexOf('"', 1);
						if (num > 1)
						{
							text = text2.Substring(1, num - 1);
							dictionary2 = new Dictionary<string, string>(StringComparer.Ordinal);
						}
					}
				}
				else if ((text2 == "}," || text2 == "}") ? true : false)
				{
					JsonObject jsonObject = new JsonObject();
					foreach (KeyValuePair<string, string> item2 in dictionary2)
					{
						jsonObject[item2.Key] = item2.Value;
					}
					dictionary[text] = jsonObject;
					text = null;
				}
				else
				{
					if (!text2.StartsWith('"'))
					{
						continue;
					}
					int num2 = text2.IndexOf('"', 1);
					if (num2 <= 1)
					{
						continue;
					}
					int num3 = text2.IndexOf(':', num2 + 1);
					if (num3 < 0)
					{
						continue;
					}
					string key = text2.Substring(1, num2 - 1);
					string text3 = text2;
					int num4 = num3 + 1;
					string text4 = text3.Substring(num4, text3.Length - num4).Trim().TrimEnd(',')
						.Trim();
					if (text4.Length >= 2 && text4[0] == '"')
					{
						string text5 = text4;
						if (text5[text5.Length - 1] == '"')
						{
							text3 = text4;
							text4 = text3.Substring(1, text3.Length - 1 - 1);
						}
					}
					dictionary2[key] = text4;
				}
			}
		}
		catch (Exception ex)
		{
			DiagnosticLog.Write("[forge] failed to load " + path + ": " + ex.Message);
		}
		return dictionary;
	}

	private static Dictionary<int, JsonObject> LoadStoveTable(string root, string name)
	{
		var path = Path.Combine(root, "game-config", name);
		if (!File.Exists(path)) path = Path.Combine(root, name);
		var rows = new Dictionary<int, JsonObject>();
		if (!File.Exists(path)) return rows;
		foreach (var entry in JsonNode.Parse(File.ReadAllText(path)).AsObject())
			if (entry.Value is JsonObject row && int.TryParse(entry.Key, out int id))
				rows[id] = row;
		return rows;
	}

	private static Dictionary<int, JsonObject> LoadStringAsInt(string path)
	{
		Dictionary<int, JsonObject> dictionary = new Dictionary<int, JsonObject>();
		foreach (KeyValuePair<string, JsonObject> item in LoadString(path))
		{
			if (int.TryParse(item.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
			{
				dictionary[result] = item.Value;
			}
		}
		return dictionary;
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
