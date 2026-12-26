using System;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
    internal const long MaxExactSpirit = CurrencyService.MaxSpirit;
    internal long SpiritBalance => Wallet.Spirit;
    internal int SpiritForCosts => Wallet.SpiritForCosts;
    internal void StoreSpirit(long value) => Wallet.SetSpirit(value);

    internal static long SavedSpirit(JsonObject account) =>
        long.TryParse(account["jingshu"]?.ToString(),out var value) ? value : 0;
}
