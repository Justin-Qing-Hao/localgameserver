using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject PutOnEquip(JsonObject payload)
	{
		string entityId = ReadString(payload, "entityId", string.Empty);
		JsonObject? item = FindItemByEntityId(entityId);
		if (item != null && ReadString(item, "type", string.Empty) == "fashion")
		{
			item["baoZhuLv"] = ReadInt(info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
		}
		JsonObject result = EquipmentContract.Put(this, payload);
		if (ReadInt(result,"code",0)==200 && item?["type"]?.ToString()=="fashion" &&
			info["p"+(ReadInt(payload,"index",0)+1)] is JsonObject role)
			role["showFashion"] ??= 1;
		RefreshEquippedFashionBaoZhu();
		Save();
		return result;
	}

	private JsonObject TakeOffEquip(JsonObject payload)
	{
		JsonObject result = EquipmentContract.Take(this, payload);
		RefreshEquippedFashionBaoZhu();
		Save();
		return result;
	}

	private void EnsureTitleState()
	{
		ClientTitleCompatibility.CleanInfo(info);
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		info["bag"] = jsonObject;
		JsonObject jsonObject2 = (JsonObject)(jsonObject["title"] = jsonObject["title"]?.AsObject() ?? new JsonObject());
		if (titleCatalog.MaxTitles.Count == 0)
		{
			DiagnosticLog.Write("[title] Title.json has no usable records; seeding skipped");
		}
		else
		{
			if (ReadInt(info, "localTitleSeededVersion", 0) >= 1)
			{
				return;
			}
			int num = 0;
			int num2 = 0;
			foreach (JsonObject maxTitle in titleCatalog.MaxTitles)
			{
				int series = ReadInt(maxTitle, "series", 0);
				int id = ReadInt(maxTitle, "id", 0);
				if (series <= 0 || id <= 0)
				{
					continue;
				}
				KeyValuePair<string, JsonNode>[] array = jsonObject2.Where((KeyValuePair<string, JsonNode> pair) => pair.Value is JsonObject jsonObject4 && ReadInt(jsonObject4.AsObject(), "series", 0) == series).ToArray();
				JsonObject jsonObject3 = array.Select((KeyValuePair<string, JsonNode> pair) => pair.Value.AsObject()).FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == id) ?? array.Select((KeyValuePair<string, JsonNode> pair) => pair.Value.AsObject()).FirstOrDefault();
				int status = ((jsonObject3 == null) ? (-1) : ReadInt(jsonObject3, "status", -1));
				int equipPNum = ((jsonObject3 != null) ? ReadInt(jsonObject3, "equipPNum", 0) : 0);
				string text = ((jsonObject3 == null) ? $"local_title_{id}" : ReadString(jsonObject3, "entityId", $"local_title_{id}"));
				KeyValuePair<string, JsonNode>[] array2 = array;
				foreach (KeyValuePair<string, JsonNode> keyValuePair in array2)
				{
					jsonObject2.Remove(keyValuePair.Key);
				}
				JsonObject title = (JsonObject)(jsonObject2[text] = CreateTitleItem(maxTitle, text, status, equipPNum));
				if (jsonObject3 == null)
				{
					num++;
				}
				else if (ReadInt(jsonObject3, "id", 0) != id)
				{
					num2++;
				}
				UpdateEquippedTitle(info["p1"]?.AsObject(), series, title);
				UpdateEquippedTitle(info["p2"]?.AsObject(), series, title);
				if (!(info["roleLoadouts"] is JsonObject source))
				{
					continue;
				}
				foreach (JsonObject item in source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>())
				{
					UpdateEquippedTitle(item, series, title);
				}
			}
			info["localTitleSeededVersion"] = 1;
			DiagnosticLog.Write($"[title] seeded max titles={num}, upgraded={num2}, total={jsonObject2.Count}, version={1}");
		}
	}

	private static JsonObject CreateTitleItem(JsonObject configured, string entityId, int status, int equipPNum)
	{
		JsonObject jsonObject = configured.DeepClone().AsObject();
		jsonObject["id"] = ReadInt(configured, "id", 0);
		jsonObject["entityId"] = entityId;
		jsonObject["type"] = ReadString(configured, "type", "title");
		jsonObject["part"] = ReadString(configured, "part", "title");
		jsonObject["index"] = 0;
		jsonObject["count"] = 1;
		jsonObject["status"] = status;
		jsonObject["equipPNum"] = equipPNum;
		return jsonObject;
	}

	private static void UpdateEquippedTitle(JsonObject? player, int series, JsonObject title)
	{
		if (player?["equipments"] is JsonObject jsonObject && jsonObject["title"] is JsonObject obj && ReadInt(obj, "series", 0) == series)
		{
			JsonObject jsonObject2 = title.DeepClone().AsObject();
			jsonObject2["status"] = 1;
			jsonObject2["equipPNum"] = ReadInt(obj, "equipPNum", 1);
			jsonObject["title"] = jsonObject2;
		}
	}

	private JsonObject? FindTitleById(int id)
	{
		if (id <= 0 || !(info["bag"]?["title"] is JsonObject source))
		{
			return null;
		}
		return source.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == id);
	}

	private static JsonObject? FindPlayerByNumber(JsonObject info, int pNum)
	{
		if (pNum == 2 && info["p2"] is JsonObject result)
		{
			return result;
		}
		return info["p1"]?.AsObject();
	}

	private JsonObject ActivateTitle(JsonObject payload)
	{
		int id = ReadInt(payload, "id", 0);
		if (!titleCatalog.TryGet(id, out JsonObject value))
		{
			return Error(404, $"Title {id} was not found in Title.json");
		}
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		info["bag"] = jsonObject;
		JsonObject jsonObject2 = (JsonObject)(jsonObject["title"] = jsonObject["title"]?.AsObject() ?? new JsonObject());
		int series = ReadInt(value, "series", 0);
		KeyValuePair<string, JsonNode>[] array = jsonObject2.Where((KeyValuePair<string, JsonNode> pair) => pair.Value is JsonObject jsonObject4 && ReadInt(jsonObject4.AsObject(), "series", 0) == series).ToArray();
		JsonObject jsonObject3 = array.Select((KeyValuePair<string, JsonNode> pair) => pair.Value.AsObject()).FirstOrDefault((JsonObject item) => ReadInt(item, "id", 0) == id);
		if (jsonObject3 == null)
		{
			KeyValuePair<string, JsonNode>[] array2 = array;
			foreach (KeyValuePair<string, JsonNode> keyValuePair in array2)
			{
				jsonObject2.Remove(keyValuePair.Key);
			}
			jsonObject3 = CreateTitleItem(value, $"local_title_{id}", -1, 0);
			jsonObject2[ReadString(jsonObject3, "entityId", $"local_title_{id}")] = jsonObject3;
		}
		JsonObject result = new JsonObject
		{
			["code"] = 200,
			["id"] = id,
			["pNum"] = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2),
			["title"] = jsonObject3.DeepClone(),
			["buffs"] = info["buffs"]?.DeepClone() ?? new JsonArray()
		};
		Save();
		return result;
	}

	private JsonObject EquipTitle(JsonObject payload)
	{
		int num = ReadInt(payload, "id", 0);
		int num2 = Math.Clamp(ReadInt(payload, "pNum", 1), 1, 2);
		JsonObject jsonObject = FindTitleById(num);
		JsonObject jsonObject2 = FindPlayerByNumber(info, num2);
		if (jsonObject == null || jsonObject2 == null)
		{
			return Error(404, $"Title {num} is not active");
		}
		JsonObject jsonObject3 = (JsonObject)(jsonObject2["equipments"] = jsonObject2["equipments"]?.AsObject() ?? new JsonObject());
		bool flag = ReadInt(payload, "unEquip", 0) == 1;
		JsonObject jsonObject4 = new JsonObject
		{
			["code"] = 200,
			["id"] = num,
			["pNum"] = num2,
			["status"] = (flag ? 1 : 0),
			["buffs"] = info["buffs"]?.DeepClone() ?? new JsonArray()
		};
		if (flag)
		{
			if (jsonObject3["title"] is JsonObject obj)
			{
				int num3 = ReadInt(obj, "id", 0);
				if (num3 > 0 && num3 != num)
				{
					JsonObject jsonObject5 = FindTitleById(num3);
					if (jsonObject5 != null)
					{
						jsonObject5["status"] = -1;
						jsonObject5["equipPNum"] = 0;
					}
					jsonObject4["oldTitleId"] = num3;
				}
			}
			jsonObject["status"] = 1;
			jsonObject["equipPNum"] = num2;
			jsonObject3["title"] = jsonObject.DeepClone();
			jsonObject4["equipTitle"] = jsonObject.DeepClone();
		}
		else
		{
			if (jsonObject3["title"] is JsonObject obj2)
			{
				int id = ReadInt(obj2, "id", 0);
				JsonObject jsonObject6 = FindTitleById(id);
				if (jsonObject6 != null)
				{
					jsonObject6["status"] = -1;
					jsonObject6["equipPNum"] = 0;
				}
			}
			jsonObject["status"] = -1;
			jsonObject["equipPNum"] = 0;
			jsonObject3["title"] = -1;
		}
		jsonObject4["title"] = jsonObject.DeepClone();
		SaveActiveRoleLoadout(jsonObject2);
		Save();
		return jsonObject4;
	}

}
