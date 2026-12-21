using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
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
		return FullMallContract.Buy(this, payload);
	}

	private JsonObject BuyShop(JsonObject payload)
	{
		int num = ReadInt(payload, "shopId", 0);
		if (num > 0 && PetRule("Shop", num.ToString()) is JsonObject row && ReadInt(row,"type",0)==6)
			return ShopPurchaseConsistency.BuyTimeShop(this, payload, row, DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8)).DateTime);
		int count = Math.Clamp(ReadInt(payload, "count", 1), 1, 999);
		if (!shopCatalog.TryGet(num, out var good))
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
		return FullMallContract.Batch(this, payload);
	}

	private JsonObject BuyMallGood(MallGood good, int count)
	{
		int num = checked(good.ConsumeCount * count);
		if (!Wallet.TrySpend(good.ConsumeSubType, num))
		{
			return Error(500, "Not enough " + good.ConsumeSubType);
		}
		JsonObject jsonObject = CreateMallGive(good, checked(good.SellCount * count));
		AddGiveToBag(jsonObject);
		Save();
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

	// 保留原玩法调用的接口，余额、物品与发奖规则由同一组服务实现。
	internal void AddGiveToBag(JsonObject give) => Rewards.Grant(give);
	internal int GetMoney(string subType) => Wallet.Get(subType);
	internal void SetMoney(string subType, int value) => Wallet.Set(subType, value);
}
