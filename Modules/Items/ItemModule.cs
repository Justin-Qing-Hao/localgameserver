using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>背包、合成和分解。</summary>
internal sealed partial class ItemModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.itemHandler.useItem", UseItem);
		routes.Add("scene.itemHandler.sellObject", SellItem);
		routes.Add("scene.itemHandler.propExchange", ExchangeProp);
		routes.Add("scene.itemHandler.composeAll", ComposeItem);
		routes.Add("scene.itemHandler.compose", ComposeItem);
		routes.Add("scene.itemHandler.updateComposeByTicket", AddComposeExp);
		routes.Add("scene.equipHandler.gemResolve", ResolveGem);
		routes.Add("scene.haloHandler.haloItemResolve", ResolveHaloItem);
		routes.Add("scene.skillHandler.secretItemResolve", ResolveSecretItem);
	}
}
