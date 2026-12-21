using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using System.Text.Json.Nodes;

internal static class StoryPrototype
{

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

	private static JsonObject User(GameState s)
	{
		return s.user;
	}

	private static JsonObject Info(GameState s)
	{
		return s.info;
	}

	internal static JsonObject ActiveRecord(GameState s)
	{
		JsonObject jsonObject = User(s);
		JsonArray jsonArray = jsonObject["records"] as JsonArray;
		int num = Num(jsonObject["__activeSlot"], -1);
		return (jsonArray != null && num >= 0 && num < jsonArray.Count) ? (jsonArray[num] as JsonObject) : null;
	}

	internal static bool IsStory(GameState s)
	{
		return Flag((s.info is JsonObject jsonObject) ? jsonObject["__storyMode"] : null) || Flag(ActiveRecord(s)?["__storyMode"]);
	}

	internal static bool IsStoryInfo(JsonObject info)
	{
		return Flag(info?["__storyMode"]);
	}

	private static JsonObject GetConfig(GameState s, string file, string key) =>
		s.Config.Game(file)[key] as JsonObject;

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

	internal static JsonObject PrepareRecord(JsonObject result, GameState s, string route, JsonObject payload)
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
			s.Save();
			return result;
		}
		return result;
	}

	internal static JsonObject ManualSave(GameState s)
	{
		if (ActiveRecord(s) == null || !(Info(s)["p1"] is JsonObject))
		{
			return Err("请先进入存档");
		}
		s.Save();
		return new JsonObject
		{
			["code"] = 200,
			["saved"] = true
		};
	}

	private static JsonObject Err(string text)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = text
		};
	}

	private static JsonArray Quests(GameState s)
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

	internal static JsonObject Commit(GameState s, JsonObject payload)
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
					JsonObject value = s.Rewards.GrantDrop(jsonObject2);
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
		s.Quests.SyncQuestAlias();
		s.Save();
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

	private static void InitRole(GameState s, JsonObject role, int id)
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
		role["takeSkills"] = GameState.BuildTakeSkillsSnapshot(jsonObject2);
		role["starterEquipmentRole"] = id;
		SkillLifecycle.Initialize(s, role);
	}

	internal static void OnEnter(GameState s, JsonObject role)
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
		s.SaveActiveRoleLoadout(role);
	}

}
