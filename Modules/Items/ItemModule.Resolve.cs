#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class ItemModule
{
	private JsonObject ResolveGem(JsonObject payload)
	{
		return ResolveConfiguredItem(payload, ResolveKind.Gem);
	}

	private JsonObject ResolveHaloItem(JsonObject payload)
	{
		return ResolveConfiguredItem(payload, ResolveKind.HaloItem);
	}

	private JsonObject ResolveSecretItem(JsonObject payload)
	{
		return ResolveConfiguredItem(payload, ResolveKind.SecretItem);
	}

	private JsonObject ResolveConfiguredItem(JsonObject payload, ResolveKind kind)
	{
		int num = ReadInt(payload, "itemId", ReadInt(payload, "propId", ReadInt(payload, "id", 0)));
		int num2 = Math.Clamp(ReadInt(payload, "count", ReadInt(payload, "num", 1)), 1, 999);
		if (num <= 0)
		{
			return Error(400, "Missing itemId");
		}
		if (!game.equipmentForgeCatalog.TryGetResolve((int)kind, num, out JsonObject value))
		{
			return Error(400, $"Item {num} is not configured for resolution");
		}
		if (kind == ResolveKind.Gem && ReadInt(value, "isResolve", 0) != 1)
		{
			return Error(500, "This gem cannot be resolved");
		}
		if (game.Inventory.Count(num) < num2)
		{
			return Error(500, $"Not enough item {num}");
		}
		JsonArray value2 = new JsonArray
		{
			new JsonObject
			{
				["type"] = "item",
				["subType"] = num,
				["count"] = num2
			}
		};
		JsonObject jsonObject = new JsonObject();
		int num3 = 0;
		checked
		{
			switch (kind)
			{
			case ResolveKind.Gem:
			{
				int[] array = ParseIntRange(ReadString(value, "num", string.Empty), ';');
				if (array.Length == 0 || array[0] <= 0)
				{
					return Error(500, $"Resolution output for {num} is invalid");
				}
				int num6 = array[0] * num2;
				int num7 = ((array.Length > 1) ? array[1] : array[0]) * num2;
				if (num7 < num6)
				{
					int num8 = num7;
					num7 = num6;
					num6 = num8;
				}
				num3 = Random.Shared.Next(num6, num7 + 1);
				int num9 = ReadInt(value, "propId", 0);
				if (num9 <= 0)
				{
					return Error(500, $"Resolution output for {num} is missing");
				}
				jsonObject = new JsonObject
				{
					["type"] = "item",
					["subType"] = num9,
					["count"] = num3
				};
				break;
			}
			case ResolveKind.HaloItem:
			{
				int num5 = ReadInt(value, "haloId", -1);
				if (num5 > 0 && !IsHaloActive(num5))
				{
					return Error(500, $"Halo {num5} is not active");
				}
				num3 = Math.Max(0, ReadInt(value, "haloMoney", 0)) * num2;
				if (num3 <= 0)
				{
					return Error(500, $"Resolution output for {num} is invalid");
				}
				game.Wallet.Set("haloMoney", game.Wallet.Get("haloMoney") + num3);
				jsonObject = new JsonObject
				{
					["type"] = "coin",
					["subType"] = "haloMoney",
					["count"] = num3
				};
				break;
			}
			case ResolveKind.SecretItem:
			{
				num3 = Math.Max(0, ReadInt(value, "count", 0)) * num2;
				int num4 = ReadInt(value, "subType", 0);
				if (num3 <= 0 || num4 <= 0)
				{
					return Error(500, $"Resolution output for {num} is invalid");
				}
				jsonObject = new JsonObject
				{
					["type"] = ReadString(value, "type", "item"),
					["subType"] = num4,
					["count"] = num3
				};
				break;
			}
			}
			game.Inventory.Consume(num, num2);
			if (!(ReadString(jsonObject, "type", "item") == "coin"))
			{
				game.Rewards.Grant(jsonObject);
			}
			game.Save();
			return new JsonObject
			{
				["code"] = 200,
				["itemId"] = num,
				["count"] = num2,
				["consume"] = value2,
				["give"] = new JsonArray { jsonObject.DeepClone() },
				["outputCount"] = num3,
				["haloMoney"] = game.Wallet.Get("haloMoney"),
				["totalSpirit"] = game.Wallet.Get("spirit"),
				["spirit"] = game.Wallet.Get("spirit"),
				["ticket"] = game.Wallet.Get("ticket"),
				["pointTicket"] = game.Wallet.Get("ticket"),
				["yuanbao"] = game.Wallet.Get("yuanbao")
			};
		}
	}

	internal bool IsHaloActive(int haloId)
	{
		return (game.info["halo"]?["bag"]?.AsObject())?[haloId.ToString(CultureInfo.InvariantCulture)] is JsonObject;
	}

	internal static int[] ParseIntRange(string value, char separator)
	{
		return (from part in value.Split(separator, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select int.TryParse(part, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) ? result : 0 into id
			where id > 0
			select id).ToArray();
	}
}
