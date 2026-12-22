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
	internal JsonObject ComposeItem(JsonObject P_0)
	{
		return EconomySafety.ComposeItem(game, P_0);
	}
	private JsonObject ExchangeProp(JsonObject payload)
	{
		int num = ReadInt(payload, "tId", ReadInt(payload, "targetId", ReadInt(payload, "id", 0)));
		int num2 = ReadInt(payload, "sId", ReadInt(payload, "sourceId", ReadInt(payload, "itemId", 0)));
		int num3 = ReadInt(payload, "num", ReadInt(payload, "count", 0));
		if (num <= 0 || num2 <= 0)
		{
			return Error(400, "Missing source or target material");
		}
		if (num == num2)
		{
			return Error(400, "Source and target material must differ");
		}
		if (num3 <= 0 || num3 > 999999)
		{
			return Error(400, "Invalid exchange count");
		}
		if (!game.equipmentForgeCatalog.TryGetPropExchange(num, out JsonObject value) || !game.equipmentForgeCatalog.TryGetPropExchange(num2, out JsonObject value2))
		{
			return Error(400, "Source or target material cannot be exchanged");
		}
		int num4 = ReadInt(value, "type", 0);
		int num5 = ReadInt(value2, "type", 0);
		int num6 = ReadInt(value, "level", 0);
		int num7 = ReadInt(value2, "level", 0);
		if (num4 <= 0 || num5 <= 0 || num4 != num5)
		{
			return Error(400, "Source and target materials must have the same exchange type");
		}
		if (num6 <= 0 || num7 < num6)
		{
			return Error(400, "Source material must be at least the target material level");
		}
		if (game.Inventory.Count(num2) < num3)
		{
			return Error(500, $"Not enough source material ({num2})");
		}
		game.Inventory.Consume(num2, num3);
		JsonObject jsonObject = new JsonObject
		{
			["type"] = "item",
			["subType"] = num,
			["count"] = num3
		};
		game.Rewards.Grant(jsonObject);
		JsonObject value3 = new JsonObject
		{
			["type"] = "item",
			["subType"] = num2,
			["count"] = num3
		};
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["tId"] = num,
			["sId"] = num2,
			["num"] = num3,
			["targetId"] = num,
			["sourceId"] = num2,
			["consume"] = new JsonArray { value3 },
			["give"] = new JsonArray { jsonObject.DeepClone() },
			["targetCount"] = game.Inventory.Count(num),
			["sourceCount"] = game.Inventory.Count(num2)
		};
	}

	internal JsonObject ComposeValidatedItem(JsonObject payload)
	{
		int num = ReadInt(payload, "composeId", ReadInt(payload, "id", 0));
		if (num <= 0 || !game.equipmentForgeCatalog.TryGetCompose(num, out JsonObject value))
		{
			return Error(400, $"Compose recipe {num} is not configured");
		}
		JsonObject jsonObject = game.info["compose"]?.AsObject() ?? new JsonObject();
		game.info["compose"] = jsonObject;
		int composeMaxLevel = game.equipmentForgeCatalog.GetComposeMaxLevel();
		int num2 = Math.Clamp(ReadInt(jsonObject, "level", 1), 1, composeMaxLevel);
		int num3 = Math.Max(1, ReadInt(value, "composeLevel", 1));
		if (num2 < num3)
		{
			return Error(400, $"Compose level {num3} is required");
		}
		int num4 = Math.Clamp(ReadInt(payload, "count", 1), 1, 999);
		string text = ReadString(value, "targetType", "item").ToLowerInvariant();
		int num5 = ReadInt(value, "targetId", 0);
		if (ReadInt(value, "labelType", 0) == 6)
		{
			int job = ReadInt(value, "roleConditions", 0);
			if (num4 != 1 || text != "equipment" || !game.equipmentForgeCatalog.TryGetEquipment(num5, out var gear)
				|| !EquipmentContract.IsSpiritSlot(ReadString(gear,"part","")))
				return Error(400, "请逐件打造灵装");
			if (!new[] { "p1", "p2" }.Any(key => game.info[key] is JsonObject role && ReadInt(role,"charId",0) % 10 == job))
				return Error(400, "灵装与当前角色不匹配");
			if (game.info["bag"] is not JsonObject bag || bag["equip"] is not JsonObject items || items.Count >= ReadInt(bag,"equipBagMax",500))
				return Error(400, "装备背包已满");
		}
		bool flag = num5 <= 0;
		if (!flag)
		{
			bool flag2;
			switch (text)
			{
			case "item":
			case "equipment":
			case "feather":
				flag2 = true;
				break;
			default:
				flag2 = false;
				break;
			}
			flag = !flag2;
		}
		if (flag)
		{
			return Error(500, $"Compose recipe {num} has an invalid target");
		}
		char separator = DetectConsumeSeparator(value);
		int num6 = ReadInt(payload, "joinItem", ReadInt(payload, "luckyItem", 0));
		if (ReadInt(payload, "oneClick", 0) == 1)
		{
			if (ReadInt(value, "isOneclick", 0) != 1 || text != "item")
				return Error(400, "该配方不支持一键炼制");
			int high = num6 > 0 ? Math.Min(999, game.Inventory.Count(num6)) : 999;
			num4 = 0;
			while (num4 < high)
			{
				int trial = (num4 + high + 1) / 2;
				if (game.CanConsumeConfigured(ScaleConfiguredCounts(value, separator, trial), separator, out _))
					num4 = trial;
				else
					high = trial - 1;
			}
			if (num4 == 0) return Error(400, "炼制材料不足");
		}
		JsonObject config = ScaleConfiguredCounts(value, separator, num4);
		if (!game.CanConsumeConfigured(config, separator, out string error))
		{
			return Error(500, error);
		}
		int[] array = ParseIdList(ReadString(value, "joinId", "-1"), ';');
		if (num6 > 0)
		{
			if (!Enumerable.Contains(array, num6))
			{
				return Error(400, $"Lucky material {num6} is not valid for recipe {num}");
			}
			if (game.Inventory.Count(num6) < num4)
			{
				return Error(500, $"Not enough lucky material ({num6})");
			}
		}
		else if (array.Length != 0 && ReadInt(payload, "requireJoinItem", 0) == 1)
		{
			return Error(400, "This recipe requires a lucky material");
		}
		JsonArray jsonArray = game.ConsumeConfigured(config, separator);
		if (num6 > 0)
		{
			game.Inventory.Consume(num6, num4);
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = num6,
				["count"] = num4
			});
		}
		JsonObject levelConfig = (game.equipmentForgeCatalog.TryGetComposeLevel(num2, out JsonObject value2) ? value2 : new JsonObject());
		int vipLevel = Math.Max(0, ReadInt(game.info["vip"]?.AsObject(), "level", 0));
		double num7 = ComposeRate(value, levelConfig, num6, "succRate", vipLevel);
		double num8 = ComposeRate(value, levelConfig, num6, "specialRate", vipLevel);
		int num9 = 0;
		int num10 = 0;
		JsonArray jsonArray2 = new JsonArray();
		int num11 = 0;
		for (int num12 = 0; num12 < num4; num12++)
		{
			// 合成成功后才抽取额外奖励。失败仍按原规则累计境界经验。
			bool success = num7 >= 1.0 || Random.Shared.NextDouble() < num7;
			if (success)
			{
				num9++;
				bool bonus = num8 > 0 && (num8 >= 1.0 || Random.Shared.NextDouble() < num8);
				if (bonus && ReadInt(value, "specialPropId", -1) > 0) num10++;
			}
			double num15 = ComposeExpFactor(num2, num3);
			int num16 = (int)Math.Floor(Math.Max(0.0, ReadDouble(value, "composeEXP", 0.0)) * num15);
			double num17 = Math.Max(0.0, ReadDouble(game.info["vip"]?.AsObject(), "composeExpBate", 0.0));
			num11 += checked(num16 + (int)Math.Floor((double)num16 * num17));
		}
		// 合成界面只有主产物和额外奖励两个显示位。
		void Grant(string type, int id, int count)
		{
			if (count <= 0) return;
			var reward = new JsonObject { ["type"]=type, ["subType"]=id, ["count"]=count };
			game.Rewards.Grant(reward);
			if (type == "equipment" && ReadInt(value, "labelType", 0) == 6)
			{
				// 玄铸台按装备表逐项随机，客户端首次入包和重登使用同一份属性。
				var item = game.info["bag"]["equip"][reward["entityId"].ToString()].AsObject();
				var row = game.Config.Server("Equipment")[id.ToString()].AsObject();
				foreach (string key in EquipmentAttributeNames)
					if (TryReadRange(row, key, out int low, out int high))
						item[key] = Random.Shared.Next(low, high + 1);
				reward["data"] = item.DeepClone();
			}
			jsonArray2.Add(reward);
		}
		if (text == "item") Grant(text, num5, num9);
		else for (int i = 0; i < num9; i++) Grant(text, num5, 1);
		Grant("item", ReadInt(value, "specialPropId", 0), num10);
		int num18 = num2;
		int num19 = Math.Max(0, ReadInt(jsonObject, "exp", 0));
		AdvanceComposeProgress(jsonObject, num11, composeMaxLevel);
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["composeId"] = num,
			["attempts"] = num4,
			["compose"] = jsonObject.DeepClone(),
			["consume"] = jsonArray,
			["give"] = jsonArray2,
			["success"] = ((num9 > 0) ? 1 : 0),
			["isSuccess"] = ((num9 > 0) ? 1 : 0),
			["special"] = ((num10 > 0) ? 1 : 0),
			["isSpecial"] = ((num10 > 0) ? 1 : 0),
			["successCount"] = num9,
			["specialCount"] = num10,
			["successRate"] = num7,
			["specialRate"] = num8,
			["expGain"] = num11,
			["levelBefore"] = num18,
			["expBefore"] = num19
		};
	}

	private JsonObject AddComposeExp(JsonObject payload)
	{
		JsonObject jsonObject = game.info["compose"]?.AsObject() ?? new JsonObject();
		game.info["compose"] = jsonObject;
		int composeMaxLevel = game.equipmentForgeCatalog.GetComposeMaxLevel();
		int num = Math.Clamp(ReadInt(jsonObject, "level", 1), 1, composeMaxLevel);
		if (num >= composeMaxLevel)
		{
			return Error(400, "Compose level has reached its limit");
		}
		if (!game.equipmentForgeCatalog.TryGetComposeLevel(num, out JsonObject value))
		{
			return Error(500, $"Compose level {num} is not configured");
		}
		int num2 = Math.Max(0, ReadInt(value, "exp", 0) - ReadInt(jsonObject, "exp", 0));
		if (num2 <= 0)
		{
			return Error(400, "Compose level is ready to advance");
		}
		int num3 = Math.Max(1, ParsePositiveInt(game.equipmentForgeCatalog.GetCommon("composeExpTicket", "1")));
		int num4 = checked(num2 * num3);
		if (game.Wallet.Get("ticket") < num4)
		{
			return Error(500, "Not enough ticket");
		}
		game.Wallet.Set("ticket", game.Wallet.Get("ticket") - num4);
		AdvanceComposeProgress(jsonObject, num2, composeMaxLevel);
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["compose"] = jsonObject.DeepClone(),
			["consume"] = new JsonArray
			{
				new JsonObject
				{
					["type"] = "coin",
					["subType"] = "ticket",
					["count"] = num4
				}
			},
			["give"] = new JsonArray(),
			["expGain"] = num2,
			["ticket"] = game.Wallet.Get("ticket"),
			["pointTicket"] = game.Wallet.Get("ticket")
		};
	}

	private double ComposeExpFactor(int level, int requiredLevel)
	{
		int num = Math.Max(0, level - requiredLevel);
		double[] array = (from value in game.equipmentForgeCatalog.GetCommon("composeEXPindex", "1;0.5").Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
			select (!double.TryParse(value, NumberStyles.Float, CultureInfo.InvariantCulture, out var result)) ? 0.0 : result).ToArray();
		if (array.Length == 0 || num >= array.Length)
		{
			return 0.0;
		}
		return Math.Max(0.0, array[num]);
	}

	private double ComposeRate(JsonObject recipe, JsonObject levelConfig, int luckyId, string rateName, int vipLevel)
	{
		double num = Math.Clamp(ReadDouble(recipe, rateName, 0.0), 0.0, 1.0);
		double num2 = 0.0;
		if (ReadInt(recipe, "isBonus", 0) != 0)
		{
			num2 += Math.Max(0.0, ReadDouble(levelConfig, rateName, 0.0));
			num2 += Math.Max(0.0, ReadIndexedDouble(levelConfig, "vip" + char.ToUpperInvariant(rateName[0]) + rateName.Substring(1, rateName.Length - 1), vipLevel, 0.0));
			if (luckyId > 0 && game.equipmentForgeCatalog.TryGetProp(luckyId, out JsonObject value))
			{
				string[] array = ReadString(value, "attributeV1", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
				string[] array2 = ReadString(value, "attributeV2", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
				for (int i = 0; i < array.Length; i++)
				{
					if (string.Equals(array[i], rateName, StringComparison.Ordinal) && i < array2.Length && double.TryParse(array2[i], NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
					{
						num2 += Math.Max(0.0, result);
					}
				}
			}
		}
		return Math.Clamp(num * (1.0 + num2), 0.0, 1.0);
	}

	private static JsonObject ScaleConfiguredCounts(JsonObject config, char separator, int multiplier)
	{
		JsonObject jsonObject = config.DeepClone().AsObject();
		int[] source = (from value in SplitConfig(config, "consume_count", separator)
			select checked(ParsePositiveInt(value) * multiplier)).ToArray();
		jsonObject["consume_count"] = string.Join(separator, source.Select((int value) => value.ToString(CultureInfo.InvariantCulture)));
		return jsonObject;
	}

	private void AdvanceComposeProgress(JsonObject compose, int expGain, int maxLevel)
	{
		int i = Math.Clamp(ReadInt(compose, "level", 1), 1, maxLevel);
		int num = Math.Max(0, ReadInt(compose, "exp", 0)) + Math.Max(0, expGain);
		JsonObject value;
		for (; i < maxLevel && game.equipmentForgeCatalog.TryGetComposeLevel(i, out value); i++)
		{
			int num2 = Math.Max(0, ReadInt(value, "exp", 0));
			if (num2 <= 0 || num < num2)
			{
				break;
			}
			num -= num2;
		}
		compose["level"] = i;
		compose["exp"] = num;
	}
}
