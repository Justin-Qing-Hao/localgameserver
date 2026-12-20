using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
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
		if (!equipmentForgeCatalog.TryGetPropExchange(num, out JsonObject value) || !equipmentForgeCatalog.TryGetPropExchange(num2, out JsonObject value2))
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
		if (GetBagItemCount(num2) < num3)
		{
			return Error(500, $"Not enough source material ({num2})");
		}
		ConsumeBagItem(num2, num3);
		JsonObject jsonObject = new JsonObject
		{
			["type"] = "item",
			["subType"] = num,
			["count"] = num3
		};
		AddGiveToBag(jsonObject);
		JsonObject value3 = new JsonObject
		{
			["type"] = "item",
			["subType"] = num2,
			["count"] = num3
		};
		Save();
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
			["targetCount"] = GetBagItemCount(num),
			["sourceCount"] = GetBagItemCount(num2)
		};
	}

	private JsonObject DismantleEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		string text = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing entityId");
		}
		checked
		{
			if (info["bag"] is JsonObject jsonObject)
			{
				JsonObject jsonObject2 = FindBagItem(jsonObject, text, "equipment", out string bagKey);
				if (jsonObject2 != null)
				{
					if (!string.Equals(ReadString(jsonObject2, "type", "equipment"), "equipment", StringComparison.OrdinalIgnoreCase) || !equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject2, "id", 0), out JsonObject _))
					{
						return Error(400, "Only configured equipment can be dismantled");
					}
					if (ReadInt(jsonObject2, "lock", 0) != 0)
					{
						return Error(400, "Locked equipment cannot be dismantled");
					}
					int num = Math.Max(1, ReadInt(jsonObject2, "count", 1));
					JsonArray value2 = new JsonArray
					{
						new JsonObject
						{
							["type"] = "equipment",
							["subType"] = ReadInt(jsonObject2, "id", 0),
							["count"] = num,
							["entityId"] = text
						}
					};
					JsonArray jsonArray = new JsonArray();
					if (jsonObject2["inlay"] is JsonObject jsonObject3)
					{
						foreach (KeyValuePair<string, JsonNode> item in jsonObject3)
						{
							int inlaidItemId = GetInlaidItemId(item.Value);
							if (inlaidItemId > 0)
							{
								JsonObject jsonObject4 = new JsonObject
								{
									["type"] = "item",
									["subType"] = inlaidItemId,
									["count"] = num
								};
								AddGiveToBag(jsonObject4);
								jsonArray.Add(jsonObject4);
							}
						}
					}
					int val = ParsePositiveInt(equipmentForgeCatalog.GetCommon("equLevelSell", "100"));
					int num2 = Math.Max(1, ReadInt(jsonObject2, "level", 0)) * Math.Max(1, val) * num;
					SetMoney("spirit", GetMoney("spirit") + num2);
					jsonArray.Add(new JsonObject
					{
						["type"] = "coin",
						["subType"] = "spirit",
						["count"] = num2
					});
					jsonObject[bagKey].AsObject().Remove(text);
					Save();
					return new JsonObject
					{
						["code"] = 200,
						["entityId"] = text,
						["consume"] = value2,
						["give"] = jsonArray,
						["totalSpirit"] = GetMoney("spirit"),
						["spirit"] = GetMoney("spirit"),
						["ticket"] = GetMoney("ticket"),
						["pointTicket"] = GetMoney("ticket"),
						["yuanbao"] = GetMoney("yuanbao"),
						["haloMoney"] = GetMoney("haloMoney")
					};
				}
			}
			return Error(404, "Equipment was not found in the bag");
		}
	}

	private JsonObject ComposeItemBeforeEconomySafety(JsonObject payload)
	{
		int num = ReadInt(payload, "composeId", ReadInt(payload, "id", 0));
		if (num <= 0 || !equipmentForgeCatalog.TryGetCompose(num, out JsonObject value))
		{
			return Error(400, $"Compose recipe {num} is not configured");
		}
		JsonObject jsonObject = info["compose"]?.AsObject() ?? new JsonObject();
		info["compose"] = jsonObject;
		int composeMaxLevel = equipmentForgeCatalog.GetComposeMaxLevel();
		int num2 = Math.Clamp(ReadInt(jsonObject, "level", 1), 1, composeMaxLevel);
		int num3 = Math.Max(1, ReadInt(value, "composeLevel", 1));
		if (num2 < num3)
		{
			return Error(400, $"Compose level {num3} is required");
		}
		int num4 = Math.Clamp(ReadInt(payload, "count", 1), 1, 999);
		string text = ReadString(value, "targetType", "item").ToLowerInvariant();
		int num5 = ReadInt(value, "targetId", 0);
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
			int high = num6 > 0 ? Math.Min(999, GetBagItemCount(num6)) : 999;
			num4 = 0;
			while (num4 < high)
			{
				int trial = (num4 + high + 1) / 2;
				if (CanConsumeConfigured(ScaleConfiguredCounts(value, separator, trial), separator, out _))
					num4 = trial;
				else
					high = trial - 1;
			}
			if (num4 == 0) return Error(400, "炼制材料不足");
		}
		JsonObject config = ScaleConfiguredCounts(value, separator, num4);
		if (!CanConsumeConfigured(config, separator, out string error))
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
			if (GetBagItemCount(num6) < num4)
			{
				return Error(500, $"Not enough lucky material ({num6})");
			}
		}
		else if (array.Length != 0 && ReadInt(payload, "requireJoinItem", 0) == 1)
		{
			return Error(400, "This recipe requires a lucky material");
		}
		JsonArray jsonArray = ConsumeConfigured(config, separator);
		if (num6 > 0)
		{
			ConsumeBagItem(num6, num4);
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = num6,
				["count"] = num4
			});
		}
		JsonObject levelConfig = (equipmentForgeCatalog.TryGetComposeLevel(num2, out JsonObject value2) ? value2 : new JsonObject());
		int vipLevel = Math.Max(0, ReadInt(info["vip"]?.AsObject(), "level", 0));
		double num7 = ComposeRate(value, levelConfig, num6, "succRate", vipLevel);
		double num8 = ComposeRate(value, levelConfig, num6, "specialRate", vipLevel);
		int num9 = 0;
		int num10 = 0;
		JsonArray jsonArray2 = new JsonArray();
		int num11 = 0;
		for (int num12 = 0; num12 < num4; num12++)
		{
			int num13;
			if (!(num7 >= 1.0))
			{
				num13 = ((Random.Shared.NextDouble() < num7) ? 1 : 0);
				if (num13 == 0)
				{
					goto IL_0463;
				}
			}
			else
			{
				num13 = 1;
			}
			if (!(num8 > 0.0))
			{
				goto IL_0463;
			}
			int num14 = ((num8 >= 1.0 || Random.Shared.NextDouble() < num8) ? 1 : 0);
			goto IL_0464;
			IL_0463:
			num14 = 0;
			goto IL_0464;
			IL_0464:
			bool flag3 = (byte)num14 != 0;
			if (num13 != 0)
			{
				num9++;
				if (flag3 && ReadInt(value, "specialPropId", -1) > 0)
				{
					num10++;
				}
			}
			double num15 = ComposeExpFactor(num2, num3);
			int num16 = (int)Math.Floor(Math.Max(0.0, ReadDouble(value, "composeEXP", 0.0)) * num15);
			double num17 = Math.Max(0.0, ReadDouble(info["vip"]?.AsObject(), "composeExpBate", 0.0));
			num11 += checked(num16 + (int)Math.Floor((double)num16 * num17));
		}
		// The result panel has one slot for the main product and one for the bonus.
		void Grant(string type, int id, int count)
		{
			if (count <= 0) return;
			var reward = new JsonObject { ["type"]=type, ["subType"]=id, ["count"]=count };
			AddGiveToBag(reward);
			jsonArray2.Add(reward);
		}
		if (text == "item") Grant(text, num5, num9);
		else for (int i = 0; i < num9; i++) Grant(text, num5, 1);
		Grant("item", ReadInt(value, "specialPropId", 0), num10);
		int num18 = num2;
		int num19 = Math.Max(0, ReadInt(jsonObject, "exp", 0));
		AdvanceComposeProgress(jsonObject, num11, composeMaxLevel);
		Save();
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
		JsonObject jsonObject = info["compose"]?.AsObject() ?? new JsonObject();
		info["compose"] = jsonObject;
		int composeMaxLevel = equipmentForgeCatalog.GetComposeMaxLevel();
		int num = Math.Clamp(ReadInt(jsonObject, "level", 1), 1, composeMaxLevel);
		if (num >= composeMaxLevel)
		{
			return Error(400, "Compose level has reached its limit");
		}
		if (!equipmentForgeCatalog.TryGetComposeLevel(num, out JsonObject value))
		{
			return Error(500, $"Compose level {num} is not configured");
		}
		int num2 = Math.Max(0, ReadInt(value, "exp", 0) - ReadInt(jsonObject, "exp", 0));
		if (num2 <= 0)
		{
			return Error(400, "Compose level is ready to advance");
		}
		int num3 = Math.Max(1, ParsePositiveInt(equipmentForgeCatalog.GetCommon("composeExpTicket", "1")));
		int num4 = checked(num2 * num3);
		if (GetMoney("ticket") < num4)
		{
			return Error(500, "Not enough ticket");
		}
		SetMoney("ticket", GetMoney("ticket") - num4);
		AdvanceComposeProgress(jsonObject, num2, composeMaxLevel);
		Save();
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
			["ticket"] = GetMoney("ticket"),
			["pointTicket"] = GetMoney("ticket")
		};
	}

	private double ComposeExpFactor(int level, int requiredLevel)
	{
		int num = Math.Max(0, level - requiredLevel);
		double[] array = (from value in equipmentForgeCatalog.GetCommon("composeEXPindex", "1;0.5").Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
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
			if (luckyId > 0 && equipmentForgeCatalog.TryGetProp(luckyId, out JsonObject value))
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
		for (; i < maxLevel && equipmentForgeCatalog.TryGetComposeLevel(i, out value); i++)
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

	private JsonObject RefineEquipment(JsonObject payload)
	{
		return RefineEquipment(payload, legacyProtocol: false);
	}

	private JsonObject IntensifyEquipment(JsonObject payload)
	{
		return RefineEquipment(payload, legacyProtocol: true);
	}

	private JsonObject RefineEquipment(JsonObject payload, bool legacyProtocol)
	{
		NormalizeForgePayload(payload);
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = FindForgeItem(text);
		if (jsonObject == null)
		{
			return Error(404, "Equipment " + text + " was not found");
		}
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		int num = Math.Max(0, ReadInt(jsonObject, "level", 0));
		int num2 = Math.Max(0, ReadInt(value, "refineMax", 0));
		if (num2 <= 0 || num >= num2)
		{
			return Error(500, "Equipment refinement has reached its configured limit");
		}
		int num3 = ReadInt(value, "series", 0);
		if (!equipmentForgeCatalog.TryGetRefine(num3, num + 1, out JsonObject value2))
		{
			return Error(500, $"Refinement configuration is missing for series {num3}, level {num + 1}");
		}
		int num4 = ReadInt(payload, "stoneId", ReadInt(payload, "itemId", 0));
		int num5 = ReadInt(payload, "luckyId", 0);
		JsonArray jsonArray;
		if (legacyProtocol && num4 > 0)
		{
			int num6 = ConfiguredCoinCost(value2, "spirit", ';');
			if (GetMoney("spirit") < num6)
			{
				return Error(500, "Not enough spirit");
			}
			if (GetBagItemCount(num4) < 1)
			{
				return Error(500, $"Refinement stone {num4} is not in the bag");
			}
			if (num5 > 0 && GetBagItemCount(num5) < 1)
			{
				return Error(500, $"Lucky stone {num5} is not in the bag");
			}
			if (num5 > 0 && num5 == num4 && GetBagItemCount(num4) < 2)
			{
				return Error(500, "A refinement stone cannot also be consumed as a lucky stone from a single stack");
			}
			string item = SplitConfig(value2, "consume_subType", ';').Zip(SplitConfig(value2, "consume_type", ';'), (string subType, string type) => (subType: subType, type: type)).FirstOrDefault(((string subType, string type) pair) => string.Equals(pair.type, "item", StringComparison.OrdinalIgnoreCase)).subType;
			if (string.IsNullOrWhiteSpace(item) || !Enumerable.Contains(ParseIdList(item, '+'), num4))
			{
				return Error(400, $"Refinement stone {num4} is not valid for this equipment");
			}
			jsonArray = new JsonArray();
			if (num6 > 0)
			{
				SetMoney("spirit", GetMoney("spirit") - num6);
				jsonArray.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "spirit",
					["count"] = num6
				});
			}
			ConsumeBagItem(num4, 1);
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = num4,
				["count"] = 1
			});
			if (num5 > 0)
			{
				ConsumeBagItem(num5, 1);
				jsonArray.Add(new JsonObject
				{
					["type"] = "item",
					["subType"] = num5,
					["count"] = 1
				});
			}
		}
		else
		{
			if (!CanConsumeRefine(value2, out string error))
			{
				return Error(500, error);
			}
			jsonArray = ConsumeRefine(value2);
		}
		int num7 = num;
		jsonObject["level"] = num + 1;
		jsonObject["intensifyExp"] = 0;
		SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject2 = EquipmentMutationResponse(jsonObject, jsonArray, Math.Max(1, ReadInt(jsonObject, "level", 0) - num7));
		jsonObject2["isSuccess"] = 1;
		jsonObject2["intensifyExp"] = ReadInt(jsonObject, "intensifyExp", 0);
		jsonObject2["legacy"] = legacyProtocol;
		jsonObject2["part"] = ReadString(payload, "part", ReadString(jsonObject, "part", "equipment"));
		jsonObject2["pNum"] = ReadInt(payload, "pNum", ReadInt(info["p1"]?.AsObject(), "pNum", 1));
		return jsonObject2;
	}

	private static int ConfiguredCoinCost(JsonObject config, string subtype, char separator)
	{
		string[] array = SplitConfig(config, "consume_type", separator);
		string[] array2 = SplitConfig(config, "consume_subType", separator);
		string[] array3 = SplitConfig(config, "consume_count", separator);
		for (int i = 0; i < array.Length; i++)
		{
			if (string.Equals(array[i], "coin", StringComparison.OrdinalIgnoreCase) && i < array2.Length && string.Equals(array2[i], subtype, StringComparison.OrdinalIgnoreCase))
			{
				if (i >= array3.Length)
				{
					return 0;
				}
				return ParsePositiveInt(array3[i]);
			}
		}
		return 0;
	}

	private bool CanConsumeRefine(JsonObject refine, out string error)
	{
		error = string.Empty;
		string[] array = SplitConfig(refine, "consume_type", ';');
		string[] array2 = SplitConfig(refine, "consume_subType", ';');
		string[] array3 = SplitConfig(refine, "consume_count", ';');
		for (int i = 0; i < array.Length; i++)
		{
			string text = array[i];
			string text2 = ((i < array2.Length) ? array2[i] : string.Empty);
			int num = ParsePositiveInt((i < array3.Length) ? array3[i] : "0");
			if (num == 0 || text == "-1")
			{
				continue;
			}
			if (text == "coin")
			{
				if (GetMoney(text2) < num)
				{
					error = "Not enough " + text2;
					return false;
				}
			}
			else if (!(text != "item") && ((IEnumerable<int>)ParseIdList(text2, '+')).Sum((Func<int, int>)GetBagItemCount) < num)
			{
				error = "Not enough refinement material (" + text2 + ")";
				return false;
			}
		}
		return true;
	}

	private JsonArray ConsumeRefine(JsonObject refine)
	{
		JsonArray jsonArray = new JsonArray();
		string[] array = SplitConfig(refine, "consume_type", ';');
		string[] array2 = SplitConfig(refine, "consume_subType", ';');
		string[] array3 = SplitConfig(refine, "consume_count", ';');
		for (int i = 0; i < array.Length; i++)
		{
			string text = array[i];
			string text2 = ((i < array2.Length) ? array2[i] : string.Empty);
			int num = ParsePositiveInt((i < array3.Length) ? array3[i] : "0");
			if (num == 0 || text == "-1")
			{
				continue;
			}
			if (text == "coin")
			{
				SetMoney(text2, GetMoney(text2) - num);
				jsonArray.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = text2,
					["count"] = num
				});
			}
			else
			{
				if (text != "item")
				{
					continue;
				}
				int num2 = num;
				int[] array4 = ParseIdList(text2, '+');
				foreach (int num3 in array4)
				{
					int num4 = Math.Min(num2, GetBagItemCount(num3));
					if (num4 > 0)
					{
						ConsumeBagItem(num3, num4);
						jsonArray.Add(new JsonObject
						{
							["type"] = "item",
							["subType"] = num3,
							["count"] = num4
						});
						num2 -= num4;
						if (num2 == 0)
						{
							break;
						}
					}
				}
			}
		}
		return jsonArray;
	}

	private JsonObject AdvanceEquipment(JsonObject payload, bool useTicket)
	{
		NormalizeForgePayload(payload);
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = FindForgeItem(text);
		if (jsonObject == null)
		{
			return Error(404, "Equipment " + text + " was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		int id = ReadInt(jsonObject, "id", 0);
		if (!equipmentForgeCatalog.TryGetEquipment(id, out JsonObject value) || !equipmentForgeCatalog.TryGetAdvance(id, out JsonObject value2))
		{
			return Error(500, "This equipment has no configured advancement");
		}
		int num = ReadInt(value2, "targetId", 0);
		if (num <= 0 || !equipmentForgeCatalog.TryGetEquipment(num, out JsonObject value3))
		{
			return Error(500, $"Advancement target {num} is not configured");
		}
		JsonArray jsonArray = new JsonArray();
		if (useTicket)
		{
			int num2 = Math.Max(0, ReadInt(value2, "equAdvanceTicket", 0));
			if (num2 <= 0)
			{
				return Error(500, "Ticket advancement is not configured for this equipment");
			}
			if (GetMoney("ticket") < num2)
			{
				return Error(500, "Not enough ticket");
			}
			SetMoney("ticket", GetMoney("ticket") - num2);
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = "ticket",
				["count"] = num2
			});
		}
		else
		{
			if (!CanConsumeAdvance(value2, out string error))
			{
				return Error(500, error);
			}
			jsonArray = ConsumeAdvance(value2);
		}
		int num3 = ReadInt(value, "isAdvance", 0);
		var soul = jsonObject["sealedSoul"] as JsonObject;
		jsonObject.Remove("pendingResetAttr");
		string[] equipmentAttributeNames = EquipmentAttributeNames;
		foreach (string text2 in equipmentAttributeNames)
		{
			int num4;
			int min;
			int max;
			if (useTicket)
			{
				int bonus = SoulBonus(soul,text2);
				if (bonus != 0) jsonObject[text2] = ReadInt(jsonObject,text2,0)-bonus;
				num4 = MapAttributeToTarget(jsonObject, value, value3, text2)+bonus;
			}
			else if (num3 == 1 && TryReadRange(value2, text2, out min, out max))
			{
				num4 = ReadInt(jsonObject, text2, 0) + Random.Shared.Next(min, max + 1);
			}
			else
			{
				if (!TryReadRange(value3, text2, out var min2, out var max2))
				{
					continue;
				}
				num4 = Random.Shared.Next(min2, max2 + 1)+SoulBonus(soul,text2);
			}
			jsonObject[text2] = num4;
		}
		jsonObject["id"] = num;
		jsonObject["name"] = ReadString(value3, "name", ReadString(jsonObject, "name", string.Empty));
		jsonObject["type"] = "equipment";
		jsonObject["part"] = ReadString(value3, "part", ReadString(jsonObject, "part", "equipment"));
		jsonObject["quality"] = ReadInt(value3, "quality", ReadInt(jsonObject, "quality", 1));
		jsonObject["forgeSchemaVersion"] = 2;
		SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject2 = EquipmentMutationResponse(jsonObject, jsonArray);
		jsonObject2["buffs"] = info["buffs"]?.DeepClone() ?? new JsonArray();
		return jsonObject2;
	}

	private bool CanConsumeAdvance(JsonObject advance, out string error)
	{
		return CanConsumeConfigured(advance, DetectConsumeSeparator(advance), out error);
	}

	private JsonArray ConsumeAdvance(JsonObject advance)
	{
		return ConsumeConfigured(advance, DetectConsumeSeparator(advance));
	}

	private JsonObject InlayEquipment(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		if (payload["i"] == null && payload["pos"] != null)
		{
			int num = ReadNodeInt(payload["pos"], 1);
			payload["i"] = Math.Max(0, num - 1);
		}
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = FindForgeItem(text);
		if (jsonObject == null)
		{
			return Error(404, "Equipment " + text + " was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		int[] array = ParseHoleQualities(value);
		int num2 = ReadInt(payload, "i", ReadInt(payload, "index", -1));
		if (num2 < 0 || num2 >= array.Length)
		{
			return Error(400, "Invalid gem slot");
		}
		int num3 = ReadInt(payload, "itemId", ReadInt(payload, "gemId", ReadInt(payload, "propId", 0)));
		if (!equipmentForgeCatalog.TryGetProp(num3, out JsonObject value2) || !IsGem(value2))
		{
			return Error(400, $"Item {num3} is not a configured gem");
		}
		JsonObject jsonObject2 = jsonObject["inlay"]?.AsObject()?.DeepClone().AsObject() ?? new JsonObject();
		if (GetInlaidItemId(jsonObject2[num2.ToString()]) > 0)
		{
			return Error(500, "Gem slot is already occupied");
		}
		int holeQuality = GetHoleQuality(jsonObject, array, num2);
		if (ReadInt(value2, "quality", 0) > holeQuality)
		{
			return Error(500, "Gem quality exceeds hole quality");
		}
		int num4 = ReadInt(value2, "propType", 0);
		foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
		{
			int inlaidItemId = GetInlaidItemId(item.Value);
			if (inlaidItemId > 0 && equipmentForgeCatalog.TryGetProp(inlaidItemId, out JsonObject value3) && ReadInt(value3, "propType", -1) == num4)
			{
				return Error(500, "An equipment cannot contain two gems of the same type");
			}
		}
		if (GetBagItemCount(num3) < 1)
		{
			return Error(500, $"Gem {num3} is not in the bag");
		}
		ConsumeBagItem(num3, 1);
		jsonObject2[num2.ToString()] = num3;
		jsonObject["inlay"] = jsonObject2;
		JsonArray consume = new JsonArray
		{
			new JsonObject
			{
				["type"] = "item",
				["subType"] = num3,
				["count"] = 1
			}
		};
		SaveEquipmentMutation(jsonObject);
		return EquipmentMutationResponse(jsonObject, consume);
	}

	private static void NormalizeLegacyInlayPayload(JsonObject payload)
	{
		if (payload["entityId"] == null && payload["eId"] != null)
		{
			payload["entityId"] = payload["eId"].DeepClone();
		}
		if (payload["i"] == null && payload["pos"] != null)
		{
			int num = ReadNodeInt(payload["pos"], 1);
			payload["i"] = Math.Max(0, num - 1);
		}
	}

	private static void NormalizeForgePayload(JsonObject payload)
	{
		string[] array;
		if (payload["entityId"] == null)
		{
			array = new string[3] { "eId", "equipEntityId", "equipmentEntityId" };
			foreach (string propertyName in array)
			{
				if (payload[propertyName] != null)
				{
					payload["entityId"] = payload[propertyName].DeepClone();
					break;
				}
			}
		}
		if (payload["targetId"] == null)
		{
			array = new string[3] { "targetEntityId", "toEntityId", "dstEntityId" };
			foreach (string propertyName2 in array)
			{
				if (payload[propertyName2] != null)
				{
					payload["targetId"] = payload[propertyName2].DeepClone();
					break;
				}
			}
		}
		if (payload["index"] == null && payload["slot"] != null)
		{
			payload["index"] = payload["slot"].DeepClone();
		}
		if (payload["index"] == null && payload["i"] != null)
		{
			payload["index"] = payload["i"].DeepClone();
		}
		if (payload["attr"] != null)
		{
			return;
		}
		array = new string[3] { "attribute", "attrName", "propName" };
		foreach (string propertyName3 in array)
		{
			if (payload[propertyName3] != null)
			{
				payload["attr"] = payload[propertyName3].DeepClone();
				break;
			}
		}
	}

	private JsonObject UninlayEquipment(JsonObject payload, bool all)
	{
		NormalizeForgePayload(payload);
		if (payload["i"] == null && payload["pos"] != null)
		{
			int num = ReadNodeInt(payload["pos"], 1);
			payload["i"] = Math.Max(0, num - 1);
		}
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = FindForgeItem(text);
		if (jsonObject == null)
		{
			return Error(404, "Equipment " + text + " was not found");
		}
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		int[] array = ParseHoleQualities(value);
		JsonObject jsonObject2 = jsonObject["inlay"]?.AsObject()?.DeepClone().AsObject() ?? new JsonObject();
		if (!all)
		{
			int num2 = ReadInt(payload, "i", ReadInt(payload, "index", -1));
			if (num2 < 0 || num2 >= array.Length)
			{
				return Error(400, "Invalid gem slot");
			}
		}
		string[] obj = (all ? jsonObject2.Select((KeyValuePair<string, JsonNode> pair) => pair.Key).ToArray() : new string[1] { ReadInt(payload, "i", ReadInt(payload, "index", -1)).ToString(CultureInfo.InvariantCulture) });
		JsonArray jsonArray = new JsonArray();
		string[] array2 = obj;
		foreach (string propertyName in array2)
		{
			int inlaidItemId = GetInlaidItemId(jsonObject2[propertyName]);
			if (inlaidItemId > 0)
			{
				jsonObject2.Remove(propertyName);
				JsonObject jsonObject3 = new JsonObject
				{
					["type"] = "item",
					["subType"] = inlaidItemId,
					["count"] = 1
				};
				AddGiveToBag(jsonObject3);
				jsonArray.Add(jsonObject3);
			}
		}
		jsonObject["inlay"] = jsonObject2;
		SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject4 = EquipmentMutationResponse(jsonObject, new JsonArray());
		jsonObject4["give"] = jsonArray;
		return jsonObject4;
	}

	private JsonObject UpgradeEquipmentHole(JsonObject payload)
	{
		NormalizeForgePayload(payload);
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = FindForgeItem(text);
		if (jsonObject == null)
		{
			return Error(404, "Equipment " + text + " was not found");
		}
		NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		int[] array = ParseHoleQualities(value);
		int num = ReadInt(payload, "i", ReadInt(payload, "index", -1));
		if (num < 0 || num >= array.Length)
		{
			return Error(400, "Invalid gem slot");
		}
		int holeQuality = GetHoleQuality(jsonObject, array, num);
		int num2 = ReadInt(value, "holeLevMax", holeQuality);
		if (holeQuality >= num2)
		{
			return Error(500, "Gem hole quality has reached its configured limit");
		}
		if (!equipmentForgeCatalog.TryGetGemPunch(holeQuality, out JsonObject value2))
		{
			return Error(500, $"No hole upgrade is configured for quality {holeQuality}");
		}
		char separator = DetectConsumeSeparator(value2);
		if (!CanConsumeConfigured(value2, separator, out string error))
		{
			return Error(500, error);
		}
		JsonArray consume = ConsumeConfigured(value2, separator);
		JsonObject jsonObject2 = (JsonObject)(jsonObject["gemHole"] = jsonObject["gemHole"]?.AsObject() ?? new JsonObject());
		jsonObject2[num.ToString()] = holeQuality + 1;
		SaveEquipmentMutation(jsonObject);
		return EquipmentMutationResponse(jsonObject, consume);
	}

	private JsonObject EquipFormation(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = info["bag"]?.AsObject() ?? CreateBag();
		JsonObject jsonObject2 = jsonObject["formationFlag"]?.AsObject() ?? new JsonObject();
		if (string.IsNullOrWhiteSpace(text) || !(jsonObject2[text] is JsonObject jsonObject3))
		{
			return Error(404, "Formation flag was not found in the bag");
		}
		int num = Math.Max(1, ReadInt(payload, "formationId", ReadInt(payload, "fid", ReadInt(payload, "id", 1))));
		string propertyName = ReadString(jsonObject3, "part", ReadString(payload, "pos", "101"));
		JsonObject jsonObject4 = info["formation"]?.AsObject() ?? new JsonObject();
		info["formation"] = jsonObject4;
		JsonObject jsonObject5 = jsonObject4[num.ToString(CultureInfo.InvariantCulture)]?.AsObject() ?? new JsonObject();
		jsonObject4[num.ToString(CultureInfo.InvariantCulture)] = jsonObject5;
		JsonNode jsonNode = jsonObject5[propertyName]?.DeepClone();
		jsonObject5[propertyName] = jsonObject3.DeepClone();
		jsonObject2.Remove(text);
		if (jsonNode is JsonObject item)
		{
			AddItemObjectToBag(jsonObject, item);
		}
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["formation"] = jsonObject4.DeepClone(),
			["formationFlag"] = jsonObject3.DeepClone(),
			["oldFormationFlag"] = jsonNode,
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

	private JsonObject UnequipFormation(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject source = info["formation"]?.AsObject() ?? new JsonObject();
		JsonObject jsonObject = null;
		int formationId = Math.Max(1, ReadInt(payload, "formationId", ReadInt(payload, "fid", 1)));
		string text2 = ReadString(payload, "pos", string.Empty);
		foreach (KeyValuePair<string, JsonNode> item in source.Where((KeyValuePair<string, JsonNode> pair) => pair.Key == formationId.ToString(CultureInfo.InvariantCulture)))
		{
			if (!(item.Value is JsonObject jsonObject2))
			{
				continue;
			}
			KeyValuePair<string, JsonNode>[] array = jsonObject2.ToArray();
			for (int num = 0; num < array.Length; num++)
			{
				KeyValuePair<string, JsonNode> keyValuePair = array[num];
				if (keyValuePair.Value is JsonObject jsonObject3 && (string.IsNullOrWhiteSpace(text2) || keyValuePair.Key == text2) && (string.IsNullOrWhiteSpace(text) || ReadString(jsonObject3, "entityId", string.Empty) == text))
				{
					jsonObject = jsonObject3;
					jsonObject2.Remove(keyValuePair.Key);
					break;
				}
			}
			if (jsonObject != null)
			{
				break;
			}
		}
		if (jsonObject == null)
		{
			return Error(404, "Equipped formation flag was not found");
		}
		AddItemObjectToBag(info["bag"].AsObject(), jsonObject);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["formationFlag"] = jsonObject.DeepClone(),
			["give"] = new JsonArray { jsonObject.DeepClone() },
			["consume"] = new JsonArray()
		};
	}

	private JsonObject DiscardFormation(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing formation flag entityId");
		}
		JsonObject jsonObject = info["bag"]?["formationFlag"]?.AsObject();
		if (jsonObject == null || jsonObject[text] == null)
		{
			return Error(404, "Formation flag was not found in the bag");
		}
		jsonObject.Remove(text);
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
	}

	private JsonObject DiscardFormationBatch(JsonObject payload)
	{
		if (payload["ids"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				string text = ReadNodeString(item, string.Empty);
				if (!string.IsNullOrWhiteSpace(text))
				{
					info["bag"]?["formationFlag"]?.AsObject().Remove(text);
				}
			}
		}
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["ids"] = payload["ids"]?.DeepClone() ?? new JsonArray(),
			["give"] = new JsonArray(),
			["consume"] = new JsonArray()
		};
	}

    private JsonObject WashDay()
    {
        var daily = info["everyDaySetting"] as JsonObject;
        if (daily == null) info["everyDaySetting"] = daily = new JsonObject();
        string day = DateTime.Now.ToString("yyyyMMdd");
        if (info["__formationWashDay"]?.ToString() != day)
        {
            daily["formationResetNum"] = 0;
            daily["formation2ResetNum"] = 0;
            daily["runeResetNum"] = 0;
            info["__formationWashDay"] = day;
        }
        return daily;
    }

    private JsonObject RestFormation(JsonObject payload, bool confirm)
    {
        string entity = payload["entityId"]?.ToString();
        if (string.IsNullOrEmpty(entity) || info["formation"] is not JsonObject flags)
            return Error(400,"请选择已装备的精魄或阵眼");
        JsonObject current = null;
        foreach (var pair in flags)
            if (pair.Value is JsonObject item && item["entityId"]?.ToString() == entity)
                current = item;
        if (current == null) return Error(400,"装备已变动，请重新选择");
        var cfg = FeatureRow("FormationFlag",ReadInt(current,"id",0));
        if (cfg == null || ReadInt(cfg,"isWash",0) == 0) return Error(400,"当前品质不可洗练");
        string[] attrs = cfg["attributes"].ToString().Split(';');
        const string pending = "__formationWash";
        if (confirm)
        {
            if (info[pending] is not JsonObject preview || preview["entityId"]?.ToString()!=entity ||
                preview["id"]?.ToString()!=current["id"]?.ToString() ||
                payload["replace"] is not JsonValue choice || !choice.TryGetValue<bool>(out bool replace))
                return Error(400,"洗练结果已失效");
            if (replace)
                foreach (var attr in attrs) current[attr] = preview[attr].DeepClone();
            info.Remove(pending);
            var result = GiftHandlerContract.Power(this);
            result["formationFlag"] = current.DeepClone();
            Save();
            return result;
        }

        int mode = ReadInt(payload,"index",-1);
        if (mode < 0 || mode > 2 || payload["lock"] is not JsonArray locks || locks.Count >= attrs.Length)
            return Error(400,"请至少保留一条可洗练属性");
        var locked = new System.Collections.Generic.HashSet<string>();
        foreach (var node in locks)
        {
            string key = node?.ToString();
            if (Array.IndexOf(attrs,key)<0 || !locked.Add(key) || ReadInt(current,key,0)<=0)
                return Error(400,"锁定词条无效");
        }
        var next = current.DeepClone().AsObject();
        foreach (string key in attrs)
        {
            if (locked.Contains(key)) continue;
            var range = cfg[mode==1 ? key+"_VIP" : key]?.ToString().Split(';');
            if (range?.Length!=2 || !int.TryParse(range[0],out int low) ||
                !int.TryParse(range[1],out int high) || low<0 || high<low)
                return Error(400,"洗练范围配置异常");
            next[key] = Random.Shared.Next(low,high+1);
        }

        var daily = WashDay();
        var consume = new JsonArray();
        if (mode==2)
        {
            string counter = ReadInt(cfg,"isWash",0)==2 ? "formation2ResetNum" : "formationResetNum";
            int level = (info["vip"] as JsonObject) is JsonObject vip ? ReadInt(vip,"level",0) : 0;
            int used = ReadInt(daily,counter,0);
            var limits = FeatureRow("VIP",level);
            if (limits==null || used>=ReadInt(limits,counter,0)) return Error(400,"今天免费洗练次数已用完");
            daily[counter] = used+1;
        }
        else
        {
            int id = ReadInt(cfg,"washItemId",0);
            int cost = ReadInt(cfg,"washNum",0)*(1+locks.Count);
            if (mode==1)
            {
                var item = cfg["itemWash"].ToString().Split(',');
                var costs = cfg["itemWashNumLock"]?.ToString().Split(';');
                id = int.Parse(item[1]);
                cost = costs==null ? int.Parse(item[2])*(1+locks.Count) : int.Parse(costs[locks.Count]);
            }
            if (cost<=0 || GetBagItemCount(id)<cost) return Error(400,"洗练材料不足");
            ConsumeBagItem(id,cost);
            consume.Add(new JsonObject{["type"]="item",["subType"]=id,["count"]=cost});
        }
        info[pending] = next;
        Save();
        return new JsonObject{["code"]=200,["formationFlag"]=next.DeepClone(),["consume"]=consume,
            ["everyDaySetting"]=daily.DeepClone()};
    }
}
