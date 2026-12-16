using System;
using System.Text.Json.Nodes;

/// <summary>
/// VIP progress driven by recharged money.
///
/// The rule (as shown by the client's <c>VipModelManager</c>): 1 元 = 100 VIP 经验,
/// and the level is the highest row in the <c>VIP</c> table whose <c>vipExp</c> threshold
/// is reached — i.e. every yuan of top-up advances the bar by 100 and filling it
/// promotes to the next level.
/// </summary>
internal static class VipProgress
{
	private const int MaxLevel = 8;

	/// <summary>经验 = 充值元数 × 100（与 1 元 = 100 点券同一口径）。</summary>
	internal const int ExpPerYuan = 100;

	/// <summary>Resolves the VIP state for a cumulative recharge amount (yuan).</summary>
	internal static JsonObject Resolve(GameState s, int rechargeMoney)
	{
		int exp = (rechargeMoney > 0) ? (int)Math.Min(int.MaxValue, (long)rechargeMoney * ExpPerYuan) : 0;
		return new JsonObject
		{
			["level"] = LevelOf(s, exp),
			["exp"] = exp
		};
	}

	internal static int LevelOf(GameState s, int exp)
	{
		JsonObject table = s.FeatureTable("VIP");
		int level = 0;
		foreach (System.Collections.Generic.KeyValuePair<string, JsonNode> item in table)
		{
			if (!int.TryParse(item.Key, out int value) || value < 0 || value > MaxLevel)
			{
				continue;
			}
			if (exp >= GameState.ReadInt(item.Value as JsonObject, "vipExp", 0) && value > level)
			{
				level = value;
			}
		}
		return level;
	}

	/// <summary>Re-derives <c>info.vip</c> from the account's cumulative recharge.</summary>
	internal static JsonObject Apply(GameState s, int rechargeMoney)
	{
		JsonObject jsonObject = Resolve(s, rechargeMoney);
		s.info["vip"] = jsonObject.DeepClone();
		return jsonObject;
	}

	/// <summary>Threshold of the next level, or 0 when already at the cap.</summary>
	internal static int NextThreshold(GameState s, int level)
	{
		if (level >= MaxLevel)
		{
			return 0;
		}
		JsonObject row = s.FeatureTable("VIP")[(level + 1).ToString()] as JsonObject;
		return GameState.ReadInt(row, "vipExp", 0);
	}
}
