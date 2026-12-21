using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

internal sealed class DungeonCatalog
{
	private readonly Dictionary<int, DungeonDefinition> definitions = new Dictionary<int, DungeonDefinition>();

	internal DungeonCatalog(string path)
	{
		Load(path);
		DiagnosticLog.Write($"[dungeon] loaded {definitions.Count} definitions from {path}");
	}

	internal bool TryGet(int id, out DungeonDefinition definition)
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
		int[] array = ParseInts(fields.GetValueOrDefault("monsterID"), ';');
		int[] monsterCounts = ParseInts(fields.GetValueOrDefault("monsterNum"), ';');
		string[] array2 = (fields.GetValueOrDefault("dropId") ?? string.Empty).Split(';');
		int[][] array3 = new int[array.Length][];
		for (int i = 0; i < array3.Length; i++)
		{
			string text = ((i < array2.Length) ? array2[i] : string.Empty);
			array3[i] = (from value in ParseInts(text, ',')
				where value > 0
				select value).ToArray();
		}
		if (array.Length != 0)
		{
			definitions[result] = new DungeonDefinition(result, array, monsterCounts, array3);
		}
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
}
