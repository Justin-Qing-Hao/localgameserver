using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal static class FullMallContract
{

	private static int Int(JsonNode v, int fallback = -1) => GameConfigService.Integer(v, fallback);

	private static string Str(JsonNode v)
	{
		return (v == null) ? "" : v.ToString();
	}

	private static JsonObject Error(string text)
	{
		return new JsonObject
		{
			["code"] = 500,
			["error"] = text,
			["msg"] = text
		};
	}

	internal static JsonObject Table(GameState s, string name)
	{
		var config = s.Config;
		return name == "Mall" ? config.Mall : config.Game(name);
	}

	internal static JsonObject BuildCatalog(JsonObject source, JsonObject runes)
	{
		var catalog = source.DeepClone().AsObject();
		ListRunes(catalog, runes);
		if (catalog["91990"] == null && catalog["241"] is JsonObject wing)
		{
			var crane=wing.DeepClone().AsObject();
			crane["name"]="鹤之翼";
			crane["id"]="91990";
			crane["sell_subType"]="101030005";
			crane["purchaseMaxNum"]=1;
			crane["dayPurchaseMaxNum"]=-1;
			crane["weekPurchaseMaxNum"]=-1;
			crane.Remove("localSchedule");
			crane.Remove("localTimes");
			crane["consume_count"]="480";
			crane["tabType"]=1;
			crane["showLevel"]=1;
			crane.Remove("localOriginalLevel");
			catalog["91990"]=crane;
		}
		foreach (var pair in catalog)
		{
			// Only explicitly scheduled listings use dates. Legacy event items remain available.
			if (pair.Value is not JsonObject row || row.ContainsKey("localOriginalLevel") || row["localSchedule"]?.GetValue<bool>() == true) continue;
			row["shelfTime"] = "-1";
			row["underTime"] = "-1";
		}
		return catalog;
	}

	private static void ListRunes(JsonObject mall, JsonObject runes)
	{
		foreach (var pair in runes)
		{
			var rune = pair.Value;
			int id = Int(rune["id"]), price = Int(rune["ticket"]);
			if (id <= 0 || price <= 0) throw new InvalidDataException("灵符配置无效 " + pair.Key);
			// Reserve a stable product number per slot and tier without renumbering editor items.
			string sku = (92000 + id % 100000).ToString(CultureInfo.InvariantCulture);
			if (mall.ContainsKey(sku)) sku = pair.Key;
			if (mall.ContainsKey(sku)) continue;
			string amount = price.ToString(CultureInfo.InvariantCulture);
			mall[sku] = new JsonObject
			{
				["id"]=sku, ["name"]=Str(rune["name"]), ["sell_type"]="rune", ["sell_subType"]=pair.Key,
				["sell_count"]="1", ["consume_type"]="coin", ["consume_subType"]="ticket",
				["consume_count"]=amount, ["originalPrice"]=amount, ["discount"]=10,
				["mallType"]=0, ["tabType"]=1, ["order"]=1000+Int(rune["quality"])*100+Int(rune["part"])*20+id%100,
				["recommend"]=0, ["recommendOrder"]=9999, ["label"]=0, ["vip"]=0, ["showLevel"]=1,
				["usefulLife"]=-1, ["roleConditions"]=0, ["shelfTime"]="-1", ["underTime"]="-1",
				["purchaseMaxNum"]=-1, ["weekPurchaseMaxNum"]=-1, ["dayPurchaseMaxNum"]=-1,
				["visibleAfterDungeonId"]=-1, ["hideAfterDungeonId"]=-1, ["type_name"]="-1", ["type_value"]=-1
			};
		}
	}

	private static JsonObject Row(GameState s, string table, int id)
	{
		return Table(s, table)[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
	}

	internal static bool Passed(GameState s, int id)
	{
		if (id <= 0)
		{
			return false;
		}
		if (s.info["dungeon"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (item is JsonObject && Int(item["id"]) == id && Int(item["passNum"], 0) > 0)
				{
					return true;
				}
			}
		}
		return false;
	}

	internal static bool HasRole(GameState s, int role)
	{
		if (role == 0)
		{
			return true;
		}
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (s.info[propertyName] is JsonObject jsonObject && Int(jsonObject["charId"], 0) / 1 % 10 == role)
			{
				return true;
			}
		}
		return false;
	}

	private static bool ParseTime(JsonNode node, out DateTimeOffset time)
	{
		if (!DateTime.TryParseExact(Str(node), "yyyy/M/d-HH:mm:ss", CultureInfo.InvariantCulture, DateTimeStyles.None, out var result))
		{
			time = default;
			return false;
		}
		time = new DateTimeOffset(DateTime.SpecifyKind(result, DateTimeKind.Unspecified), TimeSpan.FromHours(8.0));
		return true;
	}

	internal static string ValidateRow(GameState s, JsonObject row, int count, JsonNode quotedPrice)
	{
		if (row == null)
		{
			return "此商品不在当前客户端商城配置中";
		}
		if (count < 1 || count > 10000)
		{
			return "购买数量必须为1至10000的整数";
		}
		int num = Int(row["consume_count"]);
		int num2 = Int(row["sell_count"]);
		if (num < 0 || num2 < 1 || (long)num * (long)count > int.MaxValue || (long)num2 * (long)count > int.MaxValue)
		{
			return "商品价格或数量配置无效";
		}
		if (quotedPrice != null && Int(quotedPrice) != num)
		{
			return "商品价格与当前配置不一致，请重新打开商城";
		}
		string text = Str(row["consume_subType"]);
		if (Str(row["consume_type"]) != "coin" || (text != "ticket" && text != "yuanbao" && text != "spirit"))
		{
			return "此商品的支付类型暂不支持，未扣款";
		}
		DateTimeOffset time;
		if (Str(row["shelfTime"]) != "-1")
		{
			if (!ParseTime(row["shelfTime"], out time))
			{
				return "商品上架日期无效";
			}
			if (DateTimeOffset.UtcNow < time)
			{
				return "此商品尚未上架";
			}
		}
		if (Str(row["underTime"]) != "-1")
		{
			if (!ParseTime(row["underTime"], out time))
			{
				return "商品下架日期无效";
			}
			if (DateTimeOffset.UtcNow > time)
			{
				return "此商品已经下架";
			}
		}
		if (!CollectionBonus.PurchaseRole(s, Int(row["roleConditions"], 0), row))
		{
			return "此商品不适用于当前角色";
		}
		if (!(s.info["p1"] is JsonObject jsonObject) || Int(jsonObject["level"], 0) < Int(row["showLevel"], 1))
		{
			return "角色等级未达到商品购买条件";
		}
		int num3 = Int(row["visibleAfterDungeonId"]);
		int num4 = Int(row["hideAfterDungeonId"]);
		if (num3 > 0 && !Passed(s, num3))
		{
			return "尚未通关此商品要求的关卡";
		}
		if (num4 > 0 && Passed(s, num4))
		{
			return "此商品已不符合购买条件";
		}
		JsonObject jsonObject2 = s.info["vip"] as JsonObject;
		if (Int(row["vip"], 0) > Int(jsonObject2?["level"], 0))
		{
			return "VIP等级未达到商品购买条件";
		}
		// Purchase limits are checked together for all lines before charging.
		string text2 = Str(row["sell_type"]);
		int num5 = Int(row["sell_subType"]);
		string text3 = text2 switch
		{
			"formationFlag" => "FormationFlag", 
			"rune" => "Rune", 
			"wing" => "WingId", 
			"petElf" => "PetElf", 
			"pet" => "Pet", 
			"feather" => "Feather", 
			"amulet" => "Magicweapon", 
			"equipment" => "Equipment", 
			"fashion" => "Fashion", 
			"item" => "Prop", 
			_ => null, 
		};
		if (text3 == null)
		{
			return "此商品类型暂不支持，未扣款";
		}
		JsonObject jsonObject3 = Row(s, text3, num5);
		if (text2 == "amulet")
		{
			if (count != 1 || num2 != 1)
			{
				return "每种法宝只需购买一件";
			}
			string text4 = RelicLifecycle.CanGrant(s, num5);
			if (text4 != null)
			{
				return text4;
			}
		}
		if (text2 == "pet" || text2 == "wing" || text2 == "petElf")
		{
			string text5 = MarketplaceSpecialGrant.CanGrant(s, text2, num5, checked(count * num2));
			if (text5 != null)
			{
				return text5;
			}
		}
		if (jsonObject3 == null)
		{
			return "商品资料缺失，暂不能购买";
		}
		if (text2 == "rune" || text2 == "formationFlag")
		{
			string text6 = ExtraEquipmentGrants.CanGrant(s, text2, num5);
			if (text6 != null)
			{
				return text6;
			}
		}
		if (text2 == "fashion")
		{
			if (!CollectionBonus.PurchaseRole(s, Int(jsonObject3["roleConditions"], 0), row))
			{
				return "此时装不适用于当前角色";
			}
			if (Int(jsonObject3["usefulLife"]) != Int(row["usefulLife"]))
			{
				return "时装有效期配置不一致，未扣款";
			}
			string text7 = Str(jsonObject3["part"]);
			if (text7 != "fashionWeapon" && text7 != "fashionArmor" && text7 != "fashionHelmet")
			{
				return "此时装部位暂不支持";
			}
			if (!s.fashionCatalog.TryGet(num5, out _))
			{
				return "时装资料尚未加载，未扣款";
			}
		}
		string text8 = Str(row["song_type"]);
		if (text8 != "" && text8 != "null")
		{
			int num6 = Int(row["song_subType"]);
			int num7 = Int(row["song_count"]);
			if (text8 != "item" || num6 < 1 || num7 < 1 || (long)num7 * (long)count > int.MaxValue || Row(s, "Prop", num6) == null)
			{
				return "商品赠品资料不完整，未扣款";
			}
		}
		return null;
	}

	private static JsonObject Limits(GameState s)
	{
		var today = DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8)).Date;
		string day = today.ToString("yyyyMMdd",CultureInfo.InvariantCulture);
		string week = today.AddDays(-((int)today.DayOfWeek+6)%7).ToString("yyyyMMdd",CultureInfo.InvariantCulture);
		var counters = s.info["localMallLimits"]?.DeepClone() as JsonObject ?? new JsonObject();
		if (Str(counters["day"]) != day) counters["daily"] = new JsonObject();
		if (Str(counters["week"]) != week) counters["weekly"] = new JsonObject();
		counters["forever"] ??= new JsonObject();
		counters["day"] = day;
		counters["week"] = week;
		return counters;
	}

	internal static void SyncLimits(GameState s, JsonObject reply)
	{
		var limits = Limits(s);
		// Flash reads the first matching counter even when the listing changed period.
		// Filter the cloned response only, so switching back retains the original quota.
		var mall = Table(s, "Mall");
		foreach (var (period,field) in new[]{("daily","dayPurchaseMaxNum"),("weekly","weekPurchaseMaxNum"),("forever","purchaseMaxNum")})
		{
			var counts = limits[period].AsObject();
			foreach (var id in counts.Select(p => p.Key).ToArray())
				if (Int(mall[id]?[field]) <= 0) counts.Remove(id);
		}
		reply["everyDaySetting"] ??= new JsonObject();
		reply["everyWeekSetting"] ??= new JsonObject();
		reply["everyDaySetting"]["mallBuyCount"] = limits["daily"].DeepClone();
		reply["everyWeekSetting"]["mallBuyCount"] = limits["weekly"].DeepClone();
		reply["mall"] = limits["forever"].DeepClone();
	}

	private static JsonObject Execute(GameState s, JsonArray ids, JsonArray counts, JsonArray prices, bool batch)
	{
		var limits = Limits(s);
		JsonArray jsonArray = new JsonArray();
		Dictionary<string, long> dictionary = new Dictionary<string, long>();
		for (int i = 0; i < ids.Count; i++)
		{
			int id = Int(ids[i]);
			JsonObject jsonObject = Row(s, "Mall", id);
			string text = ValidateRow(s, jsonObject, Int(counts[i]), prices[i]);
			if (text != null)
			{
				return Error(text);
			}
			if (batch && Str(jsonObject["sell_type"]) != "fashion")
			{
				return Error("批量时装购买只接受时装商品");
			}
			foreach (var (field,period) in new[]{("dayPurchaseMaxNum","daily"),("weekPurchaseMaxNum","weekly"),("purchaseMaxNum","forever")})
			{
				int max = Int(jsonObject[field]);
				if (max <= 0) continue;
				string sku = id.ToString(CultureInfo.InvariantCulture);
				int bought = Int(limits[period][sku]?["buyCount"],0);
				if (Int(counts[i]) > max-bought) return Error($"超过限购数量，还可购买{Math.Max(0,max-bought)}件");
				limits[period][sku] = new JsonObject { ["buyCount"]=bought+Int(counts[i]) };
			}
			jsonArray.Add(jsonObject.DeepClone());
			string key = Str(jsonObject["consume_subType"]);
			dictionary.TryGetValue(key, out var value);
			value += (long)Int(jsonObject["consume_count"]) * (long)Int(counts[i]);
			if (value > int.MaxValue)
			{
				return Error("本次购买金额过大");
			}
			dictionary[key] = value;
		}
		foreach (KeyValuePair<string, long> item in dictionary)
		{
			if (s.Wallet.Get(item.Key) < item.Value)
			{
				return Error("货币不足，本次购买未扣款");
			}
		}
		string text2 = s.Inventory.CheckPurchase(jsonArray, counts, fullMall: true);
		if (text2 != null)
		{
			return Error(text2);
		}
		JsonObject v = (JsonObject)s.info.DeepClone();
		JsonObject v2 = (JsonObject)s.user.DeepClone();
		bool flag = false;
		try
		{
			JsonArray jsonArray2 = new JsonArray();
			for (int j = 0; j < jsonArray.Count; j++)
			{
				JsonObject jsonObject2 = (JsonObject)jsonArray[j];
				int num = Int(counts[j]);
				string text3 = Str(jsonObject2["consume_subType"]);
				int num2 = checked(Int(jsonObject2["consume_count"]) * num);
				if (!s.Wallet.TrySpend(text3, num2)) throw new InvalidOperationException("余额不足");
				JsonArray jsonArray3 = new JsonArray();
				jsonArray3.Add(new JsonObject
				{
					["type"] = "coin",
					["subType"] = text3,
					["count"] = num2
				});
				jsonArray2.Add(new JsonObject
				{
					["code"] = 200,
					["consume"] = jsonArray3,
					["give"] = s.Rewards.GrantPurchase(jsonObject2, num, fullMall: true)
				});
			}
			s.info["localMallLimits"] = limits;
			foreach (JsonObject line in jsonArray2) SyncLimits(s,line);
			flag = true;
			s.Save();
			if (batch)
			{
				return new JsonObject
				{
					["code"] = 200,
					["result"] = jsonArray2
				};
			}
			return (JsonObject)jsonArray2[0].DeepClone();
		}
		catch
		{
			s.info = v;
			s.user = v2;
			if (flag)
			{
				try
				{
					s.Save();
				}
				catch
				{
					return Error("购买保存失败且回滚写入失败，请退出游戏后检查存档备份");
				}
			}
			return Error("购买未完成，已回滚本次扣款和发货");
		}
	}

	internal static JsonObject Buy(GameState s, JsonObject p)
	{
		if (p == null)
		{
			return Error("购买请求无效");
		}
		lock (s.stateGate)
		{
			try
			{
				return Execute(s, new JsonArray(new JsonNode[1] { Int(p["shopId"]) }), new JsonArray(new JsonNode[1] { Int(p["count"]) }), new JsonArray((p["money"] == null) ? null : p["money"].DeepClone()), batch: false);
			}
			catch
			{
				return Error("商城配置加载失败，本次购买未扣款");
			}
		}
	}

	internal static JsonObject Batch(GameState s, JsonObject p)
	{
		JsonArray jsonArray = ((p == null) ? null : (p["shopIds"] as JsonArray));
		JsonArray jsonArray2 = ((p == null) ? null : (p["money"] as JsonArray));
		if (jsonArray == null || jsonArray.Count < 1 || jsonArray.Count > 999 || jsonArray2 == null || jsonArray.Count != jsonArray2.Count)
		{
			return Error("批量购买数据无效");
		}
		lock (s.stateGate)
		{
			try
			{
				JsonArray jsonArray3 = new JsonArray();
				for (int i = 0; i < jsonArray.Count; i++)
				{
					jsonArray3.Add(1);
				}
				return Execute(s, jsonArray, jsonArray3, jsonArray2, batch: true);
			}
			catch
			{
				return Error("商城配置加载失败，本次购买未扣款");
			}
		}
	}

	internal static void OnEntry(GameState s, JsonObject reply)
	{
		if (reply["info"] is not JsonObject info) return;
		ExtraEquipmentGrants.Normalize(s);
		ExtraEquipmentGrants.RepairBag(s);
		if (info["bag"] is JsonObject bag && s.info["bag"]?["formationFlag"] is JsonObject flags)
			bag["formationFlag"] = flags.DeepClone();
		info["formation"] = s.info["formation"]?.DeepClone() ?? new JsonObject();
	}

	internal static JsonObject TryHandle(GameState s, string route, JsonObject payload)
	{
		bool petElf = route switch
		{
			"scene.petHandler.putOnEquip" or "scene.petHandler.takeOffEquip" => Str(payload?["type"]) == "petElf",
			"scene.petHandler.refinePetElf" or "scene.petHandler.advancePetElf" or
			"scene.petHandler.rebirthPetElf" or "scene.petHandler.freePetElf" => true,
			_ => false
		};
		bool formation = route is "scene.formationHandler.equip" or "scene.formationHandler.unequip";
		bool rune = route is "scene.magicWeaponHandler.inlayRune" or "scene.magicWeaponHandler.uninlayRune";
		if (!petElf && !formation && !rune) return null;

		var info = s.info.DeepClone().AsObject();
		var user = s.user.DeepClone().AsObject();
		try
		{
			if (petElf) return MarketplaceSpecialGrant.TryHandlePetElf(s, route, payload);
			var reply = ExtraEquipmentGrants.TryHandle(s, route, payload);
			if (Int(reply?["code"]) != 200) return reply;
			if (formation)
			{
				var power = GiftHandlerContract.Power(s);
				reply["power"] = power["power"].DeepClone();
				reply["fightPower"] = power["fightPower"].DeepClone();
			}
			s.Save();
			return reply;
		}
		catch
		{
			s.info = info;
			s.user = user;
			return Error("操作未完成，已恢复本次修改");
		}
	}
}
