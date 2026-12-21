using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>任务和日常奖励。</summary>
internal sealed partial class QuestModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.questHandler.acceptQuest", AcceptQuest);
		routes.Add("scene.dailyTaskHandler.dailyTaskSignIn", DailyTaskSignIn);
		routes.Add("scene.dailyTaskHandler.getReward", DailyTaskReward);
		routes.Add("scene.questHandler.commitQuest", payload => StoryPrototype.IsStory(game)
			? StoryPrototype.Commit(game, payload) : CommitQuest(payload));
		routes.Add("scene.questHandler.giveUpQuest", GiveUpQuest);
		routes.Add("scene.questHandler.activeAddQuestProgress", AddQuestProgress);
		routes.Add("scene.questHandler.getWantedQuestList", _ => GetWantedQuestList());
	}
}
