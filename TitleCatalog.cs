using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed class TitleCatalog
{
	private readonly Dictionary<int, JsonObject> records = new Dictionary<int, JsonObject>();

	internal IReadOnlyList<JsonObject> MaxTitles { get; }

	internal TitleCatalog(string path)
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
						if (item.Value is JsonObject jsonObject2)
						{
							int result = ReadInt(jsonObject2, "id", 0);
							if ((result > 0 || int.TryParse(item.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out result)) && result > 0 && ClientTitleCompatibility.AcceptCatalog(result))
							{
								records[result] = jsonObject2;
							}
						}
					}
				}
			}
			catch (Exception ex)
			{
				DiagnosticLog.Write("[title] failed to load " + path + ": " + ex.Message);
			}
		}
		MaxTitles = (from value in records.Values
			where ReadInt(value, "series", 0) > 0
			group value by ReadInt(value, "series", 0) into @group
			select (from value in @group
				orderby ReadInt(value, "lv", 0), ReadInt(value, "id", 0)
				select value).Last() into value
			orderby ReadInt(value, "series", 0)
			select value).ToArray();
		DiagnosticLog.Write($"[title] loaded records={records.Count}, series={MaxTitles.Count} from {path}");
	}

	internal bool TryGet(int id, out JsonObject value)
	{
		return records.TryGetValue(id, out value);
	}

	private static int ReadInt(JsonObject? obj, string key, int fallback)
	{
		JsonNode jsonNode = obj?[key];
		if (jsonNode == null)
		{
			return fallback;
		}
		try
		{
			return jsonNode.GetValue<int>();
		}
		catch
		{
		}
		try
		{
			int result;
			return int.TryParse(jsonNode.GetValue<string>(), NumberStyles.Integer, CultureInfo.InvariantCulture, out result) ? result : fallback;
		}
		catch
		{
			return fallback;
		}
	}
}
