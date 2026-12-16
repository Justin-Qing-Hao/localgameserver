using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text;
using System.Text.Json.Nodes;

internal static class StoryPrototype
{

	private static object Get(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string n, object v)
	{
		s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, v);
	}

	private static void Invoke(object s, string n, object[] args)
	{
		s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, args);
	}

	private static object Call(object s, string n, object[] args)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, args);
	}

	private static int Num(JsonNode n, int fallback = 0)
	{
		try
		{
			return n?.GetValue<int>() ?? fallback;
		}
		catch
		{
			return fallback;
		}
	}

	private static bool Flag(JsonNode n)
	{
		try
		{
			return n?.GetValue<bool>() ?? false;
		}
		catch
		{
			return false;
		}
	}

	private static JsonObject User(object s)
	{
		return (JsonObject)Get(s, "user");
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Get(s, "info");
	}

	internal static JsonObject ActiveRecord(object s)
	{
		JsonObject jsonObject = User(s);
		JsonArray jsonArray = jsonObject["records"] as JsonArray;
		int num = Num(jsonObject["__activeSlot"], -1);
		return (jsonArray != null && num >= 0 && num < jsonArray.Count) ? (jsonArray[num] as JsonObject) : null;
	}

	internal static bool IsStory(object s)
	{
		return Flag((Get(s, "info") is JsonObject jsonObject) ? jsonObject["__storyMode"] : null) || Flag(ActiveRecord(s)?["__storyMode"]);
	}

	internal static bool IsStoryInfo(JsonObject info)
	{
		return Flag(info?["__storyMode"]);
	}

	private static JsonObject GetConfig(object s, string file, string key)
	{
		string path = (string)Get(s, "path");
		string fullPath = Path.GetFullPath(Path.Combine(Path.GetDirectoryName(path), "..", "..", "config", "game-config", file + ".json"));
		return JsonNode.Parse(File.ReadAllText(fullPath))[key] as JsonObject;
	}

	private static bool IsMainCopy(object s, int mid)
	{
		string path = (string)Get(s, "path");
		string fullPath = Path.GetFullPath(Path.Combine(Path.GetDirectoryName(path), "..", "..", "config", "game-config", "TaskType.json"));
		JsonObject jsonObject = (JsonObject)JsonNode.Parse(File.ReadAllText(fullPath));
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			if (item.Value is JsonObject jsonObject2 && Num(jsonObject2["label"], -1) == 0 && Num(jsonObject2["dungeonId"], -1) == mid)
			{
				return true;
			}
		}
		return false;
	}

	private static JsonObject Q(int id)
	{
		return new JsonObject
		{
			["id"] = id,
			["status"] = 1,
			["taskClass"] = 0,
			["progress"] = new JsonObject()
		};
	}

	internal static JsonObject Route(JsonObject result, GameState s, string route, JsonObject payload)
	{
		if (route == "connector.roleHandler.createRecord" && result != null && Num(result["code"]) == 200)
		{
			int index = Num(payload["index"], -1);
			JsonObject jsonObject = (JsonObject)User(s)["records"][index];
			jsonObject["__storyMode"] = true;
			jsonObject["__storySetup"] = false;
			((JsonObject)jsonObject["p1"])["level"] = 1;
			if (jsonObject["p2"] is JsonObject jsonObject2)
			{
				jsonObject2["level"] = 1;
			}
			result["record"] = jsonObject.DeepClone();
			Invoke(s, "Save", Array.Empty<object>());
			return result;
		}
		if (result == null && route == "scene.skillHandler.skillUpgrade")
		{
			return UpgradeSkillStrict(s, payload);
		}
		if (result == null && route == "scene.localAdminHandler.save")
		{
			return ManualSave(s);
		}
		if (result == null && route == "scene.localAdminHandler.apply")
		{
			return Admin(s, payload);
		}
		if (result != null || !IsStory(s))
		{
			return result;
		}
		switch (route)
		{
		case "scene.questHandler.commitQuest":
			return Commit(s, payload);
		case "scene.copyHandler.finishSingleCopy":
			return Finish(s, payload);
		default:
			if (!(route == "scene.copyHandler.createSinglePlayerCopy"))
			{
				break;
			}
			goto case "scene.copyHandler.canEnterCopy";
		case "scene.copyHandler.canEnterCopy":
		{
			JsonObject config = GetConfig(s, "Dungeon", Num(payload["mid"], -1).ToString());
			bool flag = config != null;
			if (flag)
			{
				int num = Num(Info(s)["p1"]?["level"], 1);
				flag = num >= Num(config["needLevel"], 1);
				string text = config["prevId"]?.ToString() ?? "-1";
				string[] array = text.Split(';');
				foreach (string s2 in array)
				{
					if (!int.TryParse(s2, out var result2) || result2 <= 0)
					{
						continue;
					}
					bool flag2 = false;
					foreach (JsonNode item in (JsonArray)Info(s)["dungeon"])
					{
						if (Num(item?["id"]) == result2 && Num(item?["passNum"]) > 0)
						{
							flag2 = true;
						}
					}
					if (!flag2)
					{
						flag = false;
					}
				}
			}
			if (route == "scene.copyHandler.canEnterCopy")
			{
				return new JsonObject
				{
					["code"] = 200,
					["canEnter"] = flag
				};
			}
			if (!flag)
			{
				return new JsonObject
				{
					["code"] = 403,
					["msg"] = "关卡尚未解锁"
				};
			}
			break;
		}
		}
		return null;
	}

	private static int Whole(JsonNode n, int fallback = -1)
	{
		if (n == null)
		{
			return fallback;
		}
		if (!decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || result < -2147483648m || result > 2147483647m || decimal.Truncate(result) != result)
		{
			return fallback;
		}
		return (int)result;
	}

	private static JsonObject SkillError(string text)
	{
		return new JsonObject
		{
			["code"] = 500,
			["error"] = text
		};
	}

	private static JsonObject UpgradeSkillStrict(object s, JsonObject payload)
	{
		return SkillLifecycle.Upgrade(s, payload);
	}

	private static JsonObject ManualSave(object s)
	{
		if (ActiveRecord(s) == null || !(Info(s)["p1"] is JsonObject))
		{
			return Err("请先进入存档");
		}
		Invoke(s, "Save", Array.Empty<object>());
		return new JsonObject
		{
			["code"] = 200,
			["saved"] = true
		};
	}

	private static JsonObject Admin(object s, JsonObject payload)
	{
		if (ActiveRecord(s) == null || !(Info(s)["p1"] is JsonObject))
		{
			return Err("请先进入存档");
		}
		int num = Num(payload["vip"], -1);
		int num2 = Num(payload["spirit"], -1);
		int num3 = Num(payload["ticket"], -1);
		if (num < 0 || num > 8 || num2 < 0 || num3 < 0 || num2 > 100000000 || num3 > 100000000)
		{
			return Err("输入数值超出范围");
		}
		int num4 = (int)Call(s, "GetMoney", new object[1] { "spirit" });
		int num5 = (int)Call(s, "GetMoney", new object[1] { "ticket" });
		if ((long)num4 + (long)num2 > 2000000000 || (long)num5 + (long)num3 > 2000000000)
		{
			return Err("余额超出范围");
		}
		JsonObject config = GetConfig(s, "VIP", num.ToString());
		if (config == null)
		{
			return Err("VIP 配置不存在");
		}
		Invoke(s, "SetMoney", new object[2]
		{
			"spirit",
			num4 + num2
		});
		Invoke(s, "SetMoney", new object[2]
		{
			"ticket",
			num5 + num3
		});
		JsonObject jsonObject = new JsonObject
		{
			["level"] = num,
			["exp"] = Num(config["vipExp"])
		};
		Info(s)["vip"] = jsonObject.DeepClone();
		Invoke(s, "Save", Array.Empty<object>());
		JsonObject jsonObject2 = new JsonObject();
		jsonObject2["code"] = 200;
		jsonObject2["vip"] = jsonObject;
		jsonObject2["give"] = new JsonArray(new JsonObject
		{
			["type"] = "coin",
			["subType"] = "spirit",
			["count"] = num2
		}, new JsonObject
		{
			["type"] = "coin",
			["subType"] = "ticket",
			["count"] = num3
		});
		return jsonObject2;
	}

	private static JsonObject Err(string text)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = text
		};
	}

	private static JsonArray Quests(object s)
	{
		JsonObject jsonObject = Info(s);
		JsonObject jsonObject2 = jsonObject["task"] as JsonObject;
		if (jsonObject2 == null)
		{
			jsonObject2 = (JsonObject)(jsonObject["task"] = new JsonObject());
		}
		if (!(jsonObject2["quest"] is JsonArray))
		{
			jsonObject2["quest"] = new JsonArray();
		}
		return (JsonArray)jsonObject2["quest"];
	}

	private static JsonObject Find(JsonArray qs, int id)
	{
		foreach (JsonNode q in qs)
		{
			if (q is JsonObject jsonObject && Num(jsonObject["id"]) == id)
			{
				return jsonObject;
			}
		}
		return null;
	}

	private static JsonObject Event(string route, JsonNode data)
	{
		return new JsonObject
		{
			["route"] = route,
			["data"] = data.DeepClone()
		};
	}

	private static JsonObject Commit(object s, JsonObject payload)
	{
		int id = Num(payload["qId"], -1);
		JsonArray jsonArray = Quests(s);
		JsonObject jsonObject = Find(jsonArray, id);
		if (jsonObject == null || Num(jsonObject["status"]) != 2)
		{
			return Err("任务尚未完成");
		}
		JsonObject config = GetConfig(s, "TaskType", id.ToString());
		if (config == null || (Num(config["label"], -1) != 0 && !QuestRecovery.StageBranch(config)))
		{
			return null;
		}
		JsonObject config2 = GetConfig(s, "Reward", Num(config["rewardId"]).ToString());
		if (config2 == null)
		{
			return Err("任务奖励配置不存在");
		}
		JsonArray jsonArray2 = new JsonArray();
		string[] array = config2["type"].ToString().Split(';');
		string[] array2 = config2["subType"].ToString().Split(';');
		string[] array3 = config2["count"].ToString().Split(';');
		if (array.Length != array2.Length || array.Length != array3.Length)
		{
			return Err("任务奖励配置格式错误");
		}
		for (int i = 0; i < array.Length; i++)
		{
			string[] array4 = array2[i].Split(',');
			string[] array5 = array3[i].Split(',');
			if (array4.Length != array5.Length)
			{
				return Err("任务奖励数量不匹配");
			}
			for (int j = 0; j < array4.Length; j++)
			{
				if (int.TryParse(array5[j], out var result) && result > 0)
				{
					JsonObject jsonObject2 = new JsonObject
					{
						["type"] = array[i],
						["subType"] = array4[j],
						["count"] = result
					};
					JsonObject value = (JsonObject)Call(s, "ApplyDropGive", new object[1] { jsonObject2 });
					jsonArray2.Add(value);
				}
			}
		}
		jsonObject["status"] = 3;
		JsonArray jsonArray3 = new JsonArray();
		int num = Num(config["nextTaskId"], -1);
		if (!QuestRecovery.StageBranch(config) && num > 0 && Find(jsonArray, num) == null)
		{
			JsonObject jsonObject3 = Q(num);
			jsonArray.Add(jsonObject3);
			jsonArray3.Add(jsonObject3.DeepClone());
		}
		Invoke(s, "SyncQuestAlias", Array.Empty<object>());
		Invoke(s, "Save", Array.Empty<object>());
		JsonObject jsonObject4 = new JsonObject
		{
			["code"] = 200,
			["quest"] = jsonObject.DeepClone(),
			["give"] = jsonArray2,
			["newQuest"] = jsonArray3.DeepClone()
		};
		if (jsonArray3.Count > 0)
		{
			jsonObject4["__storyEvents"] = new JsonArray(Event("onQuestNew", jsonArray3));
		}
		return jsonObject4;
	}

	private static JsonObject Finish(GameState s, JsonObject payload)
	{
		return StageContract.Finish(s, payload);
	}

	internal static void Push(Stream stream, JsonObject result)
	{
		if (!(result?["__storyEvents"] is JsonArray jsonArray))
		{
			return;
		}
		foreach (JsonNode item in jsonArray)
		{
			if (item is JsonObject jsonObject)
			{
				byte[] bytes = Encoding.UTF8.GetBytes(jsonObject["route"].ToString());
				byte[] bytes2 = Encoding.UTF8.GetBytes(jsonObject["data"].ToJsonString());
				int num = 2 + bytes.Length + bytes2.Length;
				byte[] array = new byte[4 + num];
				array[0] = 4;
				array[1] = (byte)(num >> 16);
				array[2] = (byte)(num >> 8);
				array[3] = (byte)num;
				array[4] = 6;
				array[5] = (byte)bytes.Length;
				Buffer.BlockCopy(bytes, 0, array, 6, bytes.Length);
				Buffer.BlockCopy(bytes2, 0, array, 6 + bytes.Length, bytes2.Length);
				stream.Write(array, 0, array.Length);
			}
		}
		result.Remove("__storyEvents");
	}

	private static void InitRole(object s, JsonObject role, int id)
	{
		role["__storyMode"] = true;
		JsonObject config = GetConfig(s, "Role", id.ToString());
		if (config == null)
		{
			throw new InvalidOperationException("missing original role config");
		}
		role["charId"] = id;
		role["roleBaseId"] = id;
		role["jobId"] = id;
		role["jobIndex"] = 0;
		role["professionType"] = 0;
		role["level"] = 1;
		role["exp"] = 0;
		role["expMax"] = 110;
		string[] array = new string[13]
		{
			"hpMax", "mpMax", "atk", "phyDef", "reHP", "reMP", "walkSpeed", "hit", "dodge", "critical",
			"toughness", "lucky", "guardian"
		};
		foreach (string propertyName in array)
		{
			if (config[propertyName] != null)
			{
				role[propertyName] = config[propertyName].DeepClone();
			}
		}
		role["hp"] = role["hpMax"].DeepClone();
		role["mp"] = role["mpMax"].DeepClone();
		role["magRes"] = 0;
		role["equipments"] = new JsonObject();
		role["heart"] = new JsonObject();
		role["medical"] = new JsonObject();
		role["halo"] = new JsonObject
		{
			["body"] = -1,
			["haloMoney"] = 0,
			["haloRewardCnt"] = 0,
			["bag"] = new JsonObject()
		};
		role["wingSkill"] = 0;
		role["haloId"] = -1;
		role["haloFacadeId"] = -1;
		JsonObject jsonObject = new JsonObject();
		string[] array2 = config["skills"].ToString().Split(';');
		string[] array3 = array2;
		foreach (string text in array3)
		{
			if (int.TryParse(text, out var result) && result > 0)
			{
				jsonObject[text] = 1;
			}
		}
		role["skill"] = jsonObject;
		JsonObject jsonObject2 = new JsonObject();
		JsonObject jsonObject3 = new JsonObject();
		for (int k = 0; k < array2.Length && k < 4; k++)
		{
			int num = int.Parse(array2[k]);
			string text2 = "skill" + (k + 1);
			jsonObject2[text2] = num;
			jsonObject3[text2] = new JsonObject
			{
				["acname"] = text2,
				["skid"] = num,
				["itemId"] = -1
			};
		}
		if (array2.Length >= 6)
		{
			jsonObject2["SkillPassive"] = int.Parse(array2[4]);
			jsonObject2["skillXp"] = int.Parse(array2[5]);
		}
		role["keyboard"] = jsonObject2;
		role["takeSkills"] = (JsonObject)s.GetType().GetMethod("BuildTakeSkillsSnapshot", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { jsonObject2 });
		role["starterEquipmentRole"] = id;
		SkillLifecycle.Initialize(s, role);
	}

	internal static void OnEnter(object s, JsonObject role)
	{
		JsonObject jsonObject = ActiveRecord(s);
		if (!Flag(jsonObject?["__storyMode"]))
		{
			return;
		}
		JsonObject jsonObject2 = Info(s);
		jsonObject2["__storyMode"] = true;
		role["__storyMode"] = true;
		if (Flag(jsonObject["__storySetup"]))
		{
			return;
		}
		int id = Num(jsonObject["p1"]?["charId"], 2001);
		InitRole(s, role, id);
		if (jsonObject2["p2"] is JsonObject role2 && jsonObject["p2"] is JsonObject jsonObject3)
		{
			InitRole(s, role2, Num(jsonObject3["charId"], 2002));
		}
		string[] array = new string[6] { "ticket", "pointTicket", "yuanbao", "jingshu", "spirit", "baoquan" };
		foreach (string propertyName in array)
		{
			jsonObject2[propertyName] = 0;
			role[propertyName] = 0;
			if (User(s).ContainsKey(propertyName))
			{
				User(s)[propertyName] = 0;
			}
		}
		jsonObject2["gmLevel"] = 0;
		jsonObject2["dungeon"] = new JsonArray();
		jsonObject2["quest"] = new JsonArray(Q(1));
		jsonObject2["task"] = new JsonObject { ["quest"] = jsonObject2["quest"].DeepClone() };
		jsonObject2["roleLoadouts"] = new JsonObject();
		jsonObject2["formation"] = new JsonObject();
		jsonObject2["halo"] = new JsonObject
		{
			["body"] = -1,
			["haloMoney"] = 0,
			["haloRewardCnt"] = 0,
			["bag"] = new JsonObject()
		};
		if (jsonObject2["bag"] is JsonObject jsonObject4)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject4)
			{
				if (item.Value is JsonObject jsonObject5)
				{
					jsonObject5.Clear();
				}
			}
		}
		jsonObject["__storySetup"] = true;
		Invoke(s, "SaveActiveRoleLoadout", new object[1] { role });
	}

	private static JsonObject FinishBeforeProgressFix(object P_0, JsonObject P_1)
	{
		if (!(Get(P_0, "activeCopy") is JsonObject jsonObject))
		{
			return Err("没有进行中的关卡");
		}
		int num = Num(jsonObject["mid"], -1);
		bool flag = Flag(P_1["win"]) || Num(P_1["win"]) > 0;
		if (!IsMainCopy(P_0, num))
		{
			JsonArray jsonArray = Quests(P_0);
			JsonObject jsonObject2 = new JsonObject();
			foreach (JsonNode item in jsonArray)
			{
				if (!(item is JsonObject jsonObject3))
				{
					continue;
				}
				JsonObject config = GetConfig(P_0, "TaskType", Num(jsonObject3["id"]).ToString());
				if (config != null && Num(config["label"], -1) == 0)
				{
					jsonObject2[Num(jsonObject3["id"]).ToString()] = jsonObject3.DeepClone();
					if (Num(jsonObject3["status"]) == 1)
					{
						jsonObject3["status"] = 0;
					}
				}
			}
			JsonObject result = (JsonObject)Call(P_0, "FinishCopy", new object[1] { P_1 });
			foreach (JsonNode item2 in jsonArray)
			{
				if (item2 is JsonObject jsonObject4 && jsonObject2[Num(jsonObject4["id"]).ToString()] is JsonObject jsonObject5)
				{
					jsonObject4["status"] = jsonObject5["status"]?.DeepClone();
					jsonObject4["progress"] = jsonObject5["progress"]?.DeepClone();
				}
			}
			Invoke(P_0, "SyncQuestAlias", Array.Empty<object>());
			Invoke(P_0, "Save", Array.Empty<object>());
			return result;
		}
		if (!flag)
		{
			Set(P_0, "activeCopy", null);
			Invoke(P_0, "Save", Array.Empty<object>());
			return new JsonObject
			{
				["code"] = 200,
				["isWin"] = false,
				["win"] = 0,
				["star"] = 0,
				["exp"] = 0,
				["money"] = 0,
				["items"] = new JsonArray(),
				["drops"] = new JsonArray()
			};
		}
		JsonObject jsonObject6 = (JsonObject)Info(P_0)["task"];
		JsonNode value = Quests(P_0).DeepClone();
		jsonObject6["quest"] = new JsonArray();
		JsonObject jsonObject7 = (JsonObject)Call(P_0, "FinishCopy", new object[1] { P_1 });
		jsonObject6["quest"] = value;
		JsonArray jsonArray2 = Info(P_0)["dungeon"] as JsonArray;
		if (jsonArray2 == null)
		{
			jsonArray2 = new JsonArray();
			Info(P_0)["dungeon"] = jsonArray2;
		}
		JsonObject jsonObject8 = Find(jsonArray2, num);
		if (jsonObject8 == null)
		{
			jsonObject8 = new JsonObject
			{
				["id"] = num,
				["passNum"] = 0,
				["dailyCount"] = 0,
				["allCount"] = 0,
				["star"] = 0,
				["starInfo"] = 0
			};
			jsonArray2.Add(jsonObject8);
		}
		jsonObject8["passNum"] = Num(jsonObject8["passNum"]) + 1;
		jsonObject8["allCount"] = Num(jsonObject8["allCount"]) + 1;
		jsonObject8["star"] = Math.Max(Num(jsonObject8["star"]), Num(P_1["star"]));
		JsonArray jsonArray3 = new JsonArray();
		foreach (JsonNode item3 in Quests(P_0))
		{
			if (item3 is JsonObject jsonObject9 && Num(jsonObject9["status"]) == 1)
			{
				JsonObject config2 = GetConfig(P_0, "TaskType", Num(jsonObject9["id"]).ToString());
				if (config2 != null && Num(config2["label"], -1) == 0 && Num(config2["dungeonId"], -1) == num)
				{
					jsonObject9["status"] = 2;
					jsonObject9["progress"] = new JsonObject { ["1"] = 1 };
					jsonArray3.Add(jsonObject9.DeepClone());
				}
			}
		}
		Invoke(P_0, "SyncQuestAlias", Array.Empty<object>());
		Invoke(P_0, "Save", Array.Empty<object>());
		if (jsonArray3.Count > 0)
		{
			jsonObject7["__storyEvents"] = new JsonArray(Event("onQuestFinish", jsonArray3));
		}
		return jsonObject7;
	}
}
