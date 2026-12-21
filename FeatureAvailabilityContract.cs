using System.Text.Json.Nodes;

internal static class FeatureAvailabilityContract
{
	internal static JsonObject TryHandle(GameState state, string route, JsonObject request)
	{
		if (route is "scene.characterHandler.advanceWeaponSpirit" or "scene.characterHandler.setShowWeaponSpirit")
			return state.UpdateWeaponSpirit(request, route == "scene.characterHandler.setShowWeaponSpirit");

		// 月签到已由 MonthlySigninContract 实现，不再重复声明同名的禁用分支。
		string message = route switch
		{
			"scene.mailHandler.changeMailStatus" or "scene.mailHandler.getAndRemoveMail"
				=> "本地版没有可处理的服务器邮件，本次未领取、删除或修改邮件",
			"scene.activityHandler.calendarSignIn" or "scene.activityHandler.calendarReSignIn"
				or "scene.activityHandler.calendarAheadSignIn" or "scene.activityHandler.getCalendarSignInAccumulativeReward"
				=> "本地版暂未实现该签到活动，本次未签到、领取奖励或扣费",
			"scene.activityHandler.getLandingReward"
				=> "本地版暂未实现该登录活动奖励，本次未领取奖励或扣费",
			_ => null
		};
		return message == null ? null : new JsonObject { ["code"] = 400, ["error"] = message, ["msg"] = message };
	}
}
