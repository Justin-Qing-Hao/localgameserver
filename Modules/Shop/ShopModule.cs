using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>商城和商店。</summary>
internal sealed partial class ShopModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.shopHandler.getMall", payload => MallShelfContract.Handle(game, payload));
		routes.Add("scene.shopHandler.getMysteryShop", _ => GetMysteryShop());
		routes.Add("scene.shopHandler.buyMall", BuyMall);
		routes.Add("scene.shopHandler.batchBuyMall", BatchBuyMall);
		routes.Add("scene.shopHandler.buy", BuyShop);
		routes.Add("scene.shopHandler.buyMysteryShop", BuyMysteryShop);
		routes.Add("scene.shopHandler.buyMysteryShopCount", BuyMysteryShopCount);
	}

	// 试炼商品由更早的试炼校验处理。活动商品先按编号分流，普通商品再进入订单流程。
	internal JsonObject TrySpecialPurchase(string route, JsonObject payload) =>
		ThreeHitHandlerContract.TryHandle(game, route, payload)
		?? Double11HandlerContract.TryHandle(game, route, payload)
		?? MonthCardHandlerContract.TryHandle(game, route, payload)
		?? StriveGiftHandlerContract.TryHandle(game, route, payload)
		?? ExchangeHandlerContract.TryHandle(game, route, payload)
		?? CurrencyContract.TryHandle(game, route, payload);

	internal void PrepareEntry(JsonObject entered)
	{
		FullMallContract.SyncLimits(game, entered);
		entered["localMall"] = game.Config.Mall.DeepClone();
	}
}
