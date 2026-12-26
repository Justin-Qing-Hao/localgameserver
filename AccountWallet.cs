using System.Text.Json.Nodes;

/// <summary>
/// 跨存档共享的账户字段。独立快照中可能保留上次切档时的旧余额。
/// 离开当前角色前捕获钱包，加载目标快照后覆盖这些字段，再按累计充值重算 VIP。
/// </summary>
internal static class AccountWallet
{
	/// <summary>沿用账户级货币清单，试炼和活动专属货币仍随各存档保存。</summary>
	private static readonly string[] Currencies = new string[5] { "ticket", "yuanbao", "spirit", "baoquan", "haloMoney" };

	/// <summary>账户累计充值记录，以元为单位。</summary>
	private static readonly string[] Counters = new string[3] { "rechargeMoney", "rechargeMoney2", "totalRechargeMoney" };

	/// <summary>一次性领取标记必须随账户切换，防止换档后重复领首充。</summary>
	private static readonly string[] Flags = new string[1] { "firstRechargeClaimed" };

	internal static JsonObject Capture(GameState s)
	{
		JsonObject jsonObject = new JsonObject();
		foreach (string item in Currencies)
		{
			if (item=="spirit") jsonObject[item]=s.Wallet.Spirit;
			else jsonObject[item] = s.Wallet.Get(item);
		}
		foreach (string item2 in Counters)
		{
			jsonObject[item2] = GameState.ReadInt(s.user, item2, 0);
		}
		foreach (string item3 in Flags)
		{
			jsonObject[item3] = GameState.ReadInt(s.user, item3, 0);
		}
		return jsonObject;
	}

	internal static void Restore(GameState s, JsonObject wallet)
	{
		if (wallet == null)
		{
			return;
		}
		foreach (string item in Currencies)
		{
			if (wallet[item] != null)
			{
				if (item=="spirit") s.Wallet.SetSpirit(long.Parse(wallet[item].ToString()));
				else s.Wallet.Set(item, GameState.ReadInt(wallet, item, 0));
			}
		}
		foreach (string item2 in Counters)
		{
			if (wallet[item2] != null)
			{
				s.user[item2] = GameState.ReadInt(wallet, item2, 0);
			}
		}
		foreach (string item3 in Flags)
		{
			if (wallet[item3] != null)
			{
				s.user[item3] = GameState.ReadInt(wallet, item3, 0);
			}
		}
		// VIP 进度由累计充值推导，和钱包一样不能被存档位快照覆盖
		VipProgress.Apply(s, GameState.ReadInt(s.user, "totalRechargeMoney", GameState.ReadInt(s.user, "rechargeMoney", 0)));
	}
}
