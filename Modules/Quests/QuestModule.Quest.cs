#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class QuestModule
{
	private JsonObject AcceptQuest(JsonObject payload)
	{
		int qId = ReadInt(payload, "qId", 2);
		JsonObject? row = game.FeatureRow("TaskType", qId);
		if (row == null)
		{
			return Error(404, "Quest was not found");
		}
		JsonObject task = game.info["task"]?.AsObject() ?? new JsonObject();
		game.info["task"] = task;
		JsonArray quests = task["quest"] as JsonArray ?? new JsonArray();
		task["quest"] = quests;
		JsonObject? quest = FindQuest(qId);
		if (quest == null)
		{
			quest = new JsonObject
			{
				["id"] = qId,
				["taskClass"] = ReadInt(row, "taskClass", 0),
				["progress"] = new JsonObject()
			};
			quests.Add(quest);
		}
		quest["status"] = 1;
		quest["progress"] = new JsonObject();
		SyncQuestAlias();
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["quest"] = quest.DeepClone()
		};
	}

	private JsonObject CommitQuest(JsonObject payload)
	{
		int qId = ReadInt(payload, "qId", 2);
		JsonObject? quest = FindQuest(qId);
		if (quest == null)
		{
			return Error(404, "Quest was not found");
		}
		if (ReadInt(quest, "status", 0) < 2)
		{
			return Error(400, "任务尚未完成");
		}
		JsonObject? row = game.FeatureRow("TaskType", qId);
		quest["status"] = 3;
		JsonArray give = new JsonArray();
		if (row != null)
		{
			int rewardId = ReadInt(row, "rewardId", 0);
			if (rewardId > 0 && game.FeatureRow("Reward", rewardId) is JsonObject reward)
			{
				give.Add(game.Rewards.GrantDrop(reward.DeepClone().AsObject()));
			}
		}
		JsonArray newQuest = new JsonArray();
		if (row != null)
		{
			int nextId = ReadInt(row, "nextTaskId", -1);
			if (nextId > 0 && game.FeatureRow("TaskType", nextId) is JsonObject nextRow)
			{
				JsonObject? nextQuest = FindQuest(nextId);
				if (nextQuest == null)
				{
					nextQuest = new JsonObject
					{
						["id"] = nextId,
						["taskClass"] = ReadInt(nextRow, "taskClass", 0),
						["progress"] = new JsonObject()
					};
					((JsonArray)game.info["task"]["quest"]).Add(nextQuest);
				}
				if (ReadInt(nextQuest, "status", 0) < 3)
				{
					nextQuest["status"] = 1;
					newQuest.Add(nextQuest.DeepClone());
				}
			}
			// 日常任务：提交后累积日常任务经验
			if (ReadInt(row, "label", -1) == 2 && game.info["dailyTaskSpecial"] is JsonObject daily)
			{
				daily["dailyTaskExp"] = Math.Max(0, ReadInt(daily, "dailyTaskExp", 0)) + 10;
			}
		}
		SyncQuestAlias();
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["quest"] = quest.DeepClone(),
			["give"] = give,
			["newQuest"] = newQuest
		};
	}

	private JsonObject GiveUpQuest(JsonObject payload)
	{
		int num = ReadInt(payload, "qId", 2);
		JsonObject jsonObject = FindQuest(num);
		if (jsonObject == null)
		{
			return Error(404, "Quest was not found");
		}
		jsonObject["status"] = 0;
		jsonObject["progress"] = new JsonObject();
		SyncQuestAlias();
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["qId"] = num
		};
	}

	private JsonObject AddQuestProgress(JsonObject payload)
	{
		JsonObject jsonObject = FindQuest(ReadInt(payload, "qId", 2));
		if (jsonObject == null)
		{
			return Error(404, "Quest was not found");
		}
		jsonObject["status"] = 2;
		jsonObject["progress"] = new JsonObject { ["1"] = 1 };
		SyncQuestAlias();
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["quest"] = new JsonObject { ["data"] = jsonObject.DeepClone() }
		};
	}

	private JsonObject GetWantedQuestList()
	{
		JsonNode jsonNode = game.info["task"]?["quest"]?.DeepClone() ?? new JsonArray();
		return new JsonObject
		{
			["code"] = 200,
			["quest"] = jsonNode,
			["list"] = jsonNode.DeepClone(),
			["everyDaySetting"] = new JsonObject()
		};
	}

	internal JsonObject? FindQuest(int qId)
	{
		if (!(game.info["task"]?["quest"] is JsonArray jsonArray))
		{
			return null;
		}
		foreach (JsonNode item in jsonArray)
		{
			if (item is JsonObject jsonObject && ReadInt(jsonObject, "id", 0) == qId)
			{
				return jsonObject;
			}
		}
		return null;
	}

	internal bool IsQuestCompleted(int qId)
	{
		JsonObject jsonObject = FindQuest(qId);
		if (jsonObject != null)
		{
			return ReadInt(jsonObject, "status", 0) >= 3;
		}
		return false;
	}

	internal void SyncQuestAlias()
	{
		game.info["quest"] = game.info["task"]?["quest"]?.DeepClone() ?? new JsonArray();
	}

	internal void EnsureQuestState()
	{
		JsonObject task = game.info["task"]?.AsObject() ?? new JsonObject();
		game.info["task"] = task;
		if (!(task["quest"] is JsonArray quests))
		{
			quests = new JsonArray();
			task["quest"] = quests;
		}
		if (!(task["curTasks"] is JsonArray))
		{
			task["curTasks"] = new JsonArray();
		}
		bool hasActiveMain = false;
		foreach (JsonNode node in quests)
		{
			if (!(node is JsonObject quest))
			{
				continue;
			}
			JsonObject? row = game.FeatureRow("TaskType", ReadInt(quest, "id", 0));
			int status = ReadInt(quest, "status", 0);
			if (row != null && ReadInt(row, "label", -1) == 0 && (status == 1 || status == 2))
			{
				hasActiveMain = true;
				break;
			}
		}
		if (hasActiveMain)
		{
			SyncQuestAlias();
			return;
		}
		int level = ReadInt(game.info["p1"] as JsonObject, "level", 1);
		int bestId = 0;
		foreach (KeyValuePair<string, JsonNode> pair in game.FeatureTable("TaskType"))
		{
			if (!(pair.Value is JsonObject row))
			{
				continue;
			}
			if (ReadInt(row, "label", -1) != 0)
			{
				continue;
			}
			if (ReadInt(row, "level", 1) > level)
			{
				continue;
			}
			int preTaskId = ReadInt(row, "preTaskId", -1);
			if (preTaskId > 0 && !IsQuestCompleted(preTaskId))
			{
				continue;
			}
			int perDungeonId = ReadInt(row, "perDungeonId", -1);
			if (perDungeonId > 0 && !IsDungeonPassed(perDungeonId))
			{
				continue;
			}
			int id = ReadInt(row, "id", 0);
			if (id <= 0 || IsQuestCompleted(id) || FindQuest(id) != null)
			{
				continue;
			}
			if (bestId == 0 || id < bestId)
			{
				bestId = id;
			}
		}
		if (bestId > 0 && game.FeatureRow("TaskType", bestId) is JsonObject bestRow)
		{
			quests.Add(new JsonObject
			{
				["id"] = bestId,
				["taskClass"] = ReadInt(bestRow, "taskClass", 0),
				["status"] = 1,
				["progress"] = new JsonObject()
			});
		}
		SyncQuestAlias();
	}

	internal bool IsDungeonPassed(int dungeonId)
	{
		if (!(game.info["dungeon"] is JsonArray records))
		{
			return false;
		}
		foreach (JsonNode node in records)
		{
			if (node is JsonObject record && ReadInt(record, "id", 0) == dungeonId && ReadInt(record, "passNum", 0) > 0)
			{
				return true;
			}
		}
		return false;
	}

	private JsonObject DailyTaskSignIn(JsonObject payload)
	{
		EnsureDailyTaskSpecial();
		JsonObject daily = (JsonObject)game.info["dailyTaskSpecial"];
		var now = DateTimeOffset.Now;
		long.TryParse(ReadString(daily, "lastSignInTime", "0"), out long last);
		if (last >= new DateTimeOffset(now.Date).ToUnixTimeMilliseconds())
			return Error(400, "今天已经签到");
		int day = last >= new DateTimeOffset(now.Date.AddDays(-1)).ToUnixTimeMilliseconds()
			? Math.Clamp(ReadInt(daily, "day", 0), 0, 179) + 1 : 1;
		JsonObject row = game.FeatureRow("DailyTaskSignIn", day);
		string[] amounts = ReadString(row, "count", "").Split(',');
		if (ReadString(row, "subType", "") != "dailyTaskExp,dailyTaskMoney" || amounts.Length != 2 ||
			!int.TryParse(amounts[0], out int exp) || !int.TryParse(amounts[1], out int money) || exp < 0 || money < 0)
			return Error(400, "签到奖励配置异常");
		daily["day"] = day;
		daily["dailyTaskExp"] = checked(ReadInt(daily, "dailyTaskExp", 0) + exp);
		daily["dailyTaskMoney"] = checked(ReadInt(daily, "dailyTaskMoney", 0) + money);
		daily["lastSignInTime"] = now.ToUnixTimeMilliseconds();
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["data"] = daily.DeepClone(),
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

	private JsonObject DailyTaskReward(JsonObject payload)
	{
		EnsureDailyTaskSpecial();
		JsonObject daily = (JsonObject)game.info["dailyTaskSpecial"];
		int id = ReadInt(payload, "dailyTaskExp", ReadInt(payload, "id", ReadInt(payload, "rewardId", 0)));
		int choice = ReadInt(payload, "i", -1);
		string[] options = ReadString(game.FeatureRow("DailyTaskReward", id), "rewardId", "").Split(';');
		if (id <= 0 || choice < 0 || choice >= options.Length || !int.TryParse(options[choice], out int rewardId)
			|| game.FeatureRow("Reward", rewardId) is not JsonObject grant)
		{
			return Error(400, "奖励参数无效");
		}
		if (ReadInt(daily, "dailyTaskExp", 0) < id)
		{
			return Error(400, "日常任务经验不足");
		}
		JsonObject reward = daily["reward"] as JsonObject ?? new JsonObject();
		daily["reward"] = reward;
		if (reward[id.ToString(CultureInfo.InvariantCulture)] != null)
		{
			return Error(400, "该奖励已经领取");
		}
		var give = new JsonArray();
		int count = ReadInt(grant, "count", 0);
		string subType = ReadString(grant, "subType", "");
		if (count <= 0) return Error(400, "奖励数量无效");
		if (ReadString(grant, "type", "") == "coin" && subType == "dailyTaskMoney")
			daily["dailyTaskMoney"] = checked(ReadInt(daily, "dailyTaskMoney", 0) + count);
		else if (ReadString(grant, "type", "") == "item" && int.TryParse(subType, out int itemId) && itemId > 0)
			give.Add(game.Rewards.GrantDrop(grant));
		else return Error(400, "奖励配置异常");
		reward[id.ToString(CultureInfo.InvariantCulture)] = choice + 1;
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["data"] = daily.DeepClone(),
			["consume"] = new JsonArray(),
			["give"] = give
		};
	}

	internal void EnsureDailyTaskSpecial()
	{
		JsonObject daily = game.info["dailyTaskSpecial"]?.AsObject() ?? new JsonObject();
		game.info["dailyTaskSpecial"] = daily;
		if (daily["day"] == null) daily["day"] = 0;
		if (daily["dailyTaskExp"] == null) daily["dailyTaskExp"] = 0;
		if (daily["dailyTaskMoney"] == null) daily["dailyTaskMoney"] = 0;
		if (daily["lastSignInTime"] == null) daily["lastSignInTime"] = 0;
		if (!(daily["reward"] is JsonObject)) daily["reward"] = new JsonObject();
		if (daily["startTime"] == null) daily["startTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
	}
}
