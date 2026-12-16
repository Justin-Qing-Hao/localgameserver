using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	// Thin seams kept so the dispatch table and lifecycle hooks stay untouched.
	// Implementation lives in FairyContract.
	private JsonObject ActivateFairy(JsonObject payload)
	{
		return FairyContract.ActivateFairy(this, payload);
	}

	private JsonObject UpgradeFairy(JsonObject payload)
	{
		return FairyContract.UpgradeFairy(this, payload);
	}

	private JsonObject EvolveFairy(JsonObject payload)
	{
		return FairyContract.EvolveFairy(this, payload);
	}

	private JsonObject TrainFairy(JsonObject payload, int operation)
	{
		return FairyContract.TrainFairy(this, payload, operation);
	}

	private JsonObject UpgradeFairyHalo(JsonObject payload)
	{
		return FairyContract.UpgradeFairyHalo(this, payload);
	}

	private void NormalizeFairyState(bool seedMaterials = true)
	{
		FairyContract.NormalizeFairyState(this, seedMaterials);
	}
}
