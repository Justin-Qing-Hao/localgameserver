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

	internal static bool TowerBranch(JsonObject row)
	{
		return N(row["id"]) is >= 1101 and <= 1109 or >= 1111 and <= 1120 or >= 1130 and <= 1136 or 1307 or 1309 or 1314;
	}

	internal static bool StageBranch(JsonObject row)
	{
		if (N(row["id"]) == 1306) return true;
		return N(row["label"]) == 1 && N(row["taskClass"]) == 1 &&
			(TowerBranch(row) || N(row["dungeonId"]) is >= 30000 and < 50000) && N(row["taskType"]) == 0;
	}

	private static JsonObject Eligible(JsonObject table, JsonObject quest)
	{
		if (quest == null)
		{
			return null;
		}
		if (!(table[N(quest["id"]).ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) || (!StageBranch(jsonObject) && (N(jsonObject["label"]) != 0 || N(jsonObject["taskClass"]) != 0)) || N(jsonObject["taskType"]) != 0 || N(jsonObject["isRepeat"]) != 0 || N(jsonObject["isReset"]) != 0 || (N(jsonObject["targetNum"]) != 1 && N(jsonObject["id"]) is not (1307 or 1309 or 1314)) || N(jsonObject["dungeonId"]) <= 0 || (!TowerBranch(jsonObject) && N(jsonObject["targetId"]) != N(jsonObject["dungeonId"])))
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
		// Follow the configured chains, including stages completed before an earlier reward was claimed.
		var passed = new HashSet<int>();
		foreach (var record in jsonArray2)
			if (N(record?["passNum"], 0) > 0) passed.Add(N(record["id"]));
		var known = new Dictionary<int, JsonObject>();
		foreach (var node in jsonArray)
			if (node is JsonObject quest) known.TryAdd(N(quest["id"]), quest);
		if (passed.Contains(20) && N(Info(state)["p1"]?["level"]) >= 34 && N(known.GetValueOrDefault(1)?["status"]) == 3)
		{
			var wing = known.GetValueOrDefault(1306);
			if (wing == null || N(wing["status"]) < 2)
			{
				if (wing == null)
				{
					wing = new JsonObject { ["id"]=1306, ["taskClass"]=1 };
					jsonArray.Add(wing);
				}
				wing["status"]=2;
				wing["progress"]=new JsonObject { ["1"]=34 };
				num++;
			}
		}
		foreach (int root in new[] { 2, 1001, 1101, 1111, 1201, 1307 })
		{
			if (root == 2 && !known.ContainsKey(2) && N(known.GetValueOrDefault(1)?["status"]) != 3) continue;
			int id = root;
			var visited = new HashSet<int>();
			while (id > 0 && visited.Add(id) && table[id.ToString()] is JsonObject row)
			{
				int mid = N(row["targetId"]);
				if (root != 2 && !StageBranch(row)) break;
				var existing = known.GetValueOrDefault(id);
				bool done = passed.Contains(mid);
				if (id is 1307 or 1309 or 1314)
					done = N(Find(jsonArray2,mid)?["passNum"],0) >= N(row["targetNum"]);
				int required = N(row["perDungeonId"]);
				if (existing == null)
				{
					if (!done && required > 0 && !passed.Contains(required)) break;
					if (TowerBranch(row) && N(row["preTaskId"]) > 0 && N(known.GetValueOrDefault(N(row["preTaskId"]))?["status"]) != 3) break;
					if (N(Info(state)["p1"]?["level"], 1) < N(row["level"], 1)) break;
					jsonArray.Add(new JsonObject { ["id"]=id, ["taskClass"]=N(row["taskClass"],0),
						["status"]=1, ["progress"]=new JsonObject() });
					num++;
				}
				if (!done && N(existing?["status"]) != 3) break;
				id = N(row["nextTaskId"]);
			}
		}
		foreach (JsonNode item in jsonArray)
		{
			JsonObject jsonObject = item as JsonObject;
			int num2 = N(jsonObject?["status"]);
			if (num2 != 1 && num2 != 2)
			{
				continue;
			}
			JsonObject jsonObject2 = Eligible(table, jsonObject);
			if (jsonObject2 != null && passed.Contains(N(jsonObject2["targetId"])))
			{
				string text = N(jsonObject2["targetId"]).ToString(CultureInfo.InvariantCulture);
				if (N(jsonObject2["id"]) is 1307 or 1309 or 1314)
				{
					int target = N(jsonObject2["targetNum"]);
					int wins = Math.Min(target,N(Find(jsonArray2,N(jsonObject2["targetId"]))?["passNum"],0));
					int status = wins >= target ? 2 : 1;
					if (num2 != status || N(jsonObject["progress"]?[text],0) != wins)
					{
						jsonObject["status"]=status;
						jsonObject["progress"]=new JsonObject { [text]=wins };
						num++;
					}
					continue;
				}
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
		// The client must see newly unlocked quests before their completion notifications.
		var added = new JsonArray();
		var table = Config(state);
		var prior = new Dictionary<int, JsonObject>();
		foreach (var node in before ?? new JsonArray())
			if (node is JsonObject old) prior.TryAdd(N(old["id"]), old);
		foreach (JsonNode node in Quests(state) ?? new JsonArray())
		{
			if (node is not JsonObject quest || Eligible(table, quest) == null) continue;
			int id = N(quest["id"]);
			if (prior.ContainsKey(id) || Find(result["newQuest"] as JsonArray, id) != null) continue;
			added.Add(quest.DeepClone());
		}
		if (added.Count > 0)
		{
			jsonArray ??= (JsonArray)(result["__storyEvents"] = new JsonArray());
			jsonArray.Insert(0, new JsonObject { ["route"]="onQuestNew", ["data"]=added });
		}
		JsonArray jsonArray2 = new JsonArray();
		foreach (JsonNode item in Quests(state) ?? new JsonArray())
		{
			if (!(item is JsonObject jsonObject) || Eligible(table, jsonObject) == null)
			{
				continue;
			}
			JsonObject jsonObject2 = prior.GetValueOrDefault(N(jsonObject["id"]));
			// onQuestFinish updates existing client tasks using the supplied status and progress.
			// Newly accepted tasks already carry their initial progress in onQuestNew.
			int status = N(jsonObject["status"]);
			if (status != 2 && !(status == 1 && jsonObject2 != null && N(jsonObject2["status"]) == 1))
				continue;
			if (jsonObject2 != null && N(jsonObject2["status"]) == status && JsonNode.DeepEquals(jsonObject2["progress"], jsonObject["progress"]))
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
					return Error("该任务已领取奖励，无需重复接取");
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
					return Error((num == 3) ? "该任务奖励已领取" : "任务尚未完成");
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
