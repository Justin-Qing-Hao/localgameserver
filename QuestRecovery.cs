using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class QuestRecovery
{

	private static readonly Dictionary<string, JsonObject> Tables = new Dictionary<string, JsonObject>();

	private static object Field(object state, string name)
	{
		return state.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(state);
	}

	private static object Call(object state, string name, object[] args)
	{
		return state.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(state, args);
	}

	private static int N(JsonNode node, int fallback = -1)
	{
		decimal result;
		return (node != null && decimal.TryParse(node.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
	}

	private static JsonObject Info(object state)
	{
		return Field(state, "info") as JsonObject;
	}

	private static JsonArray Quests(object state)
	{
		return (Info(state)?["task"] as JsonObject)?["quest"] as JsonArray;
	}

	private static JsonObject Find(JsonArray array, int id)
	{
		if (array != null)
		{
			foreach (JsonNode item in array)
			{
				if (item is JsonObject jsonObject && N(jsonObject["id"]) == id)
				{
					return jsonObject;
				}
			}
		}
		return null;
	}

	private static string ActiveIdentity(object state)
	{
		JsonObject jsonObject = Field(state, "user") as JsonObject;
		JsonArray jsonArray = jsonObject?["records"] as JsonArray;
		int num = N(jsonObject?["__activeSlot"]);
		if (jsonArray == null || num < 0 || num >= jsonArray.Count || !(jsonArray[num] is JsonObject jsonObject2) || N(jsonObject2["status"]) != 1 || !(Info(state)?["p1"] is JsonObject))
		{
			return null;
		}
		return num.ToString(CultureInfo.InvariantCulture) + ":" + (jsonObject2["__dataId"]?.ToString() ?? jsonObject2["_id"]?.ToString());
	}

	private static JsonObject Config(object state)
	{
		string fullPath = Path.GetFullPath(Path.Combine(Path.GetDirectoryName((string)Field(state, "path")), "..", "..", "config", "game-config", "TaskType.json"));
		lock (Tables)
		{
			if (!Tables.TryGetValue(fullPath, out var value))
			{
				value = JsonNode.Parse(File.ReadAllText(fullPath)) as JsonObject;
				if (value == null)
				{
					throw new InvalidDataException("任务配置格式无效：TaskType.json");
				}
				Tables.Add(fullPath, value);
			}
			return value;
		}
	}

	private static JsonObject Eligible(JsonObject table, JsonObject quest)
	{
		if (quest == null)
		{
			return null;
		}
		if (!(table[N(quest["id"]).ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) || N(jsonObject["label"]) != 0 || N(jsonObject["taskClass"]) != 0 || N(jsonObject["taskType"]) != 0 || N(jsonObject["isRepeat"]) != 0 || N(jsonObject["isReset"]) != 0 || N(jsonObject["targetNum"]) != 1 || N(jsonObject["dungeonId"]) <= 0 || N(jsonObject["targetId"]) != N(jsonObject["dungeonId"]))
		{
			return null;
		}
		return jsonObject;
	}

	private static int Reconcile(object state)
	{
		if (ActiveIdentity(state) == null)
		{
			return 0;
		}
		JsonArray jsonArray = Quests(state);
		JsonArray jsonArray2 = Info(state)["dungeon"] as JsonArray;
		if (jsonArray == null || jsonArray2 == null)
		{
			return 0;
		}
		JsonObject table = Config(state);
		int num = 0;
		foreach (JsonNode item in jsonArray)
		{
			JsonObject jsonObject = item as JsonObject;
			int num2 = N(jsonObject?["status"]);
			if (num2 != 1 && num2 != 2)
			{
				continue;
			}
			JsonObject jsonObject2 = Eligible(table, jsonObject);
			if (jsonObject2 != null && N(Find(jsonArray2, N(jsonObject2["dungeonId"]))?["passNum"], 0) > 0)
			{
				string text = N(jsonObject2["targetId"]).ToString(CultureInfo.InvariantCulture);
				JsonObject jsonObject3 = jsonObject["progress"] as JsonObject;
				if (num2 != 2 || jsonObject3 == null || jsonObject3.Count != 1 || N(jsonObject3[text]) != 1)
				{
					jsonObject["status"] = 2;
					jsonObject["progress"] = new JsonObject { [text] = 1 };
					num++;
				}
			}
		}
		if (num > 0)
		{
			Call(state, "SyncQuestAlias", Array.Empty<object>());
		}
		return num;
	}

	internal static void Normalize(object state)
	{
		Reconcile(state);
	}

	private static JsonObject Error(string text)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = text,
			["error"] = text
		};
	}

	private static void RefreshOne(object state, JsonNode node)
	{
		if (node is JsonObject jsonObject && Eligible(Config(state), jsonObject) != null)
		{
			JsonObject jsonObject2 = Find(Quests(state), N(jsonObject["id"]));
			if (jsonObject2 != null)
			{
				jsonObject["status"] = jsonObject2["status"]?.DeepClone();
				jsonObject["progress"] = jsonObject2["progress"]?.DeepClone();
			}
		}
	}

	private static void RefreshList(object state, JsonNode node)
	{
		if (!(node is JsonArray jsonArray))
		{
			return;
		}
		foreach (JsonNode item in jsonArray)
		{
			RefreshOne(state, item);
		}
	}

	private static void RefreshResponse(object state, JsonObject result)
	{
		RefreshOne(state, result["quest"]);
		RefreshList(state, result["newQuest"]);
		if (result["info"] is JsonObject jsonObject)
		{
			RefreshList(state, jsonObject["quest"]);
			RefreshList(state, (jsonObject["task"] as JsonObject)?["quest"]);
		}
		if (!(result["__storyEvents"] is JsonArray jsonArray))
		{
			return;
		}
		foreach (JsonNode item in jsonArray)
		{
			JsonObject jsonObject2 = item as JsonObject;
			string text = jsonObject2?["route"]?.ToString();
			if (text == "onQuestNew" || text == "onQuestFinish")
			{
				RefreshList(state, jsonObject2["data"]);
			}
		}
	}

	private static void AppendChanges(object state, JsonObject result, JsonArray before)
	{
		JsonArray jsonArray = result["__storyEvents"] as JsonArray;
		JsonArray jsonArray2 = new JsonArray();
		foreach (JsonNode item in Quests(state) ?? new JsonArray())
		{
			if (!(item is JsonObject jsonObject) || N(jsonObject["status"]) != 2 || Eligible(Config(state), jsonObject) == null)
			{
				continue;
			}
			JsonObject jsonObject2 = Find(before, N(jsonObject["id"]));
			if (jsonObject2 != null && N(jsonObject2["status"]) == 2 && JsonNode.DeepEquals(jsonObject2["progress"], jsonObject["progress"]))
			{
				continue;
			}
			bool flag = false;
			if (jsonArray != null)
			{
				foreach (JsonNode item2 in jsonArray)
				{
					JsonObject jsonObject3 = item2 as JsonObject;
					if (jsonObject3?["route"]?.ToString() == "onQuestFinish" && Find(jsonObject3["data"] as JsonArray, N(jsonObject["id"])) != null)
					{
						flag = true;
					}
				}
			}
			if (!flag)
			{
				jsonArray2.Add(jsonObject.DeepClone());
			}
		}
		if (jsonArray2.Count != 0)
		{
			if (jsonArray == null)
			{
				jsonArray = (JsonArray)(result["__storyEvents"] = new JsonArray());
			}
			jsonArray.Add(new JsonObject
			{
				["route"] = "onQuestFinish",
				["data"] = jsonArray2
			});
		}
	}

	internal static JsonObject Handle(object state, string route, JsonObject payload)
	{
		string text = ActiveIdentity(state);
		JsonArray before = Quests(state)?.DeepClone() as JsonArray;
		JsonObject jsonObject = null;
		if (text != null && (route == "scene.questHandler.acceptQuest" || route == "scene.questHandler.commitQuest"))
		{
			if (Reconcile(state) > 0)
			{
				Call(state, "Save", Array.Empty<object>());
			}
			JsonObject jsonObject2 = Find(Quests(state), N(payload?["qId"], 2));
			if (Eligible(Config(state), jsonObject2) != null)
			{
				int num = N(jsonObject2["status"]);
				if (route == "scene.questHandler.acceptQuest" && num == 3)
				{
					return Error("该主线任务已领取奖励，无需重复接取");
				}
				if (route == "scene.questHandler.acceptQuest" && (num == 1 || num == 2))
				{
					jsonObject = new JsonObject
					{
						["code"] = 200,
						["quest"] = jsonObject2.DeepClone()
					};
				}
				if (route == "scene.questHandler.commitQuest" && num != 2)
				{
					return Error((num == 3) ? "该主线任务奖励已领取" : "任务尚未完成");
				}
			}
		}
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)Call(state, "HandleCoreBeforeQuestRecovery", new object[2] { route, payload });
		}
		if (jsonObject == null || N(jsonObject["code"]) != 200 || ActiveIdentity(state) == null)
		{
			return jsonObject;
		}
		if (Reconcile(state) > 0)
		{
			Call(state, "Save", Array.Empty<object>());
		}
		RefreshResponse(state, jsonObject);
		if (text != null && text == ActiveIdentity(state) && route != "connector.entryHandler.entry")
		{
			AppendChanges(state, jsonObject, before);
		}
		return jsonObject;
	}
}
