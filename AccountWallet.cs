using System.Text.Json.Nodes;

/// <summary>
/// Account-level wallet.
///
/// Currency lives on <c>user</c>, but each save slot keeps its own account snapshot
/// (<c>ExtraRecords</c>), so switching slots used to restore a stale copy of the wallet.
/// The local build treats every slot as one account, so the wallet is captured before a
/// slot switch and re-applied afterwards; a top-up therefore applies to every save.
/// </summary>
internal static class AccountWallet
{
	/// <summary>Currencies handled by <c>SetMoneyBeforeCurrency</c> / <c>GetMoneyBeforeCurrency</c>.</summary>
	private static readonly string[] Currencies = new string[5] { "ticket", "yuanbao", "spirit", "baoquan", "haloMoney" };

	/// <summary>Recharge counters kept on the account object.</summary>
	private static readonly string[] Counters = new string[3] { "rechargeMoney", "rechargeMoney2", "totalRechargeMoney" };

	/// <summary>One-off account flags; must survive a save-slot switch.</summary>
	private static readonly string[] Flags = new string[1] { "firstRechargeClaimed" };

	internal static JsonObject Capture(GameState s)
	{
		JsonObject jsonObject = new JsonObject();
		foreach (string item in Currencies)
		{
			if (item=="spirit") jsonObject[item]=s.SpiritBalance;
			else jsonObject[item] = s.GetMoney(item);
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
				if (item=="spirit") s.StoreSpirit(long.Parse(wallet[item].ToString()));
				else s.SetMoney(item, GameState.ReadInt(wallet, item, 0));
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
