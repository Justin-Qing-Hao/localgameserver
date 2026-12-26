using System;
using System.Collections.Generic;
using System.Globalization;

internal sealed class FashionCatalog
{
	private readonly Dictionary<int, FashionDefinition> definitions = new Dictionary<int, FashionDefinition>();

	internal FashionCatalog(string path)
	{
		Load(path);
		DiagnosticLog.Write($"[fashion] loaded {definitions.Count} definitions from {path}");
	}

	internal bool TryGet(int id, out FashionDefinition definition)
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
		if (int.TryParse(key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			string valueOrDefault = fields.GetValueOrDefault("part", string.Empty);
			if (!string.IsNullOrWhiteSpace(valueOrDefault))
			{
				int usefulLife = TryInt(fields, "usefulLife", 30);
				string valueOrDefault2 = fields.GetValueOrDefault("renewTime", usefulLife.ToString(CultureInfo.InvariantCulture));
				string valueOrDefault3 = fields.GetValueOrDefault("renewTicket", "0");
				int isRenew = TryInt(fields, "isRenew", 0);
				int resolveItemId = TryInt(fields, "resolveItemId", 0);
				int resolveRatio = Math.Max(0, TryInt(fields, "resolveRatio", 0));
				definitions[result] = new FashionDefinition(result, valueOrDefault, usefulLife, valueOrDefault2, valueOrDefault3, isRenew, resolveItemId, resolveRatio);
			}
		}
	}

	private static int TryInt(Dictionary<string, string> fields, string key, int fallback)
	{
		if (!int.TryParse(fields.GetValueOrDefault(key), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}
}
