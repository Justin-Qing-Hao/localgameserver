using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	internal IEnumerable<JsonObject> OwnedWings()
	{
		if (info["bag"]?["wing"] is JsonObject bag)
			foreach (var entry in bag)
				if (entry.Value is JsonObject wing) yield return wing;
		foreach (string key in new[] { "p1", "p2" })
			if (info[key]?["equipments"]?["wing"] is JsonObject worn) yield return worn;
	}

	internal void NormalizeFeather(JsonObject feather)
	{
		JsonObject jsonObject = FeatureRow("Feather", ReadInt(feather, "id", 0));
		if (jsonObject != null)
		{
			feather["type"] = "feather";
			feather["part"] = "feather";
			feather["quality"] = ReadInt(jsonObject, "quality", 1);
			feather["resourceId"] = ReadInt(jsonObject, "resourceId", 0);
			feather["count"] = 1;
		}
	}

	internal void RollFeatherAttributes(JsonObject feather, JsonObject rule, bool vip, HashSet<string> locked)
	{
		string[] array = EquipmentAttributeNames.Where((string k) => rule[k] != null && !locked.Contains(k)).ToArray();
		int count = Math.Clamp(ReadInt(rule, "attributeNum", 1) - locked.Count, 0, array.Length);
		string[] equipmentAttributeNames = EquipmentAttributeNames;
		foreach (string text in equipmentAttributeNames)
		{
			if (!locked.Contains(text))
			{
				feather[text] = 0;
			}
		}
		foreach (string item in array.OrderBy((string _) => Random.Shared.Next()).Take(count))
		{
			int[] array2 = ItemModule.ParseIntRange(ReadString(rule, (vip && rule[item + "_VIP"] != null) ? (item + "_VIP") : item, "0;0"), ';');
			int num2 = ((array2.Length != 0) ? Math.Max(0, array2[0]) : 0);
			int num3 = ((array2.Length > 1) ? Math.Max(num2, array2[1]) : num2);
			feather[item] = WashLimits.Roll(feather, item, num2, num3);
		}
	}

	internal void SyncFeatherDaily()
	{
		string text = DateTime.UtcNow.AddHours(8.0).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
		if (ReadString(info, "featherWashDay", "") != text)
		{
			info["featherWashDay"] = text;
			info["freeFeatherWashUsed"] = 0;
		}
		if (!(info["everyDaySetting"] is JsonObject))
		{
			info["everyDaySetting"] = new JsonObject();
		}
		info["everyDaySetting"]["featherResetNum"] = ReadInt(info, "freeFeatherWashUsed", 0);
	}

}
