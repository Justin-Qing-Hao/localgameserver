using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

internal sealed class DropCatalog
{
	private readonly Dictionary<int, DropDefinition> definitions = new Dictionary<int, DropDefinition>();

	internal DropCatalog(string path)
	{
		Load(path);
		DiagnosticLog.Write($"[drop] loaded {definitions.Count} definitions from {path}");
	}

	internal bool TryGet(int id, out DropDefinition definition)
	{
		return definitions.TryGetValue(id, out definition);
	}

	private void Load(string path)
	{
		if (!ConfigFiles.Exists(path))
		{
			return;
		}
		string text = null;
		Dictionary<string, string> dictionary = null;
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
						dictionary = new Dictionary<string, string>(StringComparer.Ordinal);
					}
				}
			}
			else if ((text2 == "}," || text2 == "}") ? true : false)
			{
				Add(text, dictionary);
				text = null;
				dictionary = null;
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
				dictionary[key] = text4;
			}
		}
	}

	private void Add(string key, Dictionary<string, string> fields)
	{
		if (!int.TryParse(key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return;
		}
		int exp = TryInt(fields, "exp");
		int spirit = TryInt(fields, "spirit");
		int itemMaxNum = Math.Max(0, TryInt(fields, "itemMaxNum"));
		int equipMaxNum = Math.Max(0, TryInt(fields, "equMaxNum"));
		int[] itemIds = ParseInts(fields.GetValueOrDefault("itemId"), ';');
		double[] itemProbabilities = ParseDoubles(fields.GetValueOrDefault("itemProbability"), ';');
		var byRole = Enumerable.Range(1, 8)
			.Select(role => ParseInts(fields.GetValueOrDefault($"equip_{role}"), ';')).ToArray();
		double[] equipmentProbabilities = ParseDoubles(fields.GetValueOrDefault("equProbability"), ';');
		definitions[result] = new DropDefinition(result, exp, spirit, itemMaxNum, equipMaxNum, itemIds, itemProbabilities, byRole.SelectMany(ids => ids).ToArray(), equipmentProbabilities) { RoleEquipment = byRole };
	}

	private static int TryInt(Dictionary<string, string> fields, string key)
	{
		if (!int.TryParse(fields.GetValueOrDefault(key), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return 0;
		}
		return result;
	}

	private static int[] ParseInts(string? text, char separator)
	{
		if (string.IsNullOrWhiteSpace(text))
		{
			return Array.Empty<int>();
		}
		return (from value in text.Split(separator, StringSplitOptions.RemoveEmptyEntries)
			select int.TryParse(value.Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0).ToArray();
	}

	private static double[] ParseDoubles(string? text, char separator)
	{
		if (string.IsNullOrWhiteSpace(text))
		{
			return Array.Empty<double>();
		}
		return (from value in text.Split(separator, StringSplitOptions.RemoveEmptyEntries)
			select (!double.TryParse(value.Trim(), NumberStyles.Float, CultureInfo.InvariantCulture, out var result)) ? 0.0 : result).ToArray();
	}
}
