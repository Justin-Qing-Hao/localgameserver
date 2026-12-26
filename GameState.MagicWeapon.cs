using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	internal void EnsureBagItemCountAtLeast(int id, int count)
	{
		if (id <= 0 || count <= 0)
		{
			return;
		}
		JsonObject jsonObject = info["bag"]["item"].AsObject();
		JsonObject jsonObject2 = jsonObject.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == id);
		if (jsonObject2 != null)
		{
			if (ReadInt(jsonObject2, "count", 0) < count)
			{
				jsonObject2["count"] = count;
			}
			return;
		}
		string text = $"local_item_{id}";
		jsonObject[text] = new JsonObject
		{
			["id"] = id,
			["entityId"] = text,
			["type"] = "item",
			["part"] = "item",
			["count"] = count
		};
	}

	internal void EnsureFairyFields(JsonObject fairy, FairyDefinition definition, string entityId)
	{
		Ensure(fairy, "id", definition.OriginalId);
		Ensure(fairy, "entityId", entityId);
		Ensure(fairy, "type", "fairy");
		Ensure(fairy, "part", "fairy");
		Ensure(fairy, "index", 0);
		Ensure(fairy, "count", 1);
		Ensure(fairy, "step", definition.Step);
		Ensure(fairy, "name", definition.Name);
		Ensure(fairy, "resourceId", definition.ResourceId);
		Ensure(fairy, "quality", definition.Quality);
		Ensure(fairy, "level", 1);
		Ensure(fairy, "exp", 0);
		Ensure(fairy, "expMax", fairyCatalog.GetExpMax(ReadInt(fairy, "level", 1)));
		Ensure(fairy, "haloLevel", 0);
		Ensure(fairy, "atk", definition.Atk);
		Ensure(fairy, "critical", definition.Critical);
		Ensure(fairy, "hit", definition.Hit);
		Ensure(fairy, "lucky", definition.Lucky);
		Ensure(fairy, "skills", definition.Skills);
		EnsureObjectOn(fairy, "train");
		JsonObject obj = fairy["train"].AsObject();
		string[] array = new string[4] { "atk", "critical", "hit", "lucky" };
		foreach (string key in array)
		{
			Ensure(obj, key, 0);
		}
		EnsureObjectOn(fairy, "inlay");
		EnsureObjectOn(fairy, "gemHole");
	}

}
