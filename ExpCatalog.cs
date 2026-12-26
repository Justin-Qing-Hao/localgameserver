using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

internal sealed class ExpCatalog
{
	private readonly SortedDictionary<int, int> upgradeExperience = new SortedDictionary<int, int>();

	internal int MaxLevel
	{
		get
		{
			if (upgradeExperience.Count != 0)
			{
				return upgradeExperience.Keys.Max();
			}
			return 220;
		}
	}

	internal ExpCatalog(string path)
	{
		Load(path);
		DiagnosticLog.Write($"[exp] loaded {upgradeExperience.Count} level entries from {path}");
	}

	internal int GetUpgradeExp(int level)
	{
		if (upgradeExperience.Count == 0)
		{
			return 1000;
		}
		if (upgradeExperience.TryGetValue(level, out var value) && value > 0)
		{
			return value;
		}
		KeyValuePair<int, int> keyValuePair = upgradeExperience.LastOrDefault((KeyValuePair<int, int> pair) => pair.Key <= level);
		if (keyValuePair.Value <= 0)
		{
			return upgradeExperience.Values.Last();
		}
		return keyValuePair.Value;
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
		if (int.TryParse(key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) && int.TryParse(fields.GetValueOrDefault("upgradeEXP"), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result2) && result2 > 0)
		{
			upgradeExperience[result] = result2;
		}
	}
}
