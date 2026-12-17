using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private bool InvalidTitle(JsonNode node)
	{
		return node != null && (node is not JsonObject item || !titleCatalog.TryGet(ReadInt(item,"id",0),out _));
	}

	private void CleanEquipment(JsonObject role)
	{
		if (role?["equipments"] is JsonObject jsonObject && InvalidTitle(jsonObject["title"]))
		{
			DiagnosticLog.Write("[title-compat] removed unsupported equipped title " + jsonObject["title"]);
			jsonObject.Remove("title");
		}
	}

	private void CleanTitles()
	{
		if (info == null)
		{
			return;
		}
		if (((info["bag"] is JsonObject jsonObject2) ? jsonObject2["title"] : null) is JsonObject jsonObject)
		{
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (InvalidTitle(item.Value))
				{
					list.Add(item.Key);
				}
			}
			foreach (string item2 in list)
			{
				DiagnosticLog.Write("[title-compat] removed unsupported saved title " + item2);
				jsonObject.Remove(item2);
			}
		}
		CleanEquipment(info["p1"] as JsonObject);
		CleanEquipment(info["p2"] as JsonObject);
		if (!(info["roleLoadouts"] is JsonObject jsonObject3))
		{
			return;
		}
		foreach (KeyValuePair<string, JsonNode> item3 in jsonObject3)
		{
			CleanEquipment(item3.Value as JsonObject);
		}
	}
}
