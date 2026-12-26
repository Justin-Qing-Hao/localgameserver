using System;
using System.Globalization;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class StageModule
{
	private const int WildMaterialMultiplier = 100;

	internal JsonArray BuildCopyDrops(int mid, int rnd)
	{
		var drops = BuildBaseDrops(mid, rnd, BlessingRewards.ForDrops(game));
		if (!WildStage(mid)) return drops;

		// 只放大怪物实际掉落的蛮荒材料，宝箱在请求时另行生成，避免拾取和结算再次乘倍数。
		foreach (var node in drops)
			if (node is JsonObject drop && drop["type"]?.ToString() == "item" &&
				ReadInt(drop, "subType", 0) is >= 101045001 and <= 101045999)
				drop["count"] = checked(ReadInt(drop, "count", 1) * WildMaterialMultiplier);
		return drops;
	}

	private static void AddDropValues(JsonArray result, int monsterId, int deathIndex, DropDefinition drop, uint seed, BlessingRewards.DropBonus bonus = default)
	{
		if (drop.Exp > 0)
		{
			result.Add(CreateDrop(result.Count, monsterId, deathIndex, "coin", "exp", bonus.ExpCount(drop.Exp)));
		}
		if (drop.Spirit > 0)
		{
			result.Add(CreateDrop(result.Count, monsterId, deathIndex, "coin", "spirit", bonus.SpiritCount(drop.Spirit)));
		}
		int itemCount = Math.Clamp(drop.ItemMaxNum, 0, 10);
		for (int i = 0; i < itemCount; i++)
		{
			int itemId = bonus.Item(drop, seed + (uint)i);
			if (itemId > 0)
			{
				result.Add(CreateDrop(result.Count, monsterId, deathIndex, "item", itemId.ToString(CultureInfo.InvariantCulture), 1));
			}
		}
		int equipmentCount = Math.Clamp(drop.EquipMaxNum, 0, 10);
		for (int j = 0; j < equipmentCount; j++)
		{
			int equipmentId = bonus.Equipment(drop, seed + 1000 + (uint)j);
			if (equipmentId > 0)
			{
				result.Add(CreateDrop(result.Count, monsterId, deathIndex, "equipment", equipmentId.ToString(CultureInfo.InvariantCulture), 1));
			}
		}
	}

	internal static JsonObject CreateDrop(int dropIndex, int monsterId, int index, string type, string subType, int count)
	{
		return new JsonObject
		{
			["dropIndex"] = dropIndex,
			["monsterId"] = monsterId,
			["index"] = index,
			["type"] = type,
			["subType"] = subType,
			["count"] = count
		};
	}

	private JsonArray BuildBaseDrops(int mid, int rnd, BlessingRewards.DropBonus bonus)
	{
		JsonArray result = new JsonArray();
		if (!game.dungeonCatalog.TryGet(mid, out var definition))
		{
			DiagnosticLog.Write($"[drop] no Dungeon.json entry for mid={mid}");
			return result;
		}
		for (int i = 0; i < definition.MonsterIds.Length; i++)
		{
			int monsterId = definition.MonsterIds[i];
			int count = ((i < definition.MonsterCounts.Length) ? Math.Clamp(definition.MonsterCounts[i], 0, 999) : 0);
			count = StageContract.ScaleCount(game, mid, monsterId, count);
			if (monsterId <= 0 || count <= 0)
			{
				continue;
			}
			int[] dropIds = ((i < definition.DropIds.Length) ? definition.DropIds[i] : Array.Empty<int>());
			for (int j = 0; j < count; j++)
			{
				foreach (int dropId in dropIds)
				{
					if (game.dropCatalog.TryGet(dropId, out DropDefinition drop))
					{
						AddDropValues(result, monsterId, j, drop.ForStage(game, mid), StableHash(rnd, mid, monsterId, j, dropId), bonus);
					}
				}
			}
		}
		return result;
	}
}
