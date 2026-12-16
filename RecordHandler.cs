using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json.Nodes;

internal static class RecordHandlerContract
{

	private const string Key = "__localBagCapacityV1";

	private static readonly string[] Fields = new string[14]
	{
		"equipBagMax", "fashionBagMax", "itemBagMax", "consumablesBagMax", "featherBagMax", "itemWarehouseMax", "consumablesWarehouseMax", "superWareHouseItemBagMax", "superWareHouseConsumablesBagMax", "runeBagMax",
		"formationFlagBagMax", "petElfBagMax", "petBagMax", "magicWeaponBagMax"
	};

	private static readonly Dictionary<string, JsonObject> Tables = new Dictionary<string, JsonObject>(StringComparer.Ordinal);

	private static int Limit(int i)
	{
		if (i < 4)
		{
			return 500;
		}
		if (i == 4)
		{
			return 24;
		}
		if (i < 7)
		{
			return 250;
		}
		if (i < 9)
		{
			return 25;
		}
		return i switch
		{
			9 => 96, 
			10 => 120, 
			11 => 40, 
			12 => 43, 
			_ => 999, 
		};
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result == decimal.Truncate(result) && result >= -2147483648m && result <= 2147483647m) ? ((int)result) : fallback;
	}

	private static double D(JsonNode n, double fallback = 0.0)
	{
		double result;
		return (double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && double.IsFinite(result)) ? result : fallback;
	}

	private static JsonObject Obj(JsonObject p, string k)
	{
		return p?[k] as JsonObject;
	}

	private static JsonObject Ensure(JsonObject p, string k)
	{
		JsonObject jsonObject = Obj(p, k);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(p[k] = new JsonObject());
		}
		return jsonObject;
	}

	private static JsonObject Copy(JsonObject p)
	{
		return (JsonObject)p.DeepClone();
	}

	private static JsonObject Error(string m)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = m,
			["msg"] = m
		};
	}

	private static JsonObject Table(GameState s, string name)
	{
		string key = (s.featureConfigRoot as string) + "|" + name;
		lock (Tables)
		{
			if (!Tables.TryGetValue(key, out var value))
			{
				value = (JsonObject)MarketplaceSpecialGrant.Table(s, name);
				Tables.Add(key, value);
			}
			return value;
		}
	}

	private static JsonObject Record(GameState s)
	{
		return StoryPrototype.ActiveRecord(s) as JsonObject;
	}

	private static string Owner(GameState s)
	{
		JsonObject jsonObject = Record(s);
		return (jsonObject != null && N(jsonObject["status"]) != 0 && S(jsonObject["_id"]) != "" && S(jsonObject["__dataId"]) != "" && s.info["p1"] is JsonObject) ? (S(jsonObject["_id"]) + "|" + S(jsonObject["__dataId"])) : "";
	}

	private static JsonObject State(GameState s)
	{
		JsonObject jsonObject = Obj(s.info, "__localBagCapacityV1");
		string text = Owner(s);
		if (text == "")
		{
			return null;
		}
		if (jsonObject == null)
		{
			jsonObject = new JsonObject
			{
				["version"] = 1,
				["owner"] = text,
				["sequence"] = 0,
				["receipts"] = new JsonObject(),
				["order"] = new JsonArray(),
				["week"] = Week(),
				["spacePoint"] = Math.Max(0, N(s.info["everyWeekSetting"]?["spacePoint"]))
			};
			s.info["__localBagCapacityV1"] = jsonObject;
		}
		if (N(jsonObject["version"]) != 1 || S(jsonObject["owner"]) != text || !(jsonObject["receipts"] is JsonObject) || !(jsonObject["order"] is JsonArray) || N(jsonObject["sequence"], -1) < 0)
		{
			throw new InvalidOperationException("Bag ownership/state mismatch");
		}
		return jsonObject;
	}

	private static string Week()
	{
		DateTime date = DateTime.UtcNow.AddHours(8.0).Date;
		return date.AddDays(-((int)(date.DayOfWeek + 6) % 7)).ToString("yyyyMMdd", CultureInfo.InvariantCulture);
	}

	private static int Spent(JsonObject st)
	{
		return (st != null && S(st["week"]) == Week()) ? Math.Max(0, N(st["spacePoint"])) : 0;
	}

	private static int Rows(JsonObject map)
	{
		return map?.Count ?? 0;
	}

	private static int Page(int count, int minimum, int unit)
	{
		if (count <= minimum)
		{
			return minimum;
		}
		checked
		{
			return unchecked(checked(count + unit - 1) / unit) * unit;
		}
	}

	private static int Consume(JsonObject props, int id, JsonObject item)
	{
		return (props?[id.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) ? N(jsonObject["isConsume"]) : N(item?["isConsume"]);
	}

	private static int ItemId(JsonObject item)
	{
		return N(item?["id"], N(item?["subType"]));
	}

	private static int Slots(JsonObject map, JsonObject props, int category)
	{
		int num = 0;
		if (map != null)
		{
			foreach (KeyValuePair<string, JsonNode> item2 in map)
			{
				JsonObject item = item2.Value as JsonObject;
				if (((Consume(props, ItemId(item), item) == 1) ? 1 : 0) == category)
				{
					num++;
				}
			}
		}
		return num;
	}

	internal static JsonObject NewBag(JsonObject bag)
	{
		for (int i = 0; i < Fields.Length; i++)
		{
			bag[Fields[i]] = Limit(i);
		}
		return bag;
	}

	private static void Normalize(GameState s, JsonObject info)
	{
		CollectionBonus.NormalizeBag(s, info);
	}

	internal static void NormalizeInfo(GameState s, JsonObject input)
	{
		s.NormalizeInfoBeforeLocalBagCapacity(input);
		Normalize(s, s.info);
	}

	internal static void Save(GameState s)
	{
		Normalize(s, s.info);
		s.SaveBeforeLocalBagCapacity();
	}

	private static JsonObject Meta(GameState s)
	{
		JsonObject jsonObject = State(s);
		if (jsonObject == null)
		{
			return new JsonObject();
		}
		return new JsonObject
		{
			["version"] = 1,
			["owner"] = Owner(s),
			["record"] = S(Record(s)["_id"]),
			["sequence"] = N(jsonObject["sequence"])
		};
	}

	internal static JsonObject Entry(GameState s)
	{
		Normalize(s, s.info);
		JsonObject jsonObject = (JsonObject)s.BuildClientEntryInfoBeforeLocalBagCapacity();
		JsonObject jsonObject2 = Obj(jsonObject, "bag");
		if (jsonObject2 != null)
		{
			Normalize(s, jsonObject);
			jsonObject2["_localCapacity"] = Meta(s);
		}
		JsonObject jsonObject3 = State(s);
		if (jsonObject3 != null)
		{
			Ensure(jsonObject, "everyWeekSetting")["spacePoint"] = Spent(jsonObject3);
		}
		return jsonObject;
	}

	internal static bool VisibleEquipment(string kind, JsonObject item, string entity, int role)
	{
		if (kind == "equip")
		{
			return item != null;
		}
		return kind == "magicWeapon";
	}

	internal static int Capacity(GameState s, string type)
	{
		Normalize(s, s.info);
		JsonObject jsonObject = Obj(s.info, "bag");
		if (type == "pet")
		{
			return N(jsonObject["petBagMax"], 43);
		}
		if (type == "petElf")
		{
			return N(jsonObject["petElfBagMax"], 40);
		}
		return (int)MarketplaceSpecialGrant.CapacityBeforeLocalBagCapacity(s, type);
	}

	internal static JsonObject Snapshot(GameState s)
	{
		JsonObject jsonObject = Entry(s);
		return new JsonObject
		{
			["code"] = 200,
			["bag"] = jsonObject["bag"].DeepClone(),
			["localBagCapacity"] = Meta(s),
			["everyWeekSetting"] = new JsonObject { ["spacePoint"] = Spent(State(s)) }
		};
	}

	private static JsonObject Find(JsonObject map, int id, out string key)
	{
		key = null;
		JsonObject jsonObject = null;
		if (map == null)
		{
			return null;
		}
		foreach (KeyValuePair<string, JsonNode> item in map)
		{
			JsonObject jsonObject2 = item.Value as JsonObject;
			if (ItemId(jsonObject2) == id)
			{
				if (jsonObject != null)
				{
					throw new InvalidOperationException("Duplicate item stacks in warehouse transfer");
				}
				jsonObject = jsonObject2;
				key = item.Key;
			}
		}
		return jsonObject;
	}

	private static int Total(JsonObject map, int id)
	{
		int num = 0;
		if (map != null)
		{
			foreach (KeyValuePair<string, JsonNode> item in map)
			{
				if (item.Value is JsonObject jsonObject && ItemId(jsonObject) == id)
				{
					num = checked(num + N(jsonObject["count"]));
				}
			}
		}
		return num;
	}

	private static int Budget(GameState s, int index)
	{
		JsonObject jsonObject = Obj(s.info, (index == 1) ? "p2" : "p1");
		if (jsonObject == null)
		{
			return 0;
		}
		JsonObject jsonObject2 = Table(s, "EXP")[N(jsonObject["level"], 1).ToString(CultureInfo.InvariantCulture)] as JsonObject;
		JsonObject jsonObject3 = Table(s, "VIP")[N(s.info["vip"]?["level"]).ToString(CultureInfo.InvariantCulture)] as JsonObject;
		double num = D(jsonObject2?["spacePoint"]) * D(jsonObject3?["superWarehouseBate"], 1.0);
		return (num >= 0.0 && num <= 2147483647.0) ? ((int)num) : 0;
	}

	private static void Receipt(GameState s, JsonObject st, string nonce, string signature, int seq)
	{
		JsonObject jsonObject = (JsonObject)st["receipts"];
		JsonArray jsonArray = (JsonArray)st["order"];
		jsonObject[nonce] = signature;
		jsonArray.Add(nonce);
		while (jsonArray.Count > 64)
		{
			string propertyName = S(jsonArray[0]);
			jsonArray.RemoveAt(0);
			jsonObject.Remove(propertyName);
		}
		st["sequence"] = seq;
		s.Save();
	}

	private static JsonObject Transfer(GameState s, string route, JsonObject q)
	{
		string text = Owner(s);
		if (text == "" || q == null || S(q["localRecord"]) != S(Record(s)["_id"]) || S(q["localOwner"]) != text)
		{
			return Error("当前存档已变化，请重新打开背包");
		}
		JsonObject jsonObject = State(s);
		string text2 = S(q["localRequest"]);
		int num = N(q["localSequence"]);
		int num2 = N(q["itemId"]);
		int num3 = N(q["count"]);
		int num4 = N(q["index"], -1);
		if (!Guid.TryParseExact(text2, "N", out var _) || num <= 0 || num2 <= 0 || num3 <= 0 || (num4 != 0 && num4 != 1) || !(s.info[(num4 == 1) ? "p2" : "p1"] is JsonObject))
		{
			return Error("仓库存取参数无效");
		}
		string text3 = route + "|" + num2 + "|" + num3 + "|" + num4 + "|" + num;
		JsonObject jsonObject2 = (JsonObject)jsonObject["receipts"];
		if (jsonObject2[text2] != null)
		{
			return (S(jsonObject2[text2]) == text3) ? Snapshot(s) : Error("仓库存取凭据重复且内容不一致");
		}
		if (N(jsonObject["sequence"]) == int.MaxValue || num != N(jsonObject["sequence"]) + 1)
		{
			return Error("背包记录已更新，请重新打开仓库");
		}
		bool flag = route == "bagToSuperWarehouse" || route == "superWarehouseToBag";
		bool flag2 = route == "warehouseToBag" || route == "superWarehouseToBag";
		if (!(Table(s, "Prop")[num2.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject3))
		{
			return Error("此物品不支持仓库存取");
		}
		int num5 = 0;
		int num6 = Spent(jsonObject);
		if (flag)
		{
			if (string.CompareOrdinal(Week(), S(jsonObject["week"])) < 0)
			{
				return Error("系统日期早于本档仓库记录，请校准日期");
			}
			JsonObject jsonObject4 = Table(s, "SuperWarehouse")[num2.ToString(CultureInfo.InvariantCulture)] as JsonObject;
			string text4 = (flag2 ? "out" : "in");
			if (jsonObject4 == null || S(jsonObject4[text4 + "_type"]) != "coin" || S(jsonObject4[text4 + "_subType"]) != "spacePoint")
			{
				return Error("此物品不支持至尊仓库存取");
			}
			int num7 = N(jsonObject4["dungeonId_" + text4]);
			if (num7 > 0 && !(bool)FullMallContract.Passed(s, num7))
			{
				return Error("请先通关至尊仓库要求的关卡");
			}
			long num8 = (long)N(jsonObject4[text4 + "_count"], -1) * (long)num3;
			if (num8 < 0 || num8 > int.MaxValue || num8 > (long)Budget(s, num4) - (long)num6)
			{
				return Error("本周至尊仓库空间点不足");
			}
			num5 = (int)num8;
		}
		JsonObject jsonObject5 = Obj(s.info, "bag");
		string text5 = (flag ? "superWareHouseItem" : "warehouseItem");
		string k = (flag2 ? text5 : "item");
		string k2 = (flag2 ? "item" : text5);
		JsonObject jsonObject6 = Obj(jsonObject5, k);
		JsonObject jsonObject7 = Obj(jsonObject5, k2);
		if (jsonObject6 == null || jsonObject7 == null)
		{
			return Error("仓库物品列表无效，请重新进入存档");
		}
		JsonObject jsonObject8 = Find(jsonObject6, num2, out var key);
		JsonObject jsonObject9 = Find(jsonObject7, num2, out var key2);
		int num9 = N(jsonObject8?["count"]);
		int num10 = N(jsonObject9?["count"]);
		if (jsonObject8 == null || num9 < num3 || num10 < 0 || (long)num10 + (long)num3 > int.MaxValue)
		{
			return Error("物品数量不足或数量超出上限");
		}
		int num11 = ((N(jsonObject3["isConsume"]) == 1) ? 1 : 0);
		string propertyName;
		if (flag2)
		{
			propertyName = ((num11 == 1) ? "consumablesBagMax" : "itemBagMax");
		}
		else if (flag)
		{
			propertyName = ((num11 == 1) ? "superWareHouseConsumablesBagMax" : "superWareHouseItemBagMax");
		}
		else
		{
			propertyName = ((num11 == 1) ? "consumablesWarehouseMax" : "itemWarehouseMax");
		}
		if (jsonObject9 == null && Slots(jsonObject7, Table(s, "Prop"), num11) >= N(jsonObject5[propertyName]))
		{
			return Error("目标背包或仓库已满，请先整理物品");
		}
		long num12 = (long)Total(jsonObject6, num2) + (long)Total(jsonObject7, num2);
		JsonObject jsonObject10 = ((jsonObject9 == null) ? Copy(jsonObject8) : Copy(jsonObject9));
		jsonObject10["count"] = num10 + num3;
		if (num9 == num3)
		{
			jsonObject6.Remove(key);
		}
		else
		{
			jsonObject8["count"] = num9 - num3;
		}
		jsonObject7[key2 ?? num2.ToString(CultureInfo.InvariantCulture)] = jsonObject10;
		if ((long)Total(jsonObject6, num2) + (long)Total(jsonObject7, num2) != num12 || Total(jsonObject6, num2) != num9 - num3 || Total(jsonObject7, num2) != num10 + num3)
		{
			throw new InvalidOperationException("Warehouse item conservation failed");
		}
		if (flag)
		{
			jsonObject["week"] = Week();
			jsonObject["spacePoint"] = checked(num6 + num5);
			Ensure(s.info, "everyWeekSetting")["spacePoint"] = num6 + num5;
		}
		Receipt(s, jsonObject, text2, text3, num);
		return Snapshot(s);
	}

	private static JsonObject Expand(GameState s, JsonObject q)
	{
		int num = N(q?["id"]);
		int num2 = N((Table(s, "OpenPack")[num.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject) ? jsonObject["packType"] : null);
		string[] array = new string[11]
		{
			"", "equipBagMax", "itemBagMax", "consumablesBagMax", "fashionBagMax", "itemWarehouseMax", "consumablesWarehouseMax", "featherBagMax", "runeBagMax", "formationFlagBagMax",
			"petElfBagMax"
		};
		if (num2 < 1 || num2 >= array.Length)
		{
			return Error("背包扩展编号无效");
		}
		s.Save();
		return new JsonObject
		{
			["code"] = 200,
			["id"] = num,
			["type"] = num2,
			["newMax"] = N(s.info["bag"]?[array[num2]]),
			["consume"] = new JsonArray()
		};
	}

	internal static JsonObject Handle(GameState s, string route, JsonObject q)
	{
		Normalize(s, s.info);
		switch (route)
		{
		case "scene.recordHandler.getLocalBag":
			if (Owner(s) == "" || q == null || S(q["localRecord"]) != S(Record(s)["_id"]))
			{
				return Error("请先进入当前存档");
			}
			return Snapshot(s);
		default:
			if (!(route == "scene.recordHandler.superWarehouseToBag"))
			{
				if (route == "scene.recordHandler.openPack")
				{
					return (Owner(s) == "") ? Error("请先进入当前存档") : Expand(s, q);
				}
				JsonObject result = (JsonObject)s.HandleCoreBeforeLocalBagCapacity(route, q);
				Normalize(s, s.info);
				return result;
			}
			goto case "scene.recordHandler.bagToWarehouse";
		case "scene.recordHandler.bagToWarehouse":
		case "scene.recordHandler.warehouseToBag":
		case "scene.recordHandler.bagToSuperWarehouse":
			return Transfer(s, route.Substring("scene.recordHandler.".Length), q);
		}
	}

	internal static void NormalizeBeforeLocalMaxCollection(GameState P_0, JsonObject P_1)
	{
		if (P_1 != null)
		{
			JsonObject jsonObject = Ensure(P_1, "bag");
			JsonObject props = Table(P_0, "Prop");
			int num = Page(Math.Max(Math.Max(Rows(Obj(jsonObject, "equip")), Rows(Obj(jsonObject, "fashion"))), Math.Max(Slots(Obj(jsonObject, "item"), props, 0), Slots(Obj(jsonObject, "item"), props, 1))), 500, 25);
			for (int i = 0; i < 4; i++)
			{
				jsonObject[Fields[i]] = num;
			}
			jsonObject["featherBagMax"] = Page(Rows(Obj(jsonObject, "feather")), 24, 12);
			int num2 = Page(Math.Max(Slots(Obj(jsonObject, "warehouseItem"), props, 0), Slots(Obj(jsonObject, "warehouseItem"), props, 1)), 250, 25);
			jsonObject["itemWarehouseMax"] = num2;
			jsonObject["consumablesWarehouseMax"] = num2;
			int num3 = Page(Math.Max(Slots(Obj(jsonObject, "superWareHouseItem"), props, 0), Slots(Obj(jsonObject, "superWareHouseItem"), props, 1)), 25, 25);
			jsonObject["superWareHouseItemBagMax"] = num3;
			jsonObject["superWareHouseConsumablesBagMax"] = num3;
			jsonObject["runeBagMax"] = Page(Rows(Obj(jsonObject, "rune")), 96, 24);
			jsonObject["formationFlagBagMax"] = Page(Rows(Obj(jsonObject, "formationFlag")), 120, 20);
			jsonObject["petElfBagMax"] = Page(Rows(Obj(jsonObject, "petElf")), 40, 16);
			jsonObject["petBagMax"] = Math.Max(43, Rows(Obj(jsonObject, "pet")));
			jsonObject["magicWeaponBagMax"] = Math.Max(999, Rows(Obj(jsonObject, "magicWeapon")));
		}
	}
}
