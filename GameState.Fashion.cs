using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject RenewFashion(JsonObject payload)
	{
		string text = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(text))
		{
			return Error(400, "Missing entityId");
		}
		JsonObject jsonObject = FindItemByEntityId(text);
		if (jsonObject == null || !string.Equals(ReadString(jsonObject, "type", string.Empty), "fashion", StringComparison.OrdinalIgnoreCase))
		{
			return Error(404, "Fashion " + text + " was not found");
		}
		int num = ReadInt(jsonObject, "id", 0);
		if (!fashionCatalog.TryGet(num, out FashionDefinition definition))
		{
			return Error(404, $"Fashion definition {num} was not found");
		}
		int val = Math.Max(0, ReadInt(payload, "i", ReadInt(payload, "renewId", 0)));
		string[] array = definition.RenewTime.Split(';', StringSplitOptions.TrimEntries);
		string[] array2 = definition.RenewTicket.Split(';', StringSplitOptions.TrimEntries);
		if (array.Length == 0)
		{
			array = new string[1] { definition.UsefulLife.ToString(CultureInfo.InvariantCulture) };
		}
		val = Math.Min(val, array.Length - 1);
		int num2 = ((val < array2.Length && int.TryParse(array2[val], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result)) ? Math.Max(0, result) : 0);
		int money = GetMoney("ticket");
		if (money < num2)
		{
			return Error(500, "Not enough ticket");
		}
		long num3 = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
		int num4 = (int.TryParse(array[val], NumberStyles.Integer, CultureInfo.InvariantCulture, out var result2) ? result2 : definition.UsefulLife);
		jsonObject["startTime"] = num3;
		checked
		{
			jsonObject["expiredTime"] = ((num4 < 0) ? (-1) : (num3 + unchecked((long)num4) * 24L * 60 * 60 * 1000));
			jsonObject["renewId"] = val;
			jsonObject["isRenew"] = 1;
			jsonObject["part"] = definition.Part;
		}
		SetMoney("ticket", money - num2);
		SaveActiveRoleLoadout(info["p1"]?.AsObject() ?? new JsonObject());
		Save();
		JsonObject jsonObject2 = new JsonObject
		{
			["code"] = 200,
			["fashion"] = jsonObject.DeepClone(),
			["consume"] = new JsonArray(),
			["give"] = new JsonArray()
		};
		if (num2 > 0)
		{
			jsonObject2["consume"].AsArray().Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = "ticket",
				["count"] = num2
			});
		}
		return jsonObject2;
	}

	// 分解时装：产出数量对齐客户端 FashionResolveView.as: floor(item.exp / resolveRatio)
	private JsonObject DiscardFashions(JsonObject payload)
	{
		JsonArray? entityIds = payload["entityIds"] as JsonArray;
		if (entityIds == null || entityIds.Count == 0)
		{
			return Error(400, "未选择要分解的时装");
		}
		JsonObject? bag = info["bag"]?["fashion"] as JsonObject;
		if (bag == null)
		{
			return Error(404, "时装背包不存在");
		}
		List<string> targets = new List<string>();
		foreach (JsonNode? node in entityIds)
		{
			string entityId = ((node is JsonValue value && value.TryGetValue<string>(out string? text)) ? text : null) ?? string.Empty;
			if (string.IsNullOrWhiteSpace(entityId) || targets.Contains(entityId))
			{
				continue;
			}
			if (!(bag[entityId] is JsonObject))
			{
				return Error(404, "时装 " + entityId + " 不在背包中");
			}
			targets.Add(entityId);
		}
		if (targets.Count == 0)
		{
			return Error(400, "没有可分解的时装");
		}
		Dictionary<int, int> gains = new Dictionary<int, int>();
		JsonArray removed = new JsonArray();
		foreach (string entityId in targets)
		{
			JsonObject item = bag[entityId]!.AsObject();
			int fashionId = ReadInt(item, "id", 0);
			if (!fashionCatalog.TryGet(fashionId, out FashionDefinition definition))
			{
				return Error(404, "时装 " + fashionId + " 配置不存在");
			}
			int exp = Math.Max(0, ReadInt(item, "exp", 0));
			int ratio = definition.ResolveRatio;
			int count = ((ratio > 0) ? (exp / ratio) : 0);
			if (count > 0)
			{
				int giveId = ((definition.ResolveItemId > 0) ? definition.ResolveItemId : 601020001);
				gains[giveId] = (gains.TryGetValue(giveId, out int old) ? old : 0) + count;
			}
			bag.Remove(entityId);
			removed.Add(entityId);
			DiagnosticLog.Write($"[fashion] discard entity={entityId} id={fashionId} exp={exp} ratio={ratio} give={count}");
		}
		JsonArray give = new JsonArray();
		foreach (KeyValuePair<int, int> pair in gains)
		{
			JsonObject entry = new JsonObject
			{
				["type"] = "item",
				["subType"] = pair.Key,
				["count"] = pair.Value
			};
			AddGiveToBag(entry);
			give.Add(entry);
		}
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["entityIds"] = removed,
			["consume"] = new JsonArray(),
			["give"] = give
		};
	}

	// 合成时装：材料时装 exp + 合成道具 attributeV2，按 FashionGrade 升级
	private JsonObject FashionCompound(JsonObject payload)
	{
		string entityId = ReadString(payload, "entityId", string.Empty);
		if (string.IsNullOrWhiteSpace(entityId))
		{
			return Error(400, "Missing entityId");
		}
		JsonObject p1 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = p1;
		JsonObject equipments = p1["equipments"]?.AsObject() ?? new JsonObject();
		p1["equipments"] = equipments;
		JsonObject? bag = info["bag"]?["fashion"] as JsonObject;

		// 合成主体优先取"身上装备"的时装，其次才是背包
		JsonObject? main = null;
		string mainSlot = string.Empty;
		foreach (KeyValuePair<string, JsonNode> pair in equipments)
		{
			if (pair.Value is JsonObject equipped && ReadString(equipped, "entityId", string.Empty) == entityId)
			{
				main = equipped;
				mainSlot = pair.Key;
				break;
			}
		}
		if (main == null && bag != null && bag[entityId] is JsonObject bagMain)
		{
			main = bagMain;
		}
		if (main == null)
		{
			return Error(404, "主时装不在身上或背包中");
		}
		int mainId = ReadInt(main, "id", 0);
		JsonObject? mainRow = FeatureRow("Fashion", mainId);
		if (mainRow == null)
		{
			return Error(404, "时装 " + mainId + " 配置不存在");
		}
		if (ReadString(main, "type", "fashion") != "fashion")
		{
			return Error(400, "不是时装");
		}
		CopyFashionAttributes(main, mainRow);
		string part = ReadString(mainRow, "part", ReadString(main, "part", string.Empty));
		string grade = ReadString(mainRow, "fashionGrade", "grade1");
		int maxLev = ReadInt(mainRow, "fashionMaxLev", 47);
		int nextId = ReadInt(mainRow, "nextFashionId", -1);
		int refineMax = ReadInt(FeatureRow("Common", 1), "fashionRefineMaxLev", 47);

		long exp = Math.Max(0, ReadInt(main, "exp", 0));

		JsonArray consumeEntityId = payload["consumeEntityId"] as JsonArray ?? new JsonArray();
		List<string> consumed = new List<string>();
		foreach (JsonNode? node in consumeEntityId)
		{
			string materialId = ((node is JsonValue value && value.TryGetValue<string>(out string? text)) ? text : null) ?? string.Empty;
			if (string.IsNullOrWhiteSpace(materialId) || consumed.Contains(materialId))
			{
				continue;
			}
			if (bag == null || !(bag[materialId] is JsonObject material))
			{
				return Error(404, "材料时装 " + materialId + " 不在背包中");
			}
			int materialNum = ReadInt(material, "id", 0);
			JsonObject? materialRow = FeatureRow("Fashion", materialNum);
			if (materialRow == null)
			{
				return Error(404, "材料时装 " + materialNum + " 配置不存在");
			}
			if (ReadString(materialRow, "part", string.Empty) != part)
			{
				return Error(400, "必须是同部位的时装");
			}
			exp += Math.Max(0, ReadInt(material, "exp", 0));
			consumed.Add(materialId);
		}

		JsonArray itemIds = payload["itemId"] as JsonArray ?? new JsonArray();
		Dictionary<int, int> needItems = new Dictionary<int, int>();
		foreach (JsonNode? node in itemIds)
		{
			int itemId = ReadNodeInt(node, 0);
			if (itemId <= 0)
			{
				continue;
			}
			needItems[itemId] = (needItems.TryGetValue(itemId, out int old) ? old : 0) + 1;
		}
		JsonObject? itemBag = info["bag"]?["item"] as JsonObject;
		foreach (KeyValuePair<int, int> pair in needItems)
		{
			JsonObject? prop = FeatureRow("Prop", pair.Key);
			if (prop == null)
			{
				return Error(404, "道具 " + pair.Key + " 配置不存在");
			}
			if (ReadInt(prop, "propType", 0) != 1020)
			{
				return Error(400, "不是时装合成道具");
			}
			int stack = ((itemBag?["local_item_" + pair.Key] is JsonObject st) ? ReadInt(st, "count", 0) : 0);
			if (stack < pair.Value)
			{
				return Error(400, "道具不足");
			}
		}
		foreach (KeyValuePair<int, int> pair in needItems)
		{
			JsonObject? st = itemBag?["local_item_" + pair.Key] as JsonObject;
			int left = ReadInt(st, "count", 0) - pair.Value;
			if (left <= 0)
			{
				itemBag?.Remove("local_item_" + pair.Key);
			}
			else if (st != null)
			{
				st["count"] = left;
			}
			JsonObject? prop = FeatureRow("Prop", pair.Key);
			exp += (long)Math.Max(0, ReadInt(prop, "attributeV2", 0)) * pair.Value;
		}

		// 经验是“累计值”：进阶后溢出经验继续保留，只有超过 FashionGrade 上限的部分才丢弃
		long totalExp = exp;
		int level = 0;
		bool upgraded = false;
		string currentGrade = grade;
		int currentMaxLev = maxLev;
		int currentNext = nextId;
		for (int guard = 0; guard < 10; guard++)
		{
			level = 0;
			for (int lv = 0; lv <= refineMax; lv++)
			{
				JsonObject? row = FeatureRow("FashionGrade", lv);
				if (row == null)
				{
					break;
				}
				if (totalExp >= ReadInt(row, currentGrade, int.MaxValue))
				{
					level = lv;
				}
				else
				{
					break;
				}
			}
			level = Math.Min(level, refineMax);
			if (currentNext <= 0 || level < currentMaxLev)
			{
				break;
			}
			JsonObject? nextRow = FeatureRow("Fashion", currentNext);
			if (nextRow == null)
			{
				break;
			}
			main["id"] = currentNext;
			CopyFashionAttributes(main, nextRow);
			upgraded = true;
			currentGrade = ReadString(nextRow, "fashionGrade", currentGrade);
			currentMaxLev = ReadInt(nextRow, "fashionMaxLev", currentMaxLev);
			currentNext = ReadInt(nextRow, "nextFashionId", -1);
			part = ReadString(nextRow, "part", part);
		}
		JsonObject? capRow = FeatureRow("FashionGrade", refineMax);
		int capExp = ReadInt(capRow, currentGrade, int.MaxValue);
		if (totalExp > capExp)
		{
			totalExp = capExp;
		}
		if (level == 0)
		{
			int baseExp = Math.Max(0, ReadInt(FeatureRow("FashionGrade", 0), currentGrade, 0));
			if (totalExp < baseExp)
			{
				totalExp = baseExp;
			}
		}
		main["exp"] = (int)Math.Min(totalExp, int.MaxValue);
		main["level"] = level;
		main["part"] = part;

		JsonArray removed = new JsonArray();
		if (bag != null)
		{
			foreach (string materialId in consumed)
			{
				bag.Remove(materialId);
				removed.Add(materialId);
			}
			bag.Remove(entityId);
		}
		else
		{
			foreach (string materialId in consumed)
			{
				removed.Add(materialId);
			}
		}

		main["type"] = "fashion";
		main["part"] = part;
		main["entityId"] = entityId;
		if (!string.IsNullOrEmpty(mainSlot))
		{
			if (mainSlot != part)
			{
				equipments.Remove(mainSlot);
				equipments[part] = main;
			}
			else
			{
				equipments[mainSlot] = main;
			}
		}
		else
		{
			equipments[part] = main;
		}
		SaveActiveRoleLoadout(p1);
		Save();
		JsonArray consumeItems = new JsonArray();
		foreach (KeyValuePair<int, int> pair in needItems)
		{
			// 让客户端 CMD_CONSUME_ITEM 本地同步扣除材料数量
			consumeItems.Add(new JsonObject { ["type"] = "item", ["subType"] = pair.Key, ["count"] = pair.Value });
		}
		DiagnosticLog.Write($"[fashion] compound id={mainId} exp={exp} level={level} maxLev={maxLev} next={nextId} upgrade={upgraded} mats={consumed.Count} items={needItems.Count}");
		return new JsonObject
		{
			["code"] = 200,
			["fashion"] = main.DeepClone(),
			["consumeEntityId"] = removed,
			["consume"] = consumeItems,
			["give"] = new JsonArray()
		};
	}

	// 额外值被拿走后，旧时装按剩余经验降回对应品质
	private void DowngradeFashion(JsonObject item, JsonObject row, long exp, int refineMax)
	{
		int originalId = ReadInt(row, "originalFashionId", ReadInt(item, "id", 0));
		JsonObject? current = FeatureRow("Fashion", originalId) ?? row;
		JsonObject best = current;
		int guard = 0;
		while (current != null && guard++ < 20)
		{
			int next = ReadInt(current, "nextFashionId", -1);
			if (next <= 0)
			{
				break;
			}
			JsonObject? nextRow = FeatureRow("Fashion", next);
			if (nextRow == null || ReadInt(nextRow, "fashionExp", 0) > exp)
			{
				break;
			}
			best = nextRow;
			current = nextRow;
		}
		item["id"] = ReadInt(best, "id", ReadInt(item, "id", 0));
		item["exp"] = (int)Math.Min(exp, int.MaxValue);
		string grade = ReadString(best, "fashionGrade", "grade1");
		int maxLev = Math.Min(ReadInt(best, "fashionMaxLev", refineMax), refineMax);
		item["level"] = Math.Min(FashionLevelOf(grade, exp, refineMax), maxLev);
		CopyFashionAttributes(item, best);
		item["type"] = "fashion";
	}

	// 该时装在当前阶级下，从基础值到满级阈值的进度跨度
	// 按累计经验算等级（不超过 refineMax）
	private int FashionLevelOf(string grade, long exp, int refineMax)
	{
		int level = 0;
		for (int lv = 0; lv <= refineMax; lv++)
		{
			JsonObject? row = FeatureRow("FashionGrade", lv);
			if (row == null)
			{
				break;
			}
			if (exp >= ReadInt(row, grade, int.MaxValue))
			{
				level = lv;
			}
			else
			{
				break;
			}
		}
		return Math.Min(level, refineMax);
	}

	// 把 Fashion.json 里的属性复制到物品上（进阶/发放/修正共用）
	private static void CopyFashionAttributes(JsonObject target, JsonObject? row)
	{
		if (row == null)
		{
			return;
		}
		string[] attributes = new string[26]
		{
			"hpMax", "mpMax", "atk", "phyDef", "magRes", "reHP", "reMP",
			"hit", "dodge", "critical", "toughness", "lucky", "guardian",
			"hpMaxAdd", "mpMaxAdd", "atkAdd", "phyDefAdd", "magResAdd", "reHPAdd", "reMPAdd",
			"hitAdd", "dodgeAdd", "criticalAdd", "toughnessAdd", "luckyAdd", "guardianAdd"
		};
		foreach (string attribute in attributes)
		{
			if (row[attribute] != null)
			{
				target[attribute] = ReadInt(row, attribute, 0);
			}
		}
		if (row["quality"] != null)
		{
			target["quality"] = ReadInt(row, "quality", ReadInt(target, "quality", 0));
		}
	}

	// 快捷合成：客户端 FashionBatchView 发的是 {targetId, entityId, itemId, count}
	private JsonObject FashionBatchCompound(JsonObject payload)
	{
		string entityId = ReadString(payload, "entityId", string.Empty);
		int itemId = ReadInt(payload, "itemId", 0);
		int itemCount = Math.Max(0, ReadInt(payload, "count", 0));
		if (string.IsNullOrWhiteSpace(entityId) || itemId <= 0 || itemCount <= 0)
		{
			return Error(400, "参数错误");
		}
		JsonObject? main = FindFashionEntity(entityId, out string mainSlot, out bool mainEquipped);
		if (main == null)
		{
			return Error(404, "主时装不在身上或背包中");
		}
		int mainId = ReadInt(main, "id", 0);
		JsonObject? mainRow = FeatureRow("Fashion", mainId);
		if (mainRow == null)
		{
			return Error(404, "时装 " + mainId + " 配置不存在");
		}
		CopyFashionAttributes(main, mainRow);
		JsonObject? prop = FeatureRow("Prop", itemId);
		if (prop == null)
		{
			return Error(404, "道具 " + itemId + " 配置不存在");
		}
		if (ReadInt(prop, "propType", 0) != 1020)
		{
			return Error(400, "不是时装合成道具");
		}
		JsonObject? itemBag = info["bag"]?["item"] as JsonObject;
		JsonObject? stack = itemBag?["local_item_" + itemId] as JsonObject;
		int have = ReadInt(stack, "count", 0);
		if (have < itemCount)
		{
			return Error(400, "道具不足");
		}
		string part = ReadString(mainRow, "part", ReadString(main, "part", string.Empty));
		string grade = ReadString(mainRow, "fashionGrade", "grade1");
		int maxLev = ReadInt(mainRow, "fashionMaxLev", 47);
		int nextId = ReadInt(mainRow, "nextFashionId", -1);
		int refineMax = ReadInt(FeatureRow("Common", 1), "fashionRefineMaxLev", 47);
		long totalExp = Math.Max(0, ReadInt(main, "exp", 0)) + (long)Math.Max(0, ReadInt(prop, "attributeV2", 0)) * itemCount;

		int level = 0;
		string currentGrade = grade;
		int currentMaxLev = maxLev;
		int currentNext = nextId;
		for (int guard = 0; guard < 10; guard++)
		{
			level = 0;
			for (int lv = 0; lv <= refineMax; lv++)
			{
				JsonObject? row = FeatureRow("FashionGrade", lv);
				if (row == null)
				{
					break;
				}
				if (totalExp >= ReadInt(row, currentGrade, int.MaxValue))
				{
					level = lv;
				}
				else
				{
					break;
				}
			}
			level = Math.Min(level, refineMax);
			if (currentNext <= 0 || level < currentMaxLev)
			{
				break;
			}
			JsonObject? nextRow = FeatureRow("Fashion", currentNext);
			if (nextRow == null)
			{
				break;
			}
			main["id"] = currentNext;
			CopyFashionAttributes(main, nextRow);
			currentGrade = ReadString(nextRow, "fashionGrade", currentGrade);
			currentMaxLev = ReadInt(nextRow, "fashionMaxLev", currentMaxLev);
			currentNext = ReadInt(nextRow, "nextFashionId", -1);
			part = ReadString(nextRow, "part", part);
		}
		JsonObject? capRow = FeatureRow("FashionGrade", refineMax);
		int capExp = ReadInt(capRow, currentGrade, int.MaxValue);
		if (totalExp > capExp)
		{
			totalExp = capExp;
		}
		if (level == 0)
		{
			int baseExp = Math.Max(0, ReadInt(FeatureRow("FashionGrade", 0), currentGrade, 0));
			if (totalExp < baseExp)
			{
				totalExp = baseExp;
			}
		}
		int left = have - itemCount;
		if (left <= 0)
		{
			itemBag?.Remove("local_item_" + itemId);
		}
		else if (stack != null)
		{
			stack["count"] = left;
		}
		main["exp"] = (int)Math.Min(totalExp, int.MaxValue);
		main["level"] = level;
		main["type"] = "fashion";
		main["part"] = part;
		main["entityId"] = entityId;
		JsonObject p1 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = p1;
		JsonObject equipments = p1["equipments"]?.AsObject() ?? new JsonObject();
		p1["equipments"] = equipments;
		if (mainEquipped)
		{
			equipments[mainSlot] = main;
		}
		else
		{
			if (info["bag"]?["fashion"] is JsonObject bag)
			{
				bag.Remove(entityId);
			}
			equipments[part] = main;
		}
		SaveActiveRoleLoadout(p1);
		Save();
		DiagnosticLog.Write($"[fashion] batch id={mainId} item={itemId} count={itemCount} exp={totalExp} level={level}");
		return new JsonObject
		{
			["code"] = 200,
			["fashion"] = main.DeepClone(),
			["consumeEntityId"] = new JsonArray(),
			["consume"] = new JsonArray { new JsonObject { ["type"] = "item", ["subType"] = itemId, ["count"] = itemCount } },
			["give"] = new JsonArray()
		};
	}

	// 按 entityId 在“身上装备”或“时装背包”里找一件时装
	private JsonObject? FindFashionEntity(string entityId, out string slot, out bool equipped)	{
		slot = string.Empty;
		equipped = false;
		if (string.IsNullOrWhiteSpace(entityId))
		{
			return null;
		}
		JsonObject? p1 = info["p1"]?.AsObject();
		if (p1?["equipments"] is JsonObject equips)
		{
			foreach (KeyValuePair<string, JsonNode> pair in equips)
			{
				if (pair.Value is JsonObject item && ReadString(item, "entityId", string.Empty) == entityId && ReadString(item, "type", "fashion") == "fashion")
				{
					slot = pair.Key;
					equipped = true;
					return item;
				}
			}
		}
		if (info["bag"]?["fashion"] is JsonObject bag && bag[entityId] is JsonObject bagItem)
		{
			return bagItem;
		}
		return null;
	}

	// 宝珠：消耗 FashionExtract.joinItem 里的道具，按 extractExp 升级
	private JsonObject FashionAddBaoZhuExp(JsonObject payload)
	{
		int itemId = ReadInt(payload, "itemId", 0);
		int num = Math.Max(0, ReadInt(payload, "num", 0));
		if (itemId <= 0 || num <= 0)
		{
			return Error(400, "参数错误");
		}
		JsonObject? extract = FeatureRow("FashionExtract", 1);
		if (extract == null)
		{
			return Error(404, "FashionExtract 配置不存在");
		}
		string[] joinItem = ReadString(extract, "joinItem", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries);
		if (!joinItem.Contains(itemId.ToString(CultureInfo.InvariantCulture)))
		{
			return Error(400, "该道具不能用于宝珠");
		}
		JsonObject? prop = FeatureRow("Prop", itemId);
		int perExp = Math.Max(0, ReadInt(prop, "attributeV2", 0));
		JsonObject? itemBag = info["bag"]?["item"] as JsonObject;
		JsonObject? stack = itemBag?["local_item_" + itemId] as JsonObject;
		int have = ReadInt(stack, "count", 0);
		if (have < num)
		{
			return Error(400, "道具不足");
		}
		int maxLev = ReadInt(extract, "extractLevMax", 40);
		string[] costs = ReadString(extract, "extractExp", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries);
		JsonObject p1 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = p1;
		JsonObject baoZhu = p1["baoZhu"]?.AsObject() ?? new JsonObject();
		p1["baoZhu"] = baoZhu;
		int level = Math.Clamp(ReadInt(baoZhu, "lv", 0), 0, maxLev);
		long exp = Math.Max(0, ReadInt(baoZhu, "exp", 0)) + (long)perExp * num;
		while (level < maxLev && level < costs.Length && long.TryParse(costs[level], NumberStyles.Integer, CultureInfo.InvariantCulture, out long need) && need > 0 && exp >= need)
		{
			exp -= need;
			level++;
		}
		baoZhu["lv"] = level;
		baoZhu["exp"] = (int)Math.Min(exp, int.MaxValue);
		int left = have - num;
		if (left <= 0)
		{
			itemBag?.Remove("local_item_" + itemId);
		}
		else if (stack != null)
		{
			stack["count"] = left;
		}
		if (p1["equipments"] is JsonObject equips)
		{
			foreach (KeyValuePair<string, JsonNode> pair in equips)
			{
				if (pair.Value is JsonObject fashion && ReadString(fashion, "type", string.Empty) == "fashion")
				{
					fashion["baoZhuLv"] = level;
				}
			}
		}
		if (info["bag"]?["fashion"] is JsonObject bagFashion)
		{
			foreach (KeyValuePair<string, JsonNode> pair in bagFashion)
			{
				if (pair.Value is JsonObject fashion && ReadString(fashion, "type", string.Empty) == "fashion")
				{
					fashion["baoZhuLv"] = level;
				}
			}
		}
		SaveActiveRoleLoadout(p1);
		Save();
		DiagnosticLog.Write($"[fashion] baozhu item={itemId} num={num} exp={perExp * num} lv={level} exp={exp}");
		return new JsonObject
		{
			["code"] = 200,
			["baoZhu"] = baoZhu.DeepClone(),
			["consume"] = new JsonArray { new JsonObject { ["type"] = "item", ["subType"] = itemId, ["count"] = num } },
			["give"] = new JsonArray()
		};
	}

	// 继承：type 求和 1=合成值传承，2=有效期传承，3=两者
	private JsonObject FashionInherit(JsonObject payload)
	{
		string entityId = ReadString(payload, "entityId", string.Empty);
		string sourceEntityId = ReadString(payload, "srcEntityId", string.Empty);
		if (string.IsNullOrWhiteSpace(entityId) || string.IsNullOrWhiteSpace(sourceEntityId))
		{
			return Error(400, "缺少时装 entityId");
		}
		if (entityId == sourceEntityId)
		{
			return Error(400, "不能传承给自己");
		}
		JsonObject? target = FindFashionEntity(entityId, out string targetSlot, out bool targetEquipped);
		JsonObject? source = FindFashionEntity(sourceEntityId, out string sourceSlot, out bool sourceEquipped);
		if (target == null)
		{
			return Error(404, "目标时装不存在");
		}
		if (source == null)
		{
			return Error(404, "来源时装不存在");
		}
		int targetId = ReadInt(target, "id", 0);
		int sourceId = ReadInt(source, "id", 0);
		JsonObject? targetRow = FeatureRow("Fashion", targetId);
		JsonObject? sourceRow = FeatureRow("Fashion", sourceId);
		if (targetRow == null || sourceRow == null)
		{
			return Error(404, "时装配置不存在");
		}
		string targetGrade = ReadString(targetRow, "fashionGrade", "grade1");
		string sourceGrade = ReadString(sourceRow, "fashionGrade", "grade1");
		if (targetGrade != sourceGrade)
		{
			return Error(400, "只有同品质时装才能传承");
		}
		int typeSum = 0;
		if (payload["type"] is JsonArray typeArray)
		{
			foreach (JsonNode? node in typeArray)
			{
				typeSum += ReadNodeInt(node, 0);
			}
		}
		if (typeSum <= 0)
		{
			return Error(400, "至少选择一种传承方式");
		}
		if (!int.TryParse(targetGrade.Replace("grade", string.Empty), NumberStyles.Integer, CultureInfo.InvariantCulture, out int gradeNum))
		{
			gradeNum = 1;
		}
		JsonObject? inheritRow = FeatureRow("FashionInheritNew", gradeNum);
		if (inheritRow == null)
		{
			return Error(404, "FashionInheritNew 配置不存在");
		}
		string[] consumeIds = ReadString(inheritRow, "consumeId", string.Empty).Split(';', StringSplitOptions.RemoveEmptyEntries);
		Dictionary<int, int> costs = new Dictionary<int, int>();
		void AddConsume(string text)
		{
			if (!int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out int cfgId))
			{
				return;
			}
			JsonObject? cfg = FeatureRow("ConsumeConfig", cfgId);
			if (cfg == null)
			{
				return;
			}
			int subType = ReadInt(cfg, "consume_subType", 0);
			int count = ReadInt(cfg, "consume_count", 0);
			if (subType > 0 && count > 0)
			{
				costs[subType] = (costs.TryGetValue(subType, out int old) ? old : 0) + count;
			}
		}
		if (typeSum == 1)
		{
			if (consumeIds.Length < 1) return Error(404, "传承消耗配置缺失");
			AddConsume(consumeIds[0]);
		}
		else if (typeSum == 2)
		{
			if (consumeIds.Length < 2) return Error(404, "传承消耗配置缺失");
			AddConsume(consumeIds[1]);
		}
		else
		{
			foreach (string consumeId in consumeIds)
			{
				AddConsume(consumeId);
			}
		}
		if (costs.Count == 0)
		{
			return Error(404, "传承消耗配置缺失");
		}
		JsonObject? itemBag = info["bag"]?["item"] as JsonObject;
		foreach (KeyValuePair<int, int> pair in costs)
		{
			int stack = ((itemBag?["local_item_" + pair.Key] is JsonObject st) ? ReadInt(st, "count", 0) : 0);
			if (stack < pair.Value)
			{
				return Error(400, "传承道具不足");
			}
		}
		foreach (KeyValuePair<int, int> pair in costs)
		{
			JsonObject? st = itemBag?["local_item_" + pair.Key] as JsonObject;
			int left = ReadInt(st, "count", 0) - pair.Value;
			if (left <= 0)
			{
				itemBag?.Remove("local_item_" + pair.Key);
			}
			else if (st != null)
			{
				st["count"] = left;
			}
		}
		long now = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
		int sourceExpired = ReadInt(source, "expiredTime", -1);
		int refineMax = ReadInt(FeatureRow("Common", 1), "fashionRefineMaxLev", 47);
		int sourceBase = Math.Max(0, ReadInt(sourceRow, "fashionExp", 0));
		int sourceExpNow = Math.Max(0, ReadInt(source, "exp", 0));
		int extraExp = Math.Max(0, sourceExpNow - sourceBase);
		if ((typeSum & 1) == 1)
		{
			// 有效值传承：扣除本阶级固有合成值后，整段额外值加到身上装备
			// 例：旧 120701007 fashionExp=104400，固有值 1200 → 目标 = 3600 + 104400 - 1200
			int classBase = Math.Max(0, ReadInt(FeatureRow("FashionGrade", 0), targetGrade, 0));
			int transfer = Math.Max(0, sourceExpNow - classBase);
			int targetBase = Math.Max(0, ReadInt(targetRow, "fashionExp", 0));
			target["exp"] = (int)Math.Min((long)targetBase + transfer, int.MaxValue);
			source["exp"] = classBase;
			extraExp = transfer;
			// 旧装备额外值被拿走，按剩余的固有值降品质
			DowngradeFashion(source, sourceRow, classBase, refineMax);
		}
		if ((typeSum & 2) == 2)
		{
			// 有效期传承：旧装备立即过期，有效期转给身上装备
			source["expiredTime"] = now;
			source["isRenew"] = 0;
			target["expiredTime"] = sourceExpired;
			target["isRenew"] = ReadInt(source, "isRenew", 1);
			string[] carryFields = new string[6] { "startTime", "renewId", "renewTime", "renewTicket", "usefulLife", "part" };
			foreach (string field in carryFields)
			{
				if (source[field] != null)
				{
					target[field] = source[field].DeepClone();
				}
			}
		}
		string currentGrade = targetGrade;
		int currentMaxLev = ReadInt(targetRow, "fashionMaxLev", 47);
		int currentNext = ReadInt(targetRow, "nextFashionId", -1);
		JsonObject? currentRow = targetRow;
		long targetExp = Math.Max(0, ReadInt(target, "exp", 0));
		int targetLevel = 0;
		for (int guard = 0; guard < 10; guard++)
		{
			targetLevel = FashionLevelOf(currentGrade, targetExp, refineMax);
			if (currentNext <= 0 || targetLevel < currentMaxLev)
			{
				break;
			}
			JsonObject? nextRow = FeatureRow("Fashion", currentNext);
			if (nextRow == null)
			{
				break;
			}
			target["id"] = currentNext;
			CopyFashionAttributes(target, nextRow);
			currentRow = nextRow;
			currentGrade = ReadString(nextRow, "fashionGrade", currentGrade);
			currentMaxLev = ReadInt(nextRow, "fashionMaxLev", currentMaxLev);
			currentNext = ReadInt(nextRow, "nextFashionId", -1);
		}
		int finalMaxLev = Math.Min(ReadInt(currentRow, "fashionMaxLev", refineMax), refineMax);
		JsonObject? capRow = FeatureRow("FashionGrade", finalMaxLev);
		int capExp = ReadInt(capRow, currentGrade, int.MaxValue);
		if (targetExp > capExp)
		{
			// 已到版本最高品质，溢出值直接废弃
			targetExp = capExp;
		}
		targetLevel = FashionLevelOf(currentGrade, targetExp, finalMaxLev);
		target["exp"] = (int)Math.Min(targetExp, int.MaxValue);
		target["level"] = Math.Min(targetLevel, finalMaxLev);
		CopyFashionAttributes(target, currentRow);
		string part = ReadString(currentRow ?? targetRow, "part", ReadString(target, "part", string.Empty));
		target["type"] = "fashion";
		target["part"] = part;
		target["entityId"] = entityId;
		JsonObject p1 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = p1;
		JsonObject equipments = p1["equipments"]?.AsObject() ?? new JsonObject();
		p1["equipments"] = equipments;
		if (targetEquipped)
		{
			equipments[targetSlot] = target;
		}
		else
		{
			if (info["bag"]?["fashion"] is JsonObject bag)
			{
				bag.Remove(entityId);
			}
			equipments[part] = target;
		}
		SaveActiveRoleLoadout(p1);
		Save();
		JsonArray consume = new JsonArray();
		foreach (KeyValuePair<int, int> pair in costs)
		{
			consume.Add(new JsonObject { ["type"] = "item", ["subType"] = pair.Key, ["count"] = pair.Value });
		}
		DiagnosticLog.Write($"[fashion] inherit target={entityId} src={sourceEntityId} type={typeSum} extra={extraExp} consume={costs.Count}");
		return new JsonObject
		{
			["code"] = 200,
			["fashion"] = target.DeepClone(),
			["srcFashion"] = source.DeepClone(),
			["consumeEntityId"] = new JsonArray(),
			["consume"] = consume,
			["give"] = new JsonArray()
		};
	}

}
