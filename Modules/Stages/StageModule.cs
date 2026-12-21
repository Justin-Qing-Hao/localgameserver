using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>副本、挑战次数和结算。</summary>
internal sealed partial class StageModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.copyHandler.createSinglePlayerCopy", payload => CheckStoryStage(payload, false) ?? CreateSinglePlayerCopy(payload));
		routes.Add("scene.copyHandler.abandonSingleCopy", Abandon);
		routes.Add("scene.copyHandler.tutorialComplete", payload => ProgressConsistency.CompleteTutorial(game, payload));
		routes.Add("scene.copyHandler.canEnterCopy", payload => CheckStoryStage(payload, true) ?? CanEnter(payload));
		routes.Add("scene.copyHandler.copyBuyCount", payload => BuyStageRuns(payload, false));
		routes.Add("scene.copyHandler.buyDungeonTreasureCnt", payload => BuyStageRuns(payload, true));
		routes.Add("scene.copyHandler.getCard", _ => StageCard(false));
		routes.Add("scene.copyHandler.turnCard", _ => StageCard(true));
		routes.Add("scene.copyHandler.getDungeonTreasureDrop", payload => NightmareTreasure(payload, false));
		routes.Add("scene.copyHandler.getDungeonTreasureReward", payload => NightmareTreasure(payload, true));
		routes.Add("scene.copyHandler.syncDropInfo", SyncDropInfo);
		routes.Add("scene.copyHandler.finishSingleCopy", FinishCopy);
	}

	private JsonObject CanEnter(JsonObject payload)
	{
		int mid = ReadInt(payload, "mid", 0);
		string reason = mid > 0 ? CheckDungeonUnlock(mid) : null;
		return new JsonObject { ["code"] = 200, ["canEnter"] = reason == null, ["msg"] = reason ?? string.Empty };
	}

	// 仅创建关卡时临时使用，StageContract 在 finally 中清空。不同存档实例无需争用全局字典。
	internal JsonObject SpawnRules { get; set; }

	// 剧情预检沿用 canEnter 布尔值，正式进本失败返回 403，校验通过后仍须检查副本次数和会话。
	private JsonObject CheckStoryStage(JsonObject payload, bool preview)
	{
		if (!StoryPrototype.IsStory(game)) return null;
		string id = ReadInt(payload, "mid", -1).ToString(System.Globalization.CultureInfo.InvariantCulture);
		var row = game.Config.Game("Dungeon")[id] as JsonObject;
		bool unlocked = row != null && ReadInt(game.info["p1"] as JsonObject, "level", 1) >= ReadInt(row, "needLevel", 1);
		if (unlocked)
		{
			foreach (var text in ReadString(row, "prevId", "").Split(';'))
			{
				if (!int.TryParse(text, out int previous) || previous <= 0) continue;
				if (game.Quests.IsDungeonPassed(previous)) continue;
				unlocked = false;
				break;
			}
		}
		if (preview) return new JsonObject { ["code"] = 200, ["canEnter"] = unlocked };
		return unlocked ? null : new JsonObject { ["code"] = 403, ["msg"] = "关卡尚未解锁" };
	}

	private JsonObject Abandon(JsonObject payload)
	{
		static JsonObject Failure(string message) => new() { ["code"] = 400, ["error"] = message, ["msg"] = message };
		if (StoryPrototype.ActiveRecord(game) == null || game.info["p1"] is not JsonObject) return Failure("请先进入存档");
		if (game.activeCopy is not JsonObject copy) return new JsonObject { ["code"] = 200, ["abandoned"] = false };
		if (ReadInt(payload, "mid", -1) != ReadInt(copy, "mid", -2) ||
			ReadInt(payload, "rnd", int.MinValue) != (ReadInt(copy, "serverRnd", 0) ^ ReadInt(copy, "rnd", 0)))
			return Failure("退出关卡标识不匹配，请返回地图后重试");
		game.activeCopy = null;
		return new JsonObject { ["code"] = 200, ["abandoned"] = true };
	}
}
