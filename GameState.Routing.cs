using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	// 每个游戏实例只注册一次。Add 会在启动时发现重复路由，避免静默覆盖原有处理器。
	private readonly Dictionary<string, Func<JsonObject, JsonObject>> moduleRoutes = new(StringComparer.Ordinal);

	private void RegisterModules()
	{
		Shop.Register(moduleRoutes);
		Character.Register(moduleRoutes);
		Equipment.Register(moduleRoutes);
		Stages.Register(moduleRoutes);
		Pets.Register(moduleRoutes);
		Quests.Register(moduleRoutes);
		Items.Register(moduleRoutes);
	}

	internal const string EntryRoute = "connector.entryHandler.entry";

	/// <summary>
	/// 从 Handle 的状态锁和回滚保护内进入。TryHandle 返回 null 表示继续匹配，
	/// 包括失败在内的任何有效回包都必须终止匹配，防止重复扣款或重复发奖。
	/// </summary>
	private JsonObject DispatchRequest(string route, JsonObject payload)
	{
		// 这几个入口有独立的响应和结算流程，保留其在背包、成长统计之前的优先级。
		switch (route)
		{
		case "scene.characterHandler.setShowFashion":
			return Equipment.SetFashionVisibility(payload);
		case "scene.petHandler.soul":
			return Pets.PetSoul(payload);
		case "scene.copyHandler.canEnterCopy":
		case "scene.copyHandler.createSinglePlayerCopy":
		case "scene.copyHandler.sweep":
			if (Stages.TryStageRequest(route, payload) is JsonObject stage) return stage;
			break;
		}

		RecordHandlerContract.Normalize(this, info);
		if (RecordHandlerContract.TryHandle(this, route, payload) is JsonObject bag) return bag;

		var reply = PetTrialHandlerContract.TryHandle(this, route, payload)
			?? GiftHandlerContract.TryHandle(this, route, payload)
			?? AchievementHandlerContract.TryHandle(this, route, payload)
			?? DispatchWithProgress(route, payload);

		// 进入存档可能切换 info。这里必须使用当前存档，不能复用请求前的对象。
		if (route == EntryRoute && ReadInt(reply, "code", 0) == 200)
		{
			AchievementHandlerContract.OnEntry(this, reply);
			GiftHandlerContract.OnEntry(this, reply);
			PetTrialHandlerContract.OnEntry(this, reply);
		}
		RecordHandlerContract.Normalize(this, info);
		return reply;
	}

	private JsonObject DispatchWithProgress(string route, JsonObject payload)
	{
		var reply = LivenessHandlerContract.TryHandle(this, route, payload, out var growth);
		if (reply != null) return reply;

		reply = DailyHandlerContract.TryHandle(this, route, payload, out var abandonedStage);
		if (reply == null)
		{
			reply = route == EntryRoute ? EnterWithModules(payload)
				: TryFeatureRoute(route, payload) ?? DispatchWithQuests(route, payload);
			if (ReadInt(reply, "code", 0) == 200)
				DailyHandlerContract.Complete(this, route, payload, reply, abandonedStage);
		}
		LivenessHandlerContract.Complete(this, route, reply, growth);
		return reply;
	}

	/// <summary>按客户端模块选择处理器。共享购买入口需在普通商城之前按商品范围识别。</summary>
	private JsonObject TryFeatureRoute(string route, JsonObject payload)
	{
		int separator = route.LastIndexOf('.');
		if (separator < 0) return null;
		switch (route.AsSpan(0, separator))
		{
		case "scene.shopHandler":
			return Shop.TrySpecialPurchase(route, payload);
		case "scene.activityHandler":
			return ThreeHitHandlerContract.TryHandle(this, route, payload)
				?? Double11HandlerContract.TryHandle(this, route, payload)
				?? JumpHandlerContract.TryHandle(this, route, payload)
				?? MonthCardHandlerContract.TryHandle(this, route, payload)
				?? StriveGiftHandlerContract.TryHandle(this, route, payload)
				?? ActivityChallengeContract.TryHandle(this, route, payload)
				?? MonthlySigninContract.TryHandle(this, route, payload)
				?? FeatureAvailabilityContract.TryHandle(this, route, payload);
		case "scene.petHandler":
			return Pets.TrySpecialRequest(route, payload);
		case "scene.formationHandler":
		case "scene.magicWeaponHandler":
			return Equipment.TrySocket(route, payload);
		case "scene.characterHandler":
			return FeatureAvailabilityContract.TryHandle(this, route, payload)
				?? WardrobeContract.TryHandle(this, route, payload);
		case "scene.equipHandler":
			return WardrobeContract.TryHandle(this, route, payload);
		case "scene.mailHandler":
			return FeatureAvailabilityContract.TryHandle(this, route, payload);
		case "scene.giftHandler":
			return VipGiftContract.TryHandle(this, route, payload);
		case "scene.localAdminHandler":
			return CurrencyContract.TryHandle(this, route, payload);
		default:
			// 藏宝洞原协议按前缀拦截，未支持的子操作也由模块给出明确答复。
			return route.StartsWith("scene.cardHandler.", StringComparison.Ordinal)
				? CardHouseContract.TryHandle(this, route, payload) : null;
		}
	}


	private JsonObject DispatchWithQuests(string route, JsonObject payload)
	{
		var reply = QuestRecovery.Prepare(this, route, payload, out var before)
			?? DispatchBase(route, payload);
		QuestRecovery.Complete(this, route, reply, before);
		return reply;
	}

	/// <summary>按原入档的回包顺序写入各模块字段。日常和成长统计完成后，再写成就、礼包和试炼。</summary>
	private JsonObject EnterWithModules(JsonObject payload)
	{
		var started = DateTimeOffset.UtcNow;
		var reply = DispatchWithQuests(EntryRoute, payload);
		if (ReadInt(reply, "code", 0) != 200) return reply;

		WardrobeContract.OnEntry(this, reply);
		VipGiftContract.OnEntry(this, reply);
		CurrencyContract.OnEntry(this, reply);
		CardHouseContract.OnEntry(this, reply);
		Equipment.PrepareFormation(reply);
		ExchangeHandlerContract.OnEntry(this, reply);
		MonthlySigninContract.OnEntry(this, reply);
		ActivityChallengeContract.OnEntry(this, reply);
		StriveGiftHandlerContract.OnEntry(this, reply);
		MonthCardHandlerContract.OnEntry(this, reply);
		PetElfLotteryHandlerContract.OnEntry(this, reply, started.AddHours(8).ToString("yyyyMMdd", CultureInfo.InvariantCulture));
		JumpHandlerContract.OnEntry(this, reply, started.ToUnixTimeMilliseconds());
		ThreeHitHandlerContract.OnEntry(this, reply);
		return reply;
	}

	// 真灵和镶嵌协议有独立失败提示。恢复本次装配前的状态后仍由外层执行日常、成长结算。
	internal JsonObject ApplyEquipmentChange(Func<JsonObject> apply)
	{
		var previousInfo = info.DeepClone().AsObject();
		var previousUser = user.DeepClone().AsObject();
		try { return apply(); }
		catch (Exception error)
		{
			info = previousInfo;
			user = previousUser;
			RuntimeRepair.LogException(error);
			const string message = "操作未完成，已恢复本次修改";
			return new JsonObject { ["code"] = 500, ["error"] = message, ["msg"] = message };
		}
	}
}
