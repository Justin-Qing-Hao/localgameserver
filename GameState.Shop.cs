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
		return ShopPurchaseConsistency.Buy(this, payload);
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
		return ShopPurchaseConsistency.Batch(this, payload);
	}

	private JsonObject BuyMallGood(MallGood good, int count)
	{
		int num = checked(good.ConsumeCount * count);
		int money = GetMoney(good.ConsumeSubType);
		if (money < num)
		{
			return Error(500, "Not enough " + good.ConsumeSubType);
		}
		SetMoney(good.ConsumeSubType, money - num);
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

	internal void AddGiveToBag(JsonObject give)
	{
		if (ReadString(give,"type","")=="petElf")
		{
			var reward=MarketplaceSpecialGrant.Grant(this,"petElf",ReadInt(give,"subType",0));
			foreach(var field in reward) give[field.Key]=field.Value?.DeepClone();
			return;
		}
		EquipmentContract.Add(this, give);
	}

	internal int GetMoney(string subType)
	{
		return PetTrialHandlerContract.Money(this, subType);
	}

	internal void SetMoney(string subType, int value)
	{
		PetTrialHandlerContract.SetMoney(this, subType, value);
	}

}
