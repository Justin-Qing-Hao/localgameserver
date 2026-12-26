#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class ShopModule
{
	private JsonObject GetMysteryShop()
	{
		return new JsonObject
		{
			["code"] = 200,
			["mysteryShop"] = new JsonObject
			{
				["count"] = 0,
				["stall"] = new JsonObject()
			}
		};
	}

	private JsonObject BuyMall(JsonObject payload)
	{
		return FullMallContract.Buy(game, payload);
	}

	private JsonObject BuyShop(JsonObject payload)
	{
		int num = ReadInt(payload, "shopId", 0);
		if (num > 0 && game.Config.Client("Shop")[num.ToString(CultureInfo.InvariantCulture)] is JsonObject row && ReadInt(row,"type",0)==6)
			return ShopPurchaseConsistency.BuyTimeShop(game, payload, row, DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8)).DateTime);
		int count = Math.Clamp(ReadInt(payload, "count", 1), 1, 999);
		if (!game.shopCatalog.TryGet(num, out var good))
		{
			return Error(500, $"Unknown shop item {num}");
		}
		return BuyMallGood(good, count);
	}

	private JsonObject BuyMysteryShop(JsonObject payload)
	{
		return Error(503, "Mystery shop is disabled in local mode");
	}

	private JsonObject BuyMysteryShopCount(JsonObject payload)
	{
		return Error(503, "Mystery shop is disabled in local mode");
	}

	private JsonObject BatchBuyMall(JsonObject payload)
	{
		return FullMallContract.Batch(game, payload);
	}

	private JsonObject BuyMallGood(MallGood good, int count)
	{
		int num = checked(good.ConsumeCount * count);
		if (!game.Wallet.TrySpend(good.ConsumeSubType, num))
		{
			return Error(500, "Not enough " + good.ConsumeSubType);
		}
		JsonObject jsonObject = CreateMallGive(good, checked(good.SellCount * count));
		game.Rewards.Grant(jsonObject);
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["consume"] = new JsonArray
			{
				new JsonObject
				{
					["type"] = good.ConsumeType,
					["subType"] = good.ConsumeSubType,
					["count"] = num
				}
			},
			["give"] = new JsonArray { jsonObject.DeepClone() }
		};
	}

	private JsonObject CreateMallGive(MallGood good, int count)
	{
		JsonObject jsonObject = new JsonObject
		{
			["type"] = good.SellType,
			["subType"] = good.SellSubType,
			["count"] = count
		};
		if (!string.Equals(good.SellType, "item", StringComparison.OrdinalIgnoreCase))
		{
			jsonObject["entityId"] = $"mall_{good.ShopId}_{Guid.NewGuid():N}";
		}
		return jsonObject;
	}
}
