using System;
using System.Linq;

internal sealed class DropDefinition
{
	internal int Id { get; }

	internal int Exp { get; }

	internal int Spirit { get; }

	internal int ItemMaxNum { get; }

	internal int EquipMaxNum { get; }

	internal int[] ItemIds { get; }

	internal double[] ItemProbabilities { get; }

	internal int[] EquipmentIds { get; }

	internal double[] EquipmentProbabilities { get; }

	internal DropDefinition(int id, int exp, int spirit, int itemMaxNum, int equipMaxNum, int[] itemIds, double[] itemProbabilities, int[] equipmentIds, double[] equipmentProbabilities)
	{
		Id = id;
		Exp = exp;
		Spirit = spirit;
		ItemMaxNum = itemMaxNum;
		EquipMaxNum = equipMaxNum;
		ItemIds = itemIds;
		ItemProbabilities = itemProbabilities;
		EquipmentIds = equipmentIds;
		EquipmentProbabilities = equipmentProbabilities;
	}

	internal int[][] RoleEquipment { get; init; } = Array.Empty<int[]>();

	internal DropDefinition ForStage(GameState game, int mid)
	{
		if (mid is not (1 or 2 or 3 or 30010 or 30020 or 30030) || EquipMaxNum == 0) return this;
		int role = GameState.GetBaseRoleId(GameState.ReadInt(game.info["p1"] as System.Text.Json.Nodes.JsonObject, "charId", 2001)) - 2001;
		return new DropDefinition(Id, Exp, Spirit, ItemMaxNum, EquipMaxNum, ItemIds, ItemProbabilities,
			RoleEquipment[role], EquipmentProbabilities);
	}

	internal int SelectItem(uint seed)
	{
		return Select(ItemIds, ItemProbabilities, seed);
	}

	internal int SelectEquipment(uint seed)
	{
		return Select(EquipmentIds, EquipmentProbabilities, seed);
	}

	internal static int Select(int[] ids, double[] probabilities, uint seed)
	{
		int[] array = ids.Where((int id) => id > 0).ToArray();
		if (array.Length == 0)
		{
			return 0;
		}
		if (probabilities.Length != 0 && probabilities.All((double value) => value >= 0.0 && value <= 1.0))
		{
			double num = probabilities.Take(ids.Length).Sum();
			double num2 = (double)(seed % 1000000) / 1000000.0;
			if (num <= 1.000001)
			{
				double num3 = 0.0;
				for (int num4 = 0; num4 < ids.Length && num4 < probabilities.Length; num4++)
				{
					if (ids[num4] > 0)
					{
						num3 += probabilities[num4];
						if (num2 < num3)
						{
							return ids[num4];
						}
					}
				}
				return 0;
			}
		}
		if (probabilities.Length == ids.Length && probabilities.Any((double value) => value > 0.0))
		{
			double num5 = probabilities.Sum((double value) => Math.Max(0.0, value));
			if (num5 > 0.0)
			{
				double num6 = (double)(seed % 1000000) / 1000000.0 * num5;
				for (int num7 = 0; num7 < ids.Length; num7++)
				{
					num6 -= Math.Max(0.0, probabilities[num7]);
					if (num6 < 0.0)
					{
						if (ids[num7] <= 0)
						{
							return 0;
						}
						return ids[num7];
					}
				}
			}
		}
		return array[seed % (uint)array.Length];
	}
}
