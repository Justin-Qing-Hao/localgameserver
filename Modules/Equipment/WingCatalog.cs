using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;

internal sealed class WingCatalog
{
	private readonly Dictionary<string, JsonObject> wings;

	private readonly Dictionary<int, JsonObject> wingIds;

	private readonly Dictionary<int, JsonObject> facades;

	internal WingCatalog(string configRoot)
	{
		wings = LoadString(Path.Combine(configRoot, "Wing.json"));
		wingIds = LoadStringAsInt(Path.Combine(configRoot, "WingId.json"));
		facades = LoadStringAsInt(Path.Combine(configRoot, "WingFacade.json"));
		DiagnosticLog.Write($"[wing] definitions={wings.Count}, ids={wingIds.Count}, facades={facades.Count}");
	}

	internal bool TryGetWing(int originalId, int quality, out JsonObject value)
	{
		return wings.TryGetValue($"{originalId}_{quality}", out value);
	}

	internal bool TryGetWingId(int id, out JsonObject value)
	{
		return wingIds.TryGetValue(id, out value);
	}

	internal bool TryGetFacade(int id, out JsonObject value)
	{
		return facades.TryGetValue(id, out value);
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
					if (text2.StartsWith('"') && text2.Contains("{", StringComparison.Ordinal))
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
			DiagnosticLog.Write("[wing] failed to load " + path + ": " + ex.Message);
		}
		return dictionary;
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
}
