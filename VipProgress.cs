using System;
using System.Text.Json.Nodes;

/// <summary>
/// 按累计充值元数换算 VIP 经验。VipModelManager 使用累计经验，
/// 达到多个门槛时取 VIP 表中已满足条件的最高等级。
/// </summary>
internal static class VipProgress
{
	private const int MaxLevel = 8;

	/// <summary>经验 = 充值元数 × 100（与 1 元 = 100 点券同一口径）。</summary>
	internal const int ExpPerYuan = 100;

	/// <summary>根据累计元数计算等级和经验，返回独立的回包对象。</summary>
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

	/// <summary>按账户累计充值更新当前角色的 <c>info.vip</c>。</summary>
	internal static JsonObject Apply(GameState s, int rechargeMoney)
	{
		JsonObject jsonObject = Resolve(s, rechargeMoney);
		s.info["vip"] = jsonObject.DeepClone();
		return jsonObject;
	}

	/// <summary>下一等级的累计经验门槛，满级返回零。</summary>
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
