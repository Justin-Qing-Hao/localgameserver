#nullable enable annotations
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;
using static GameState;

internal sealed partial class EquipmentModule
{
	private JsonObject PutOnEquip(JsonObject payload)
	{
		string entityId = ReadString(payload, "entityId", string.Empty);
		JsonObject? item = game.FindItemByEntityId(entityId);
		if (item != null && ReadString(item, "type", string.Empty) == "fashion")
		{
			item["baoZhuLv"] = ReadInt(game.info["p1"]?["baoZhu"] as JsonObject, "lv", 0);
		}
		JsonObject result = EquipmentContract.Put(game, payload);
		game.RefreshEquippedFashionBaoZhu();
		RefreshSpiritPower(result, ReadString(result["equip"] as JsonObject, "part", ""), ReadInt(result, "index", 0));
		game.Save();
		return result;
	}

	private JsonObject TakeOffEquip(JsonObject payload)
	{
		JsonObject result = EquipmentContract.Take(game, payload);
		game.RefreshEquippedFashionBaoZhu();
		RefreshSpiritPower(result, ReadString(payload, "part", ""), ReadInt(result, "index", 0));
		game.Save();
		return result;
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
			if (game.info["bag"] is JsonObject jsonObject)
			{
				JsonObject jsonObject2 = FindBagItem(jsonObject, text, "equipment", out string bagKey);
				if (jsonObject2 != null)
				{
					if (!string.Equals(ReadString(jsonObject2, "type", "equipment"), "equipment", StringComparison.OrdinalIgnoreCase) || !game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject2, "id", 0), out JsonObject _))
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
								game.Rewards.Grant(jsonObject4);
								jsonArray.Add(jsonObject4);
							}
						}
					}
					int val = ParsePositiveInt(game.equipmentForgeCatalog.GetCommon("equLevelSell", "100"));
					int num2 = Math.Max(1, ReadInt(jsonObject2, "level", 0)) * Math.Max(1, val) * num;
					game.Wallet.Set("spirit", game.Wallet.Get("spirit") + num2);
					jsonArray.Add(new JsonObject
					{
						["type"] = "coin",
						["subType"] = "spirit",
						["count"] = num2
					});
					jsonObject[bagKey].AsObject().Remove(text);
					game.Save();
					return new JsonObject
					{
						["code"] = 200,
						["entityId"] = text,
						["consume"] = value2,
						["give"] = jsonArray,
						["totalSpirit"] = game.Wallet.Get("spirit"),
						["spirit"] = game.Wallet.Get("spirit"),
						["ticket"] = game.Wallet.Get("ticket"),
						["pointTicket"] = game.Wallet.Get("ticket"),
						["yuanbao"] = game.Wallet.Get("yuanbao"),
						["haloMoney"] = game.Wallet.Get("haloMoney")
					};
				}
			}
			return Error(404, "Equipment was not found in the bag");
		}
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
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
		{
			return Error(404, "Equipment configuration was not found");
		}
		if (EquipmentContract.IsSpiritSlot(ReadString(value, "part", "")))
			return Error(400, "请在玄铸台强化灵装部位");
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		int num = Math.Max(0, ReadInt(jsonObject, "level", 0));
		int num2 = Math.Max(0, ReadInt(value, "refineMax", 0));
		if (num2 <= 0 || num >= num2)
		{
			return Error(500, "Equipment refinement has reached its configured limit");
		}
		int num3 = ReadInt(value, "series", 0);
		if (!game.equipmentForgeCatalog.TryGetRefine(num3, num + 1, out JsonObject value2))
		{
			return Error(500, $"Refinement configuration is missing for series {num3}, level {num + 1}");
		}
		int num4 = ReadInt(payload, "stoneId", ReadInt(payload, "itemId", 0));
		int num5 = ReadInt(payload, "luckyId", 0);
		JsonArray jsonArray;
		if (legacyProtocol && num4 > 0)
		{
			int num6 = ConfiguredCoinCost(value2, "spirit", ';');
			if (game.Wallet.Get("spirit") < num6)
			{
				return Error(500, "Not enough spirit");
			}
			if (game.Inventory.Count(num4) < 1)
			{
				return Error(500, $"Refinement stone {num4} is not in the bag");
			}
			if (num5 > 0 && game.Inventory.Count(num5) < 1)
			{
				return Error(500, $"Lucky stone {num5} is not in the bag");
			}
			if (num5 > 0 && num5 == num4 && game.Inventory.Count(num4) < 2)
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
				game.Wallet.Set("spirit", game.Wallet.Get("spirit") - num6);
				jsonArray.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = "spirit",
					["count"] = num6
				});
			}
			game.Inventory.Consume(num4, 1);
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = num4,
				["count"] = 1
			});
			if (num5 > 0)
			{
				game.Inventory.Consume(num5, 1);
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
		game.SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject2 = EquipmentMutationResponse(jsonObject, jsonArray, Math.Max(1, ReadInt(jsonObject, "level", 0) - num7));
		jsonObject2["isSuccess"] = 1;
		jsonObject2["intensifyExp"] = ReadInt(jsonObject, "intensifyExp", 0);
		jsonObject2["legacy"] = legacyProtocol;
		jsonObject2["part"] = ReadString(payload, "part", ReadString(jsonObject, "part", "equipment"));
		jsonObject2["pNum"] = ReadInt(payload, "pNum", ReadInt(game.info["p1"]?.AsObject(), "pNum", 1));
		return jsonObject2;
	}

	internal static int ConfiguredCoinCost(JsonObject config, string subtype, char separator)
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

	internal bool CanConsumeRefine(JsonObject refine, out string error)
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
				if (game.Wallet.Get(text2) < num)
				{
					error = "Not enough " + text2;
					return false;
				}
			}
			else if (!(text != "item") && ((IEnumerable<int>)ParseIdList(text2, '+')).Sum((Func<int, int>)game.Inventory.Count) < num)
			{
				error = "Not enough refinement material (" + text2 + ")";
				return false;
			}
		}
		return true;
	}

	internal JsonArray ConsumeRefine(JsonObject refine)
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
				game.Wallet.Set(text2, game.Wallet.Get(text2) - num);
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
					int num4 = Math.Min(num2, game.Inventory.Count(num3));
					if (num4 > 0)
					{
						game.Inventory.Consume(num3, num4);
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
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		int id = ReadInt(jsonObject, "id", 0);
		if (!game.equipmentForgeCatalog.TryGetEquipment(id, out JsonObject value) || !game.equipmentForgeCatalog.TryGetAdvance(id, out JsonObject value2))
		{
			return Error(500, "This equipment has no configured advancement");
		}
		int num = ReadInt(value2, "targetId", 0);
		if (num <= 0 || !game.equipmentForgeCatalog.TryGetEquipment(num, out JsonObject value3))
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
			if (game.Wallet.Get("ticket") < num2)
			{
				return Error(500, "Not enough ticket");
			}
			game.Wallet.Set("ticket", game.Wallet.Get("ticket") - num2);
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
				int bonus = game.Power.SoulBonus(soul,text2);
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
				num4 = Random.Shared.Next(min2, max2 + 1)+game.Power.SoulBonus(soul,text2);
			}
			jsonObject[text2] = num4;
		}
		jsonObject["id"] = num;
		jsonObject["name"] = ReadString(value3, "name", ReadString(jsonObject, "name", string.Empty));
		jsonObject["type"] = "equipment";
		jsonObject["part"] = ReadString(value3, "part", ReadString(jsonObject, "part", "equipment"));
		jsonObject["quality"] = ReadInt(value3, "quality", ReadInt(jsonObject, "quality", 1));
		jsonObject["forgeSchemaVersion"] = 2;
		game.SaveEquipmentMutation(jsonObject);
		JsonObject jsonObject2 = EquipmentMutationResponse(jsonObject, jsonArray);
		jsonObject2["buffs"] = game.info["buffs"]?.DeepClone() ?? new JsonArray();
		return jsonObject2;
	}

	private bool CanConsumeAdvance(JsonObject advance, out string error)
	{
		return game.CanConsumeConfigured(advance, DetectConsumeSeparator(advance), out error);
	}

	private JsonArray ConsumeAdvance(JsonObject advance)
	{
		return game.ConsumeConfigured(advance, DetectConsumeSeparator(advance));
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
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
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
		if (!game.equipmentForgeCatalog.TryGetProp(num3, out JsonObject value2) || !IsGem(value2))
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
			if (inlaidItemId > 0 && game.equipmentForgeCatalog.TryGetProp(inlaidItemId, out JsonObject value3) && ReadInt(value3, "propType", -1) == num4)
			{
				return Error(500, "An equipment cannot contain two gems of the same type");
			}
		}
		if (game.Inventory.Count(num3) < 1)
		{
			return Error(500, $"Gem {num3} is not in the bag");
		}
		game.Inventory.Consume(num3, 1);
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
		game.SaveEquipmentMutation(jsonObject);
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
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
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
				game.Rewards.Grant(jsonObject3);
				jsonArray.Add(jsonObject3);
			}
		}
		jsonObject["inlay"] = jsonObject2;
		game.SaveEquipmentMutation(jsonObject);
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
		game.NormalizeForgeItem(jsonObject, initializeBaseAttributes: false);
		if (!game.equipmentForgeCatalog.TryGetEquipment(ReadInt(jsonObject, "id", 0), out JsonObject value))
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
		if (!game.equipmentForgeCatalog.TryGetGemPunch(holeQuality, out JsonObject value2))
		{
			return Error(500, $"No hole upgrade is configured for quality {holeQuality}");
		}
		char separator = DetectConsumeSeparator(value2);
		if (!game.CanConsumeConfigured(value2, separator, out string error))
		{
			return Error(500, error);
		}
		JsonArray consume = game.ConsumeConfigured(value2, separator);
		JsonObject jsonObject2 = (JsonObject)(jsonObject["gemHole"] = jsonObject["gemHole"]?.AsObject() ?? new JsonObject());
		jsonObject2[num.ToString()] = holeQuality + 1;
		game.SaveEquipmentMutation(jsonObject);
		return EquipmentMutationResponse(jsonObject, consume);
	}

	private JsonObject EquipFormation(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		JsonObject jsonObject = game.info["bag"]?.AsObject() ?? CreateBag();
		JsonObject jsonObject2 = jsonObject["formationFlag"]?.AsObject() ?? new JsonObject();
		if (string.IsNullOrWhiteSpace(text) || !(jsonObject2[text] is JsonObject jsonObject3))
		{
			return Error(404, "Formation flag was not found in the bag");
		}
		int num = Math.Max(1, ReadInt(payload, "formationId", ReadInt(payload, "fid", ReadInt(payload, "id", 1))));
		string propertyName = ReadString(jsonObject3, "part", ReadString(payload, "pos", "101"));
		JsonObject jsonObject4 = game.info["formation"]?.AsObject() ?? new JsonObject();
		game.info["formation"] = jsonObject4;
		JsonObject jsonObject5 = jsonObject4[num.ToString(CultureInfo.InvariantCulture)]?.AsObject() ?? new JsonObject();
		jsonObject4[num.ToString(CultureInfo.InvariantCulture)] = jsonObject5;
		JsonNode jsonNode = jsonObject5[propertyName]?.DeepClone();
		jsonObject5[propertyName] = jsonObject3.DeepClone();
		jsonObject2.Remove(text);
		if (jsonNode is JsonObject item)
		{
			AddItemObjectToBag(jsonObject, item);
		}
		game.Save();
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
		JsonObject source = game.info["formation"]?.AsObject() ?? new JsonObject();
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
		AddItemObjectToBag(game.info["bag"].AsObject(), jsonObject);
		game.Save();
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
		JsonObject jsonObject = game.info["bag"]?["formationFlag"]?.AsObject();
		if (jsonObject == null || jsonObject[text] == null)
		{
			return Error(404, "Formation flag was not found in the bag");
		}
		jsonObject.Remove(text);
		game.Save();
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
					game.info["bag"]?["formationFlag"]?.AsObject().Remove(text);
				}
			}
		}
		game.Save();
		return new JsonObject
		{
			["code"] = 200,
			["ids"] = payload["ids"]?.DeepClone() ?? new JsonArray(),
			["give"] = new JsonArray(),
			["consume"] = new JsonArray()
		};
	}

    internal JsonObject WashDay()
    {
        var daily = game.info["everyDaySetting"] as JsonObject;
        if (daily == null) game.info["everyDaySetting"] = daily = new JsonObject();
        string day = DateTime.Now.ToString("yyyyMMdd");
        if (game.info["__formationWashDay"]?.ToString() != day)
        {
            daily["formationResetNum"] = 0;
            daily["formation2ResetNum"] = 0;
            daily["runeResetNum"] = 0;
            daily["amuletResetCnt"] = 0;
            game.info["__formationWashDay"] = day;
        }
        daily["amuletResetCnt"] ??= 0;
        return daily;
    }

    private JsonObject RestFormation(JsonObject payload, bool confirm)
    {
        string entity = payload["entityId"]?.ToString();
        if (string.IsNullOrEmpty(entity) || game.info["formation"] is not JsonObject flags)
            return Error(400,"请选择已装备的精魄或阵眼");
        JsonObject current = null;
        foreach (var pair in flags)
            if (pair.Value is JsonObject item && item["entityId"]?.ToString() == entity)
                current = item;
        if (current == null) return Error(400,"装备已变动，请重新选择");
        var cfg = game.FeatureRow("FormationFlag",ReadInt(current,"id",0));
        if (cfg == null || ReadInt(cfg,"isWash",0) == 0) return Error(400,"当前品质不可洗练");
        string[] attrs = cfg["attributes"].ToString().Split(';');
        const string pending = "__formationWash";
        if (confirm)
        {
            if (game.info[pending] is not JsonObject preview || preview["entityId"]?.ToString()!=entity ||
                preview["id"]?.ToString()!=current["id"]?.ToString() ||
                payload["replace"] is not JsonValue choice || !choice.TryGetValue<bool>(out bool replace))
                return Error(400,"洗练结果已失效");
            if (replace)
                foreach (var attr in attrs) current[attr] = preview[attr].DeepClone();
            game.info.Remove(pending);
            var result = game.Power.Response();
            result["formationFlag"] = current.DeepClone();
            game.Save();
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
            next[key] = WashLimits.Roll(current, key, low, high);
        }

        var daily = WashDay();
        var consume = new JsonArray();
        if (mode==2)
        {
            string counter = ReadInt(cfg,"isWash",0)==2 ? "formation2ResetNum" : "formationResetNum";
            int level = (game.info["vip"] as JsonObject) is JsonObject vip ? ReadInt(vip,"level",0) : 0;
            int used = ReadInt(daily,counter,0);
            var limits = game.FeatureRow("VIP",level);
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
            if (cost<=0 || game.Inventory.Count(id)<cost) return Error(400,"洗练材料不足");
            game.Inventory.Consume(id,cost);
            consume.Add(new JsonObject{["type"]="item",["subType"]=id,["count"]=cost});
        }
        game.info[pending] = next;
        game.Save();
        return new JsonObject{["code"]=200,["formationFlag"]=next.DeepClone(),["consume"]=consume,
            ["everyDaySetting"]=daily.DeepClone()};
    }
}
