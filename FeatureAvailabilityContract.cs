using System.Reflection;
using System.Text.Json.Nodes;

internal static class FeatureAvailabilityContract
{

	internal static JsonObject Handle(object state, string route, JsonObject request)
	{
		string text = null;
		if (route is "scene.characterHandler.advanceWeaponSpirit" or "scene.characterHandler.setShowWeaponSpirit")
			return ((GameState)state).UpdateWeaponSpirit(request, route == "scene.characterHandler.setShowWeaponSpirit");
		if (route == "scene.mailHandler.changeMailStatus" || route == "scene.mailHandler.getAndRemoveMail")
		{
			text = "本地版没有可处理的服务器邮件，本次未领取、删除或修改邮件";
		}
		else
		{
			switch (route)
			{
			default:
				if (!(route == "scene.activityHandler.getCalendarSignInAccumulativeReward"))
				{
					switch (route)
					{
					default:
						if (!(route == "scene.activityHandler.openSigninMonthZhizun"))
						{
							if (route == "scene.activityHandler.getLandingReward")
							{
								text = "本地版暂未实现该登录活动奖励，本次未领取奖励或扣费";
							}
							break;
						}
						goto case "scene.activityHandler.getSigninMonthDayReward";
					case "scene.activityHandler.getSigninMonthDayReward":
					case "scene.activityHandler.resigninMonthDayReward":
					case "scene.activityHandler.getSigninMonthTotalReward":
						text = "本地版暂未实现该月签到活动，本次未签到、领取奖励或扣费";
						break;
					}
					break;
				}
				goto case "scene.activityHandler.calendarSignIn";
			case "scene.activityHandler.calendarSignIn":
			case "scene.activityHandler.calendarReSignIn":
			case "scene.activityHandler.calendarAheadSignIn":
				text = "本地版暂未实现该签到活动，本次未签到、领取奖励或扣费";
				break;
			}
		}
		if (text != null)
		{
			return new JsonObject
			{
				["code"] = 400,
				["error"] = text,
				["msg"] = text
			};
		}
		return (JsonObject)state.GetType().GetMethod("HandleCoreBeforeFeatureAvailability", BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic).Invoke(state, new object[2] { route, request });
	}
}
