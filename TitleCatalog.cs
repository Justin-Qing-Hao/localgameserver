using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed class TitleCatalog
{
	private readonly Dictionary<int, JsonObject> records = new Dictionary<int, JsonObject>();

	private readonly JsonObject rules;

	internal TitleCatalog(string path)
	{
		var titles = JsonNode.Parse(ConfigFiles.ReadAllText(path)).AsObject();
		string rulePath = System.IO.Path.ChangeExtension(path, null) + "Open.json";
		rules = JsonNode.Parse(ConfigFiles.ReadAllText(rulePath)).AsObject();
		foreach (var pair in titles)
		{
			if (pair.Value is JsonObject title && int.TryParse(pair.Key, out int id)
				&& rules[pair.Key] is JsonObject rule && (int)rule["series"] == (int)title["series"])
				records[id] = title;
		}
		DiagnosticLog.Write($"[title] loaded {records.Count} titles with activation rules");
	}

	internal bool TryGet(int id, out JsonObject value) => records.TryGetValue(id, out value);
	internal JsonObject Rule(int id) => rules[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
}
