using System;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class ShopPurchaseConsistency
{

	private static int Int(JsonNode v, int fallback = -1) => GameConfigService.Integer(v, fallback);

	private static string Str(JsonNode v)
	{
		return (v == null) ? "" : v.ToString();
	}

	private static JsonObject Error(string text)
	{
		return new JsonObject
		{
			["code"] = 500,
			["error"] = text,
			["msg"] = text
		};
	}

	internal static JsonObject BuyTimeShop(GameState s, JsonObject request, JsonObject row, DateTime now)
	{
		bool Active(string key, bool start)
		{
			string text = Str(row[key]);
			return text == "-1" || (DateTime.TryParseExact(text, "yyyy/M/d-H:mm:ss", System.Globalization.CultureInfo.InvariantCulture,
				System.Globalization.DateTimeStyles.None, out var limit) && (start ? now >= limit : now <= limit));
		}
		if (!Active("shelfTime", true) || !Active("underTime", false))
			return Error("该商品不在出售时间内");
		string key = Str(row["id"]);
		int count = request.ContainsKey("count") ? Int(request["count"], -1) : 1;
		int price = Int(row["consume_count"]), units = Int(row["sell_count"]), id = Int(row["sell_subType"]);
		string type = Str(row["sell_type"]);
		if (count < 1 || count > 999 || price < 1 || units < 1 || (long)price*count > int.MaxValue ||
			(long)units*count > int.MaxValue || Str(row["consume_type"]) != "coin" || Str(row["consume_subType"]) != "ticket")
			return Error("时光商店购买数量或价格无效");
		var info = s.info;
		if (info["bag"] is not JsonObject bag || Int(info["p1"]?["level"]) < Int(row["showLevel"],1))
			return Error("请先进入满足等级要求的存档");
		int bought = Int(info["shop"]?[key]?["buyCount"],0), limit = Int(row["purchaseMaxNum"],-1);
		if ((long)bought+count > int.MaxValue || (limit > 0 && (long)bought+count > limit))
			return Error("已达到该商品的限购数量");
		int cost = price * count, balance = s.GetMoney("ticket");
		if (balance < cost) return Error("点券不足");
		if (type == "item")
		{
			if (s.Config.Server("Prop")[id.ToString()] == null) return Error("缺少物品配置");
			string error = s.Inventory.CheckPurchase(new JsonArray(row.DeepClone()), new JsonArray(count), fullMall: false);
			if (error != null) return Error(error);
		}
		else if (type == "equipment" || type == "feather")
		{
			string slot = type == "equipment" ? "equip" : "feather";
			if (((bag[slot] as JsonObject)?.Count ?? 0) + (long)units*count > Int(bag[slot+"BagMax"],slot=="equip"?500:24))
				return Error("背包空间不足");
		}
		else return Error("不支持该商品类型");
		var before = info.DeepClone();
		var user = s.user.DeepClone();
		try
		{
			var give = s.Rewards.GrantPurchase(row, count, fullMall: false);
			if (!s.Wallet.TrySpend("ticket", cost)) throw new InvalidOperationException("点券不足");
			info["shop"] ??= new JsonObject();
			var record = new JsonObject { ["buyCount"] = bought+count };
			info["shop"][key] = record;
			s.Save();
			return new JsonObject {
				["code"]=200, ["shop"]=new JsonObject { [key]=record.DeepClone() },
				["consume"]=new JsonArray(new JsonObject { ["type"]="coin", ["subType"]="ticket", ["count"]=cost }),
				["give"]=give
			};
		}
		catch
		{
			s.info = before.AsObject();
			s.user = user.AsObject();
			return Error("时光商店购买失败，已回滚");
		}
	}
}
