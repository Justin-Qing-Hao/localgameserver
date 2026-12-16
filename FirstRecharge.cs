using System;
using System.Text.Json.Nodes;

/// <summary>
/// 首充奖励（RechargeFirst）。
///
/// 客户端 `RechargeFirst` 从 entry 的 `info.rechargeActivity` 读取活动状态：
///   0 = 未充值（显示「充值」）  1 = 可领取（显示「领取」）  2 = 已领取
///
/// 领取状态记在**账号**上（`user.firstRechargeClaimed`），因此只有一个存档能领，
/// 领取后其它存档打开首充页看到的是「已领取」。
/// </summary>
internal static class FirstRecharge
{
	private const string ClaimedKey = "firstRechargeClaimed";

	private const string ActivityKey = "firstRecharge";

	/// <summary>活动 id 取自 Common 表第 1 行的 firstRecharge（本档配置为 1100008）。</summary>
	internal static int ActivityId(GameState s)
	{
		try
		{
			return GameState.ReadInt(s.FeatureTable("Common")["1"] as JsonObject, ActivityKey, 0);
		}
		catch
		{
			return 0;
		}
	}

	/// <summary>把首充活动状态写进 entry 的 info，客户端据此渲染页签。</summary>
	internal static void Decorate(GameState s, JsonObject info)
	{
		int id = ActivityId(s);
		if (id <= 0)
		{
			return;
		}
		JsonObject obj = (info["rechargeActivity"] as JsonObject) ?? new JsonObject();
		info["rechargeActivity"] = obj;
		obj[id.ToString()] = new JsonObject
		{
			["id"] = id,
			["status"] = Status(s)
		};
	}

	internal static int Status(GameState s)
	{
		if (Claimed(s))
		{
			return 2;
		}
		return (GameState.ReadInt(s.user, "rechargeMoney", 0) > 0) ? 1 : 0;
	}

	internal static bool Claimed(GameState s)
	{
		return GameState.ReadInt(s.user, ClaimedKey, 0) != 0;
	}

	/// <summary>领取首充奖励；已领取或未充值则拒绝。</summary>
	internal static JsonObject Claim(GameState s, JsonObject request)
	{
		int id = ActivityId(s);
		if (id <= 0)
		{
			return Error("首充活动未配置");
		}
		int want = GameState.ReadInt(request, "id", id);
		if (want != 0 && want != id)
		{
			return Error("首充活动编号不匹配");
		}
		lock (s.stateGate)
		{
			if (Claimed(s))
			{
				return Error("首充奖励已领取");
			}
			if (GameState.ReadInt(s.user, "rechargeMoney", 0) <= 0)
			{
				return Error("尚未充值，无法领取首充奖励");
			}
			int ticket = TicketReward(s);
			if (ticket > 0)
			{
				s.SetMoney("ticket", s.GetMoney("ticket") + ticket);
			}
			s.user[ClaimedKey] = 1;
			s.Save();
			JsonObject jsonObject = new JsonObject
			{
				["code"] = 200,
				["consume"] = new JsonArray(),
				["give"] = new JsonArray()
			};
			if (ticket > 0)
			{
				jsonObject["give"].AsArray().Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "ticket",
					["count"] = ticket
				});
			}
			return jsonObject;
		}
	}

	/// <summary>奖励点券数，来自 game-config/FirstRecharge.json，缺省 1000。</summary>
	private static int TicketReward(GameState s)
	{
		try
		{
			JsonObject table = s.FeatureTable("FirstRecharge");
			return GameState.ReadInt(table, "ticket", 1000);
		}
		catch
		{
			return 1000;
		}
	}

	private static JsonObject Error(string message)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = message,
			["msg"] = message
		};
	}
}
