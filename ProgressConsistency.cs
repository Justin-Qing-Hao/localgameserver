using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class ProgressConsistency
{

	private static readonly Dictionary<string, JsonObject> Tables = new Dictionary<string, JsonObject>();

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string n, object v)
	{
		s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, v);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static JsonObject User(object s)
	{
		return (JsonObject)Field(s, "user");
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static bool Yes(JsonNode n)
	{
		return n?.ToString() == "true" || N(n) == 1;
	}

	private static JsonObject Error(string t)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = t,
			["error"] = t
		};
	}

	private static JsonObject Table(object s, string n)
	{
		string fullPath = Path.GetFullPath(Path.Combine(Path.GetDirectoryName((string)Field(s, "path")), "..", "..", "config", "game-config", n + ".json"));
		lock (Tables)
		{
			if (!Tables.TryGetValue(fullPath, out var value))
			{
				value = (JsonObject)JsonNode.Parse(File.ReadAllText(fullPath));
				Tables[fullPath] = value;
			}
			return value;
		}
	}

	private static JsonObject Record(object s)
	{
		JsonArray jsonArray = User(s)?["records"] as JsonArray;
		int num = N(User(s)?["__activeSlot"], -1);
		return (jsonArray != null && num >= 0 && num < jsonArray.Count) ? (jsonArray[num] as JsonObject) : null;
	}

	private static bool Contains(JsonNode list, int id)
	{
		string[] array = (list?.ToString() ?? "").Split(';');
		foreach (string text in array)
		{
			if (text == id.ToString())
			{
				return true;
			}
		}
		return false;
	}

	private static JsonObject Parse(JsonNode v)
	{
		if (v is JsonObject jsonObject)
		{
			return (JsonObject)jsonObject.DeepClone();
		}
		if (v is JsonValue)
		{
			try
			{
				return JsonNode.Parse(v.ToString()) as JsonObject;
			}
			catch
			{
			}
		}
		return null;
	}

	private static bool Allowed(JsonObject role, JsonObject cfg, int id)
	{
		if (!(cfg["skills"]?[id.ToString()] is JsonObject jsonObject))
		{
			return true;
		}
		int num = N(jsonObject["skillType"]);
		if (num != 1)
		{
			return true;
		}
		return N(role["skill"]?[id.ToString()]) > 0 && Contains(cfg["roles"]?[N(role["charId"]).ToString()]?["skills"], id);
	}

	private static JsonObject CleanKeys(JsonObject role, JsonObject keys, JsonObject cfg)
	{
		JsonObject jsonObject = new JsonObject();
		if (keys != null)
		{
			foreach (KeyValuePair<string, JsonNode> key in keys)
			{
				if (Allowed(role, cfg, N(key.Value, -1)))
				{
					jsonObject[key.Key] = key.Value?.DeepClone();
				}
			}
		}
		return jsonObject;
	}

	private static JsonObject Snapshot(JsonObject keys, JsonObject cfg)
	{
		JsonObject jsonObject = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> key in keys)
		{
			int num = N(key.Value);
			if (num > 0)
			{
				bool flag = cfg["skills"]?[num.ToString()] != null;
				jsonObject[key.Key] = new JsonObject
				{
					["acname"] = key.Key,
					["skid"] = (flag ? num : (-1)),
					["itemId"] = (flag ? (-1) : num)
				};
			}
		}
		return jsonObject;
	}

	internal static void Bind(object s, JsonObject role, JsonObject cfg)
	{
		JsonObject jsonObject = CleanKeys(role, role["keyboard"] as JsonObject, cfg);
		string[] array = (cfg["roles"]?[N(role["charId"]).ToString()]?["skills"]?.ToString() ?? "").Split(';');
		foreach (string text in array)
		{
			if (int.TryParse(text, out var result) && N(role["skill"]?[text]) > 0)
			{
				switch (N(cfg["skills"]?[text]?["skillType"]))
				{
				case 2:
					jsonObject["SkillPassive"] = result;
					break;
				case 3:
					jsonObject["skillXp"] = result;
					break;
				}
			}
		}
		role["keyboard"] = jsonObject;
		role["takeSkills"] = Snapshot(jsonObject, cfg);
	}

	private static string CacheKey(object s, int index)
	{
		string text = Record(s)?["_id"]?.ToString();
		return string.IsNullOrEmpty(text) ? null : (text + "-setKeyboard-" + index);
	}

	private static void SyncCache(object s, JsonObject role, int index)
	{
		string text = CacheKey(s, index);
		if (text != null)
		{
			JsonObject jsonObject = Info(s)["clientStore"] as JsonObject;
			if (jsonObject == null)
			{
				jsonObject = new JsonObject();
				Info(s)["clientStore"] = jsonObject;
			}
			JsonNode jsonNode = role["keyboard"]?.DeepClone();
			if (jsonObject[text] is JsonValue)
			{
				jsonObject[text] = jsonNode?.ToJsonString();
			}
			else
			{
				jsonObject[text] = jsonNode;
			}
		}
	}

	private static int CountBits(int n)
	{
		int num = 0;
		while (n > 0)
		{
			num += n & 1;
			n >>= 1;
		}
		return num;
	}

	private static int StarMask(object s, int mid)
	{
		// Nightmare stages use the same completion, time and HP bits as elite stages.
		if (mid is >= 40010 and <= 40270 && mid % 10 == 0) return 7;
		return N(Table(s, "LocalProgressRules")["starMasks"]?[mid.ToString()]);
	}

	private static void RepairRecord(object s, JsonObject r)
	{
		int num = StarMask(s, N(r["id"]));
		if (num == 0 || N(r["passNum"]) <= 0)
		{
			return;
		}
		int num2 = N(r["star"]);
		int num3 = N(r["starInfo"]);
		if (num2 > 0 && num3 == 0)
		{
			if (num2 == CountBits(num))
			{
				r["starInfo"] = num;
			}
			else if ((num & 1) != 0)
			{
				r["starInfo"] = 1;
			}
		}
	}

	internal static void Normalize(object s)
	{
		JsonObject jsonObject = Info(s);
		if (jsonObject == null || Record(s) == null)
		{
			return;
		}
		JsonObject cfg = Table(s, "LocalSkillRules");
		for (int i = 0; i < 2; i++)
		{
			if (jsonObject[(i == 0) ? "p1" : "p2"] is JsonObject jsonObject2)
			{
				string text = jsonObject2["keyboard"]?.ToJsonString();
				string text2 = jsonObject2["takeSkills"]?.ToJsonString();
				Bind(s, jsonObject2, cfg);
				SyncCache(s, jsonObject2, i);
				if (i == 0 && (text != jsonObject2["keyboard"]?.ToJsonString() || text2 != jsonObject2["takeSkills"]?.ToJsonString()))
				{
					Call(s, "SaveActiveRoleLoadout", new object[1] { jsonObject2 });
				}
			}
		}
		if (!(jsonObject["dungeon"] is JsonArray jsonArray))
		{
			return;
		}
		foreach (JsonNode item in jsonArray)
		{
			if (item is JsonObject r)
			{
				RepairRecord(s, r);
			}
		}
	}

	internal static JsonObject SaveKeyboard(object s, JsonObject p)
	{
		int num = N(p["index"]);
		if (num < 0 || num > 1 || Record(s) == null)
		{
			return Error("请先选择有效角色");
		}
		JsonObject jsonObject = Info(s)[(num == 0) ? "p1" : "p2"] as JsonObject;
		JsonObject jsonObject2 = Parse(p["keyBoard"] ?? p["keyboard"] ?? p["data"]);
		if (jsonObject == null || jsonObject2 == null)
		{
			return Error("快捷键数据无效");
		}
		jsonObject["keyboard"] = CleanKeys(jsonObject, jsonObject2, Table(s, "LocalSkillRules"));
		Bind(s, jsonObject, Table(s, "LocalSkillRules"));
		SyncCache(s, jsonObject, num);
		if (num == 0)
		{
			Call(s, "SaveActiveRoleLoadout", new object[1] { jsonObject });
		}
		Call(s, "Save", Array.Empty<object>());
		return new JsonObject
		{
			["code"] = 200,
			["index"] = num,
			["keyboard"] = jsonObject["keyboard"].DeepClone()
		};
	}

	internal static void SaveClientStore(object s, JsonObject p)
	{
		string text = p["key"]?.ToString();
		if (string.IsNullOrWhiteSpace(text))
		{
			return;
		}
		JsonObject jsonObject = Info(s)["clientStore"] as JsonObject;
		if (jsonObject == null)
		{
			jsonObject = new JsonObject();
			Info(s)["clientStore"] = jsonObject;
		}
		if (text.StartsWith("null-", StringComparison.Ordinal))
		{
			jsonObject.Remove(text);
		}
		else if (text.Contains("-setKeyboard-", StringComparison.Ordinal))
		{
			for (int i = 0; i < 2; i++)
			{
				if (!(text == CacheKey(s, i)))
				{
					continue;
				}
				JsonObject jsonObject2 = Info(s)[(i == 0) ? "p1" : "p2"] as JsonObject;
				JsonObject jsonObject3 = Parse(p["value"]);
				if (jsonObject2 != null && jsonObject3 != null)
				{
					jsonObject2["keyboard"] = CleanKeys(jsonObject2, jsonObject3, Table(s, "LocalSkillRules"));
					Bind(s, jsonObject2, Table(s, "LocalSkillRules"));
					jsonObject[text] = ((p["value"] is JsonValue) ? JsonValue.Create(jsonObject2["keyboard"].ToJsonString()) : jsonObject2["keyboard"].DeepClone());
					if (i == 0)
					{
						Call(s, "SaveActiveRoleLoadout", new object[1] { jsonObject2 });
					}
				}
				break;
			}
		}
		else
		{
			jsonObject[text] = p["value"]?.DeepClone();
		}
	}

	private static JsonObject Find(JsonArray a, int id)
	{
		if (a != null)
		{
			foreach (JsonNode item in a)
			{
				if (item is JsonObject jsonObject && N(jsonObject["id"]) == id)
				{
					return jsonObject;
				}
			}
		}
		return null;
	}

	private static JsonArray CompleteQuests(object s, int mid)
	{
		JsonArray jsonArray = new JsonArray();
		if (!(Info(s)["task"]?["quest"] is JsonArray jsonArray2))
		{
			return jsonArray;
		}
		JsonObject jsonObject = Table(s, "TaskType");
		foreach (JsonNode item in jsonArray2)
		{
			if (item is JsonObject jsonObject2 && N(jsonObject2["status"]) == 1 && jsonObject[N(jsonObject2["id"]).ToString()] is JsonObject jsonObject3 && N(jsonObject3[QuestRecovery.TowerBranch(jsonObject3) ? "targetId" : "dungeonId"], -1) == mid)
			{
				int num = N(jsonObject3["taskType"], -1);
				if (num == 0 || (num == 3 && mid == 1001))
				{
					jsonObject2["status"] = 2;
					jsonObject2["progress"] = new JsonObject { [num == 0 ? mid.ToString() : "1"] = 1 };
					jsonArray.Add(jsonObject2.DeepClone());
				}
			}
		}
		Call(s, "SyncQuestAlias", Array.Empty<object>());
		return jsonArray;
	}

	internal static void RecordWin(object s, int mid, int star, int bits)
	{
		JsonArray jsonArray = Info(s)["dungeon"] as JsonArray;
		if (jsonArray == null)
		{
			jsonArray = new JsonArray();
			Info(s)["dungeon"] = jsonArray;
		}
		JsonObject jsonObject = Find(jsonArray, mid);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["id"] = mid,
				["passNum"] = 0,
				["dailyCount"] = 0,
				["allCount"] = 0,
				["star"] = 0,
				["starInfo"] = 0
			};
			jsonArray.Add(jsonObject);
		}
		RepairRecord(s, jsonObject);
		checked
		{
			jsonObject["passNum"] = N(jsonObject["passNum"]) + 1;
			jsonObject["allCount"] = N(jsonObject["allCount"]) + 1;
			int num = N(jsonObject["star"]);
			int n = N(jsonObject["starInfo"]);
			if (star > num || (star == num && CountBits(n) < num && CountBits(bits) >= star))
			{
				jsonObject["star"] = star;
				jsonObject["starInfo"] = bits;
			}
		}
	}

	private static bool Claimed(JsonArray a, int index)
	{
		foreach (JsonNode item in a)
		{
			if (N(item, -1) == index)
			{
				return true;
			}
		}
		return false;
	}

	internal static JsonObject Finish(object s, JsonObject p)
	{
		return StageSessionGuard.Finish(s, p);
	}

	internal static JsonObject Route(GameState s, string route, JsonObject p)
	{
		if (route != "scene.copyHandler.tutorialComplete")
		{
			return null;
		}
		if (N(p["mid"], -1) != 1001)
		{
			return Error("新手关标识无效");
		}
		if (!(Field(s, "activeCopy") is JsonObject jsonObject))
		{
			return (N(Find(Info(s)["dungeon"] as JsonArray, 1001)?["passNum"]) > 0) ? new JsonObject
			{
				["code"] = 200,
				["alreadyCompleted"] = true
			} : Error("没有进行中的新手关");
		}
		if (N(jsonObject["mid"]) != 1001)
		{
			return Error("当前关卡不是新手关");
		}
		JsonObject jsonObject2 = (JsonObject)p.DeepClone();
		jsonObject2["win"] = true;
		jsonObject2["star"] = 0;
		jsonObject2["starInfo"] = 0;
		return StageContract.Finish(s, jsonObject2);
	}

	internal static JsonObject FinishBeforeSessionGuard(object P_0, JsonObject P_1)
	{
		if (!(Field(P_0, "activeCopy") is JsonObject jsonObject))
		{
			return Error("没有进行中的关卡，未重复结算");
		}
		int mid = ((GameState)P_0).StageParent(N(jsonObject["mid"], -1));
		if (P_1["rnd"] != null && N(P_1["rnd"], int.MinValue) != (N(jsonObject["serverRnd"]) ^ N(jsonObject["rnd"])))
		{
			return Error("关卡结算标识不匹配");
		}
		bool flag = Yes(P_1["win"]);
		int num = StarMask(P_0, mid);
		int num2 = (flag ? (N(P_1["starInfo"]) & num) : 0);
		int num3 = CountBits(num2);
		if (flag && num != 0 && ((num2 & 1) == 0 || N(P_1["star"], -1) != num3))
		{
			return Error("关卡星级数据不一致，未结算");
		}
		JsonObject v = (JsonObject)jsonObject.DeepClone();
		try
		{
			JsonArray jsonArray = new JsonArray();
			int num4 = 0;
			int num5 = 0;
			JsonArray jsonArray2 = (jsonObject["drops"] as JsonArray) ?? new JsonArray();
			JsonArray jsonArray3 = (jsonObject["claimed"] as JsonArray) ?? new JsonArray();
			if (jsonObject["claimed"] == null)
			{
				jsonObject["claimed"] = jsonArray3;
			}
			if (flag)
			{
				for (int i = 0; i < jsonArray2.Count; i++)
				{
					if (Claimed(jsonArray3, i) || !(jsonArray2[i] is JsonObject jsonObject2))
					{
						continue;
					}
					JsonObject jsonObject3 = (JsonObject)Call(P_0, "ApplyDropGive", new object[1] { jsonObject2 });
					jsonArray.Add(jsonObject3);
					jsonArray3.Add(i);
					checked
					{
						if (jsonObject3["type"]?.ToString() == "coin")
						{
							if (jsonObject3["subType"]?.ToString() == "exp")
							{
								num4 += N(jsonObject3["count"]);
							}
							if (jsonObject3["subType"]?.ToString() == "spirit")
							{
								num5 += N(jsonObject3["count"]);
							}
						}
					}
				}
				((GameState)P_0).ShareStageExperience(jsonArray);
				if (mid is not (700101 or 700201 or 700301)) RecordWin(P_0, mid, num3, num2);
				((GameState)P_0).SpendStageRun(mid);
			}
			JsonArray jsonArray4 = (flag && mid is not (700101 or 700201 or 700301) ? CompleteQuests(P_0, mid) : new JsonArray());
			for (int j = 0; j < 2; j++)
			{
				if (Info(P_0)[(j == 0) ? "p1" : "p2"] is JsonObject jsonObject4)
				{
					jsonObject4["hp"] = jsonObject4["hpMax"]?.DeepClone();
					jsonObject4["mp"] = jsonObject4["mpMax"]?.DeepClone();
					if (j == 0)
					{
						Call(P_0, "SaveActiveRoleLoadout", new object[1] { jsonObject4 });
						Call(P_0, "UpdateActiveRecordSummary", new object[1] { jsonObject4 });
					}
				}
			}
			Set(P_0, "activeCopy", null);
			Call(P_0, "Save", Array.Empty<object>());
			JsonObject jsonObject5 = new JsonObject
			{
				["code"] = 200,
				["isWin"] = flag,
				["win"] = (flag ? 1 : 0),
				["star"] = num3,
				["starInfo"] = num2,
				["exp"] = num4,
				["money"] = num5,
				["yuanbao"] = 0,
				["items"] = jsonArray,
				["drops"] = (flag ? jsonArray2.DeepClone() : new JsonArray())
			};
			if (jsonArray4.Count > 0)
			{
				jsonObject5["__storyEvents"] = new JsonArray(new JsonObject
				{
					["route"] = "onQuestFinish",
					["data"] = jsonArray4
				});
			}
			return jsonObject5;
		}
		catch
		{
			Set(P_0, "activeCopy", v);
			throw;
		}
	}
}
