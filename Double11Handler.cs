using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class Double11HandlerContract
{

	private const string Key = "__localDouble11";

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static JsonObject Error(string t)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = t,
			["error"] = t
		};
	}

	private static JsonObject Table(GameState s, string n)
	{
		return (JsonObject)MarketplaceSpecialGrant.Table(s, n);
	}

	private static JsonObject Rules(GameState s)
	{
		JsonObject jsonObject = Table(s, "LocalDouble11Rules");
		if (N(jsonObject["version"]) != 1 || S(jsonObject["period"]) != "BeijingDay")
		{
			throw new InvalidOperationException("Invalid local limited shop rules");
		}
		return jsonObject;
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = s.info["__localDouble11"] as JsonObject;
		if (s.info["__localDouble11"] != null && (jsonObject == null || N(jsonObject["version"]) != 1))
		{
			throw new InvalidOperationException("Invalid limited shop save");
		}
		return jsonObject;
	}

	private static bool Active(GameState s)
	{
		return s.info["p1"] is JsonObject && StoryPrototype.ActiveRecord(s) != null;
	}

	private static bool Back(GameState s, string day)
	{
		return S(State(s)?["lastDay"]) != "" && string.CompareOrdinal(day, S(State(s)?["lastDay"])) < 0;
	}

	private static bool HasP2(GameState s)
	{
		return s.info["p2"] is JsonObject && N(s.info["p2"]["charId"]) > 0;
	}

	private static bool Role(GameState s, JsonObject row)
	{
		int num = N(row["roleConditions"]);
		return num == 0 || N(s.info["p1"]?["charId"]) % 10 == num || (HasP2(s) && N(s.info["p2"]?["charId"]) % 10 == num);
	}

	private static string Gate(GameState s, string day)
	{
		if (!Active(s))
		{
			return "请先进入有效存档";
		}
		JsonNode jsonNode = Rules(s)["functionOpen"];
		if (N(s.info["p1"]?["level"]) < N(jsonNode["level"]))
		{
			return "限时抢购需要角色达到10级";
		}
		bool flag = !(bool)StoryPrototype.IsStory(s);
		bool flag2 = false;
		int num = N(jsonNode["dungeonId"]);
		int num2 = N(jsonNode["taskId"]);
		if (num <= 0)
		{
			flag = true;
		}
		if (s.info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (N(item?["id"]) == num && N(item?["passNum"]) > 0)
				{
					flag = true;
				}
			}
		}
		if (num2 <= 0)
		{
			flag2 = true;
		}
		JsonArray jsonArray2 = (JsonArray)s.BuildClientQuestSnapshot();
		if (jsonArray2 != null)
		{
			foreach (JsonNode item2 in jsonArray2)
			{
				if (N(item2?["id"]) == num2 && N(item2?["status"]) == 3)
				{
					flag2 = true;
				}
			}
		}
		if (!flag || !flag2)
		{
			return "请先通关前置关卡并领取主线任务";
		}
		if (N(jsonNode["roleConditions"]) != 0 || N(jsonNode["hideAfterDungeonId"]) != 0)
		{
			throw new InvalidOperationException("Unsupported limited shop gate");
		}
		if (Back(s, day))
		{
			return "系统日期早于本档抢购记录，请校准日期";
		}
		return null;
	}

	private static int Limit(GameState s, JsonObject row)
	{
		int num = N(row["purchaseMaxNum"]);
		if (HasP2(s) && N(row["purchaseMaxNum_double"]) > 0)
		{
			num = N(row["purchaseMaxNum_double"]);
		}
		if (num < 1 || num > 999)
		{
			throw new InvalidOperationException("Invalid limited shop quota");
		}
		return num;
	}

	private static int Used(GameState s, string id, string day)
	{
		JsonObject jsonObject = State(s);
		int num = ((S(jsonObject?["day"]) == day) ? N(jsonObject?["used"]?[id], -1) : 0);
		if (jsonObject == null || (S(jsonObject?["day"]) == day && jsonObject?["used"]?[id] == null))
		{
			num = 0;
		}
		if (num < 0)
		{
			throw new InvalidOperationException("Invalid daily shop count");
		}
		return num;
	}

	private static JsonObject Writable(GameState s, string day)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["token"] = Guid.NewGuid().ToString("N")
			};
			s.info["__localDouble11"] = jsonObject;
		}
		if (S(jsonObject["day"]) != day)
		{
			jsonObject["day"] = day;
			jsonObject["used"] = new JsonObject();
		}
		jsonObject["lastDay"] = day;
		return jsonObject;
	}

	private static JsonObject Snapshot(GameState s, string day)
	{
		JsonObject jsonObject = new JsonObject();
		foreach (KeyValuePair<string, JsonNode> item in (JsonObject)Rules(s)["rows"])
		{
			JsonObject row = (JsonObject)item.Value;
			if (Role(s, row))
			{
				jsonObject[item.Key] = Math.Max(0, Limit(s, row) - Used(s, item.Key, day));
			}
		}
		return new JsonObject
		{
			["code"] = 200,
			["data"] = jsonObject,
			["localDouble11Token"] = S(State(s)?["token"]),
			["localDouble11Day"] = day,
			["localDouble11Rule"] = "每存档每日限购，北京时间0点重置；不使用全服库存"
		};
	}

	private static JsonObject Query(GameState s, string day)
	{
		string text = Gate(s, day);
		if (text != null)
		{
			return Error(text);
		}
		if (State(s) == null)
		{
			Writable(s, day);
			s.Save();
		}
		return Snapshot(s, day);
	}

	private static JsonObject Buy(GameState s, JsonObject q, string day)
	{
		string text = Gate(s, day);
		if (text != null)
		{
			return Error(text);
		}
		int num = N(q?["shopId"]);
		int num2 = ((q?["count"] == null) ? 1 : N(q["count"], -1));
		if (num2 < 1 || num2 > 999)
		{
			return Error("购买数量必须为1至999的整数");
		}
		if (!(Rules(s)["rows"]?[num.ToString()] is JsonObject jsonObject))
		{
			return Error("此历史商品未列入当前本地抢购清单");
		}
		if (!Role(s, jsonObject))
		{
			return Error("当前角色不适用此商品");
		}
		if (S(q?["localDouble11Token"]).Length != 32 || S(q?["localDouble11Token"]) != S(State(s)?["token"]))
		{
			return Error("本次购买已处理或存档已切换，请重新打开抢购");
		}
		int num3 = Used(s, num.ToString(), day);
		int num4 = Limit(s, jsonObject);
		if ((long)num3 + (long)num2 > num4)
		{
			return Error("超过本档今日剩余限购次数");
		}
		if (S(jsonObject["sell_type"]) != "item" || S(jsonObject["consume_type"]) != "coin")
		{
			throw new InvalidOperationException("Unsupported limited shop item");
		}
		string text2 = S(jsonObject["consume_subType"]);
		if (text2 != "ticket" && text2 != "spirit" && text2 != "yuanbao")
		{
			throw new InvalidOperationException("Unsupported limited shop currency");
		}
		int num5 = N(jsonObject["consume_count"], -1);
		int num6 = N(jsonObject["sell_count"], -1);
		int num7 = N(jsonObject["sell_subType"]);
		if (num5 < 1 || num6 < 1)
		{
			throw new InvalidOperationException("Invalid limited shop price");
		}
		long num8 = (long)num6 * (long)num2;
		long num9 = (long)num5 * (long)num2;
		if (num8 > int.MaxValue || num9 > int.MaxValue)
		{
			return Error("购买数量超出上限");
		}
		JsonObject jsonObject2 = Table(s, "Prop");
		if (!(jsonObject2[num7.ToString()] is JsonObject jsonObject3))
		{
			throw new InvalidOperationException("Missing limited shop prop");
		}
		int num10 = (int)s.GetMoney(text2);
		if (num10 < num9)
		{
			return Error("货币不足，本次未扣费");
		}
		Dictionary<int, long> dictionary = (Dictionary<int, long>)StriveGiftHandlerContract.Quantities(s.info);
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>(dictionary);
		dictionary2.TryGetValue(num7, out var value);
		dictionary2[num7] = checked(value + num8);
		text = (string)StriveGiftHandlerContract.Capacity(s.info, jsonObject2, dictionary, dictionary2);
		if (text != null)
		{
			return Error(text);
		}
		s.SetMoney(text2, num10 - (int)num9);
		if ((int)s.GetMoney(text2) != num10 - (int)num9)
		{
			throw new InvalidOperationException("Limited shop charge mismatch");
		}
		JsonObject jsonObject4 = new JsonObject
		{
			["type"] = "item",
			["subType"] = num7,
			["count"] = (int)num8,
			["isConsume"] = N(jsonObject3["isConsume"])
		};
		s.AddGiveToBag(jsonObject4);
		Dictionary<int, long> dictionary3 = (Dictionary<int, long>)StriveGiftHandlerContract.Quantities(s.info);
		foreach (KeyValuePair<int, long> item in dictionary2)
		{
			dictionary3.TryGetValue(item.Key, out var value2);
			if (value2 != item.Value)
			{
				throw new InvalidOperationException("Limited shop grant mismatch");
			}
		}
		JsonObject jsonObject5 = Writable(s, day);
		jsonObject5["used"][num.ToString()] = num3 + num2;
		jsonObject5["token"] = Guid.NewGuid().ToString("N");
		s.Save();
		JsonObject jsonObject6 = Snapshot(s, day);
		jsonObject6["shopId"] = num;
		jsonObject6["remain"] = num4 - num3 - num2;
		jsonObject6["give"] = new JsonArray(jsonObject4);
		jsonObject6["consume"] = new JsonArray(new JsonObject
		{
			["type"] = "coin",
			["subType"] = text2,
			["count"] = (int)num9
		});
		return jsonObject6;
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		string day = DateTime.UtcNow.AddHours(8.0).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
		switch (route)
		{
		case "scene.shopHandler.getLimitShopInfo":
			return Query(s, day);
		case "scene.shopHandler.buyGlobalLimitShop":
			return Buy(s, q, day);
		case "scene.activityHandler.getDouble11LoadingReward":
			return Error("当前没有折扣券商品，领券功能暂未开放");
		case "scene.shopHandler.buy":
			if (Rules(s)["sourceIds"]?[N(q?["shopId"]).ToString()] != null)
			{
				return Error("请通过限时抢购入口购买，不能绕过每日限购");
			}
			break;
		}
		return (JsonObject)s.HandleCoreBeforeLocalDouble11(route, q);
	}
}
