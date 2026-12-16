using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal sealed class PowerAttributeCatalog
{
	private readonly Dictionary<int, JsonObject> records = new Dictionary<int, JsonObject>();

	internal PowerAttributeCatalog(string path)
	{
		if (ConfigFiles.Exists(path))
		{
			try
			{
				JsonObject jsonObject = JsonNode.Parse(ConfigFiles.ReadAllText(path))?.AsObject();
				if (jsonObject != null)
				{
					foreach (KeyValuePair<string, JsonNode> item in jsonObject)
					{
						if (int.TryParse(item.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) && item.Value is JsonObject value)
						{
							records[result] = value;
						}
					}
				}
			}
			catch (Exception ex)
			{
				DiagnosticLog.Write("[power] failed to load " + path + ": " + ex.Message);
			}
		}
		DiagnosticLog.Write($"[power] loaded {records.Count} PowerAttribute records from {path}");
	}

	internal double GetWeight(int id, string attribute, double fallback)
	{
		if (!records.TryGetValue(id, out JsonObject value) || value[attribute] == null)
		{
			return fallback;
		}
		return ReadNumber(value[attribute], fallback);
	}

	internal double GetRoleFactor(int id, int roleIndex, double fallback)
	{
		if (!records.TryGetValue(id, out JsonObject value) || value["newPowerIndex"] == null)
		{
			return fallback;
		}
		string[] array = ReadText(value["newPowerIndex"]).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
		if (array.Length == 0)
		{
			return fallback;
		}
		if (!double.TryParse(array[Math.Clamp(roleIndex, 0, array.Length - 1)], NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || !double.IsFinite(result) || !(result >= 0.0))
		{
			return fallback;
		}
		return result;
	}

	private static double ReadNumber(JsonNode? value, double fallback)
	{
		if (value == null)
		{
			return fallback;
		}
		try
		{
			double value2 = value.GetValue<double>();
			return double.IsFinite(value2) ? value2 : fallback;
		}
		catch
		{
		}
		if (!double.TryParse(ReadText(value), NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || !double.IsFinite(result))
		{
			return fallback;
		}
		return result;
	}

	private static string ReadText(JsonNode? value)
	{
		if (value == null)
		{
			return string.Empty;
		}
		try
		{
			return value.GetValue<string>();
		}
		catch
		{
			return value.ToJsonString().Trim('"');
		}
	}
}
