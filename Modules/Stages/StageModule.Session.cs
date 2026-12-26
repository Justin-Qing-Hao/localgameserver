#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class StageModule
{
	internal JsonObject CheckCopyAccess(string route, JsonObject payload)
	{
		if (route is not ("scene.copyHandler.canEnterCopy" or "scene.copyHandler.createSinglePlayerCopy"))
			return null;
		int mid = ReadInt(payload, "mid", 0);
		string reason;
		if (mid is >= 900101 and <= 900112 or >= 1000101 and <= 1000816
			or >= 1300101 and <= 1300115 or >= 1500101 and <= 1500160
			or >= 1800101 and <= 1800130 or 50020 or 50030)
			reason = "该活动已关闭";
		else if (mid > 0 && !WildStage(mid) && ReadInt(game.FeatureRow("Dungeon", mid), "onlineCopy", 0) == 1)
			reason = "单机版不支持联机副本";
		else return null;

		// 客户端预检读取 canEnter，正式进本则按错误码判断。
		return route == "scene.copyHandler.canEnterCopy"
			? new JsonObject { ["code"] = 200, ["canEnter"] = false, ["msg"] = reason }
			: Error(400, reason);
	}

	internal void CompleteStageRequest(string route, int stage, JsonObject reply)
	{
		if (route is EntryRoute or "scene.copyHandler.createSinglePlayerCopy") stageCards = null;
		if (route != "scene.copyHandler.finishSingleCopy" || stage <= 0) return;
		PrepareStageCards(StageParent(stage), reply);
		if (WildStage(stage) && ReadInt(reply, "win", 0) == 1)
		{
			int mapId = stage - 10000;
			ProgressConsistency.RecordWin(game, mapId, Math.Max(1, ReadInt(reply, "star", 1)), ReadInt(reply, "starInfo", 1));
			reply["dungeon"] = StageRecord(mapId).DeepClone();
			StageCounters(reply);
			game.Save();
		}
		if (Nightmare(stage)) StageCounters(reply);
	}

	private JsonObject CreateSinglePlayerCopy(JsonObject payload)
	{
		int mid = ReadInt(payload, "mid", 0);
		bool isDaily = payload["localDailyToken"] != null || payload["localDailySession"] != null;
		bool isActivity = payload["localActivitySession"] != null || payload["localActivityEntry"] != null;
		if (mid > 0 && !isDaily && !isActivity)
		{
			string reason = CheckDungeonUnlock(mid);
			if (reason != null)
			{
				return Error(400, reason);
			}
		}
		return DailyHandlerContract.Create(game, payload);
	}

	// 副本解锁：needLevel + prevId 全部通关
	private string? CheckDungeonUnlock(int mid)
	{
		JsonObject? dungeon = game.FeatureRow("Dungeon", mid);
		if (dungeon == null)
		{
			return null;
		}
		int needLevel = ReadInt(dungeon, "needLevel", 1);
		if (ReadInt(game.info["p1"] as JsonObject, "level", 1) < needLevel)
		{
			return "角色等级不足，需要" + needLevel + "级";
		}
		string prevId = ReadString(dungeon, "prevId", "-1");
		foreach (string part in prevId.Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries))
		{
			if (!int.TryParse(part, out int prev) || prev <= 0)
			{
				continue;
			}
			if (!game.Quests.IsDungeonPassed(prev))
			{
				JsonObject? prevDungeon = game.FeatureRow("Dungeon", prev);
				return "必须先通关" + (prevDungeon != null ? ReadString(prevDungeon, "name", prev.ToString()) : prev.ToString());
			}
		}
		return null;
	}

	private JsonObject SyncDropInfo(JsonObject payload)
	{
		return StageSessionGuard.Sync(game, payload);
	}

	internal static int DecodeDropIndex(JsonObject payload, JsonObject copy, int count)
	{
		int num = ReadInt(payload, "index", ReadInt(payload, "i", -1));
		if (num < 0)
		{
			return -1;
		}
		if (payload["key"] == null)
		{
			if (num < 0 || num >= count)
			{
				return -1;
			}
			return num;
		}
		int num2 = ReadInt(payload, "key", 0);
		int num3 = ReadInt(copy, "rnd", 0);
		int num4 = ReadInt(copy, "serverRnd", num3);
		int num5 = (num ^ (num4 ^ num3)) - (num2 ^ num3);
		if (num5 >= 0 && num5 < count)
		{
			return num5;
		}
		if (num < 0 || num >= count)
		{
			return -1;
		}
		return num;
	}

	internal JsonObject FinishCopy(JsonObject payload)
	{
		return DailyHandlerContract.Finish(game, payload);
	}

	internal JsonObject StartSession(JsonObject payload)
	{
		int mid = ReadInt(payload, "mid", 11);
		int rnd = ReadNodeInt(payload["rnd"], Random.Shared.Next(1, 10001));
		JsonArray drops = BuildCopyDrops(mid, rnd);
		game.activeCopy = new JsonObject
		{
			["mid"] = mid,
			["rnd"] = rnd,
			["serverRnd"] = rnd,
			["createdAt"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(),
			["drops"] = drops.DeepClone(),
			["claimed"] = new JsonArray()
		};
		DiagnosticLog.Write($"[drop] copy mid={mid} rnd={rnd} generated={drops.Count}");
		return new JsonObject
		{
			["code"] = 200,
			["rnd"] = rnd,
			["mid"] = mid,
			["drops"] = drops,
			["selectMonster"] = new JsonObject()
		};
	}

	internal JsonObject ClaimDrop(JsonObject payload)
	{
		if (!(game.activeCopy?["drops"] is JsonArray drops))
		{
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray(),
				["drops"] = new JsonArray()
			};
		}
		int dropIndex = DecodeDropIndex(payload, game.activeCopy, drops.Count);
		if (dropIndex < 0 || dropIndex >= drops.Count || !(drops[dropIndex] is JsonObject drop))
		{
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray(),
				["drops"] = new JsonArray()
			};
		}
		JsonArray claimed = (game.activeCopy["claimed"] as JsonArray) ?? new JsonArray();
		game.activeCopy["claimed"] = claimed;
		if (claimed.Any((JsonNode node) => ReadNodeInt(node, -1) == dropIndex))
		{
			return new JsonObject
			{
				["code"] = 200,
				["give"] = new JsonArray(),
				["drops"] = new JsonArray(),
				["alreadyClaimed"] = true
			};
		}
		claimed.Add(dropIndex);
		var give = new JsonArray { game.Rewards.GrantDrop(drop) };
		game.Pets.ShareStageExperience(give);
		game.Save();
		DiagnosticLog.Write($"[drop] picked mid={ReadInt(game.activeCopy, "mid", 0)} dropIndex={dropIndex} {ReadString(drop, "type", "")}:{ReadString(drop, "subType", "")} x{ReadInt(drop, "count", 0)}");
		return new JsonObject
		{
			["code"] = 200,
			["give"] = give,
			["drops"] = new JsonArray()
		};
	}

	internal JsonObject SettleSession(JsonObject payload)
	{
		return StageSessionGuard.Finish(game, payload);
	}
}
