using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class FullMallContract
{

	private static readonly Dictionary<string, JsonObject> Configs = new Dictionary<string, JsonObject>();

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void SetField(object s, string n, object v)
	{
		s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, v);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static JsonObject User(object s)
	{
		return (JsonObject)Field(s, "user");
	}

	private static int Int(JsonNode v, int fallback = -1)
	{
		decimal result;
		return (v != null && decimal.TryParse(v.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
	}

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

	internal static JsonObject Table(object s, string name)
	{
		string path = (string)Field(s, "featureConfigRoot");
		string text = Path.Combine(path, "game-config", name + ".json");
		if (!File.Exists(text))
		{
			text = Path.Combine(path, name + ".json");
		}
		lock (Configs)
		{
			if (Configs.TryGetValue(text, out var value))
			{
				return value;
			}
			string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text });
			if (!(JsonNode.Parse(json) is JsonObject jsonObject))
			{
				throw new InvalidDataException("Invalid configuration " + name);
			}
			// The local client and checkout share this in-memory catalog. Preserve dates on disk.
			if (name == "Mall")
			{
				ListRunes(jsonObject, Table(s, "Rune"));
				if (jsonObject["91990"] == null && jsonObject["241"] is JsonObject wing)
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
					jsonObject["91990"]=crane;
				}
				foreach (var pair in jsonObject)
				{
					// Only explicitly scheduled listings use dates. Legacy event items remain available.
					if (pair.Value is not JsonObject row || row.ContainsKey("localOriginalLevel") || row["localSchedule"]?.GetValue<bool>() == true) continue;
					row["shelfTime"] = "-1";
					row["underTime"] = "-1";
				}
			}
			Configs[text] = jsonObject;
			return jsonObject;
		}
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

	private static JsonObject Row(object s, string table, int id)
	{
		return Table(s, table)[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
	}

	internal static bool Passed(object s, int id)
	{
		if (id <= 0)
		{
			return false;
		}
		if (Info(s)["dungeon"] is JsonArray jsonArray)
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

	internal static bool HasRole(object s, int role)
	{
		if (role == 0)
		{
			return true;
		}
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (Info(s)[propertyName] is JsonObject jsonObject && Int(jsonObject["charId"], 0) / 1 % 10 == role)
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

	private static string ValidateRow(GameState s, JsonObject row, int count, JsonNode quotedPrice)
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
		if (!(Info(s)["p1"] is JsonObject jsonObject) || Int(jsonObject["level"], 0) < Int(row["showLevel"], 1))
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
		JsonObject jsonObject2 = Info(s)["vip"] as JsonObject;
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
			string text4 = (string)s.GetType().Assembly.GetType("RelicLifecycle").GetMethod("CanGrant", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[2] { s, num5 });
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
			string text6 = (string)s.GetType().Assembly.GetType("ExtraEquipmentGrants").GetMethod("CanGrant", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[3] { s, text2, num5 });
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
			object obj = Field(s, "fashionCatalog");
			object[] parameters = new object[2] { num5, null };
			if (!(bool)obj.GetType().GetMethod("TryGet", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(obj, parameters))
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

	private static void AddQuantity(Dictionary<int, long> items, int id, long count)
	{
		items.TryGetValue(id, out var value);
		items[id] = value + count;
	}

	private static string ValidateCapacity(object s, JsonArray rows, JsonArray counts)
	{
		if (!(Info(s)["bag"] is JsonObject jsonObject))
		{
			return "背包状态不可用";
		}
		Dictionary<int, long> dictionary = new Dictionary<int, long>();
		Dictionary<string, long> dictionary2 = new Dictionary<string, long>();
		for (int i = 0; i < rows.Count; i++)
		{
			JsonObject jsonObject2 = (JsonObject)rows[i];
			string text = Str(jsonObject2["sell_type"]);
			long num = (long)Int(jsonObject2["sell_count"]) * (long)Int(counts[i]);
			if (text == "item")
			{
				AddQuantity(dictionary, Int(jsonObject2["sell_subType"]), num);
			}
			else
			{
				string key = (string)Call(s, "BagKeyForType", new object[1] { text });
				dictionary2.TryGetValue(key, out var value);
				dictionary2[key] = value + num;
			}
			if (Str(jsonObject2["song_type"]) == "item")
			{
				AddQuantity(dictionary, Int(jsonObject2["song_subType"]), (long)Int(jsonObject2["song_count"]) * (long)Int(counts[i]));
			}
		}
		foreach (KeyValuePair<string, long> item in dictionary2)
		{
			string propertyName;
			if (item.Key == "equip")
			{
				propertyName = "equipBagMax";
			}
			else
			{
				propertyName = ((item.Key == "magicWeapon") ? "magicWeaponBagMax" : (item.Key + "BagMax"));
			}
			int num2 = Int(jsonObject[propertyName], (item.Key == "pet") ? 200 : 500);
			if (((jsonObject[item.Key] is JsonObject jsonObject3) ? jsonObject3.Count : 0) + item.Value > num2)
			{
				return "对应背包空间不足，请先整理背包";
			}
		}
		Dictionary<int, long> dictionary3 = new Dictionary<int, long>();
		string[] array = new string[2] { "item", "cardItem" };
		foreach (string propertyName2 in array)
		{
			if (!(jsonObject[propertyName2] is JsonObject jsonObject4))
			{
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject4)
			{
				if (item2.Value is JsonObject && Int(item2.Value["count"], 0) > 0)
				{
					AddQuantity(dictionary3, Int(item2.Value["id"]), Int(item2.Value["count"]));
				}
			}
		}
		Dictionary<int, long> dictionary4 = new Dictionary<int, long>(dictionary3);
		foreach (KeyValuePair<int, long> item3 in dictionary)
		{
			dictionary3.TryGetValue(item3.Key, out var value2);
			if (value2 + item3.Value > int.MaxValue)
			{
				return "物品数量已达上限";
			}
			dictionary3[item3.Key] = value2 + item3.Value;
		}
		int num3 = 0;
		int num4 = 0;
		int num5 = 0;
		int num6 = 0;
		foreach (KeyValuePair<int, long> item4 in dictionary3)
		{
			JsonObject jsonObject5 = Row(s, "Prop", item4.Key);
			bool flag = jsonObject5 != null && Int(jsonObject5["isConsume"], 0) == 1;
			if (flag)
			{
				num4++;
			}
			else
			{
				num3++;
			}
			if (dictionary4.ContainsKey(item4.Key))
			{
				if (flag)
				{
					num6++;
				}
				else
				{
					num5++;
				}
			}
		}
		if (num3 > Math.Max(num5, Int(jsonObject["itemBagMax"], 500)) || num4 > Math.Max(num6, Int(jsonObject["consumablesBagMax"], 500)))
		{
			return "材料或消耗品背包空间不足";
		}
		return null;
	}

	private static JsonArray Give(GameState s, JsonObject row, int count)
	{
		JsonArray jsonArray = new JsonArray();
		string text = Str(row["sell_type"]);
		int num = Int(row["sell_subType"]);
		int num2 = checked(Int(row["sell_count"]) * count);
		int num3 = ((text == "item") ? 1 : num2);
		for (int i = 0; i < num3; i++)
		{
			JsonObject jsonObject = new JsonObject
			{
				["type"] = text,
				["subType"] = num,
				["count"] = ((!(text == "item")) ? 1 : num2)
			};
			if (text == "item")
			{
				jsonObject["isConsume"] = Int(Row(s, "Prop", num)["isConsume"], 0);
			}
			if (text != "item")
			{
				jsonObject["entityId"] = "mall_" + Str(row["id"]) + "_" + Guid.NewGuid().ToString("N");
			}
			switch (text)
			{
			case "amulet":
				jsonObject = (JsonObject)s.GetType().Assembly.GetType("RelicLifecycle").GetMethod("Grant", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[2] { s, num });
				break;
			default:
				if (!(text == "petElf"))
				{
					if (text == "rune" || text == "formationFlag")
					{
						jsonObject = (JsonObject)s.GetType().Assembly.GetType("ExtraEquipmentGrants").GetMethod("Grant", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[3] { s, text, num });
						break;
					}
					Call(s, "AddGiveToBag", new object[1] { jsonObject });
					if (!(text != "item"))
					{
						break;
					}
					string propertyName = (string)Call(s, "BagKeyForType", new object[1] { text });
					if (!(Info(s)["bag"][propertyName][Str(jsonObject["entityId"])] is JsonObject jsonObject2))
					{
						throw new InvalidDataException("Delivery failed");
					}
					jsonObject["data"] = jsonObject2.DeepClone();
					foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
					{
						if (item.Key != "type" && item.Key != "subType" && item.Key != "count")
						{
							jsonObject[item.Key] = ((item.Value == null) ? null : item.Value.DeepClone());
						}
					}
					break;
				}
				goto case "pet";
			case "pet":
			case "wing":
				jsonObject = MarketplaceSpecialGrant.Grant(s, text, num);
				break;
			}
			jsonArray.Add(jsonObject);
		}
		if (Str(row["song_type"]) == "item")
		{
			JsonObject jsonObject3 = new JsonObject
			{
				["type"] = "item",
				["subType"] = Int(row["song_subType"]),
				["count"] = checked(Int(row["song_count"]) * count)
			};
			jsonObject3["isConsume"] = Int(Row(s, "Prop", Int(jsonObject3["subType"]))["isConsume"], 0);
			Call(s, "AddGiveToBag", new object[1] { jsonObject3 });
			jsonArray.Add(jsonObject3);
		}
		return jsonArray;
	}
	/// <summary>
	/// 购买方法执行函数
	/// </summary>
	/// <param name="s"></param> 路由分发
	/// <param name="ids"></param> 商品id
	/// <param name="counts"></param> 数量
	/// <param name="prices"></param> 价格
	/// <param name="batch"></param> 批量
	/// <returns></returns>

	private static JsonObject Limits(GameState s)
	{
		var today = DateTimeOffset.UtcNow.ToOffset(TimeSpan.FromHours(8)).Date;
		string day = today.ToString("yyyyMMdd",CultureInfo.InvariantCulture);
		string week = today.AddDays(-((int)today.DayOfWeek+6)%7).ToString("yyyyMMdd",CultureInfo.InvariantCulture);
		var counters = Info(s)["localMallLimits"]?.DeepClone() as JsonObject ?? new JsonObject();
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
			if ((int)Call(s, "GetMoney", new object[1] { item.Key }) < item.Value)
			{
				return Error("货币不足，本次购买未扣款");
			}
		}
		string text2 = ValidateCapacity(s, jsonArray, counts);
		if (text2 != null)
		{
			return Error(text2);
		}
		JsonObject v = (JsonObject)Info(s).DeepClone();
		JsonObject v2 = (JsonObject)User(s).DeepClone();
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
				Call(s, "SetMoney", new object[2]
				{
					text3,
					(int)Call(s, "GetMoney", new object[1] { text3 }) - num2
				});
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
					["give"] = Give(s, jsonObject2, num)
				});
			}
			Info(s)["localMallLimits"] = limits;
			foreach (JsonObject line in jsonArray2) SyncLimits(s,line);
			flag = true;
			Call(s, "Save", Array.Empty<object>());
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
			SetField(s, "info", v);
			SetField(s, "user", v2);
			if (flag)
			{
				try
				{
					Call(s, "Save", Array.Empty<object>());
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
		lock (Field(s, "stateGate"))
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
		lock (Field(s, "stateGate"))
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

	internal static JsonObject Handle(GameState s, string route, JsonObject payload)
	{
		int num;
		switch (route)
		{
		case "scene.petHandler.putOnEquip":
		case "scene.petHandler.takeOffEquip":
			if (payload != null)
			{
				num = ((Str(payload["type"]) == "petElf") ? 1 : 0);
				break;
			}
			goto default;
		default:
			num = 0;
			break;
		case "scene.petHandler.refinePetElf":
		case "scene.petHandler.advancePetElf":
		case "scene.petHandler.rebirthPetElf":
		case "scene.petHandler.freePetElf":
			num = 1;
			break;
		}
		bool flag = (byte)num != 0;
		int num2;
		switch (route)
		{
		default:
			num2 = ((route == "scene.magicWeaponHandler.uninlayRune") ? 1 : 0);
			break;
		case "scene.formationHandler.equip":
		case "scene.formationHandler.unequip":
		case "scene.magicWeaponHandler.inlayRune":
			num2 = 1;
			break;
		}
		bool flag2 = (byte)num2 != 0;
		if (!flag && !flag2)
		{
			JsonObject jsonObject = (JsonObject)Call(s, "HandleCoreBeforeFullMall", new object[2] { route, payload });
			if (route == "connector.entryHandler.entry" && Int(jsonObject["code"]) == 200 && jsonObject["info"] is JsonObject)
			{
				s.GetType().Assembly.GetType("ExtraEquipmentGrants").GetMethod("Normalize", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { s });
				ExtraEquipmentGrants.RepairBag(s);
				if (jsonObject["info"]["bag"] is JsonObject bag && s.info["bag"]?["formationFlag"] is JsonObject flags)
					bag["formationFlag"] = flags.DeepClone();
				jsonObject["info"]["formation"] = ((Info(s)["formation"] == null) ? new JsonObject() : Info(s)["formation"].DeepClone());
			}
			return jsonObject;
		}
		lock (Field(s, "stateGate"))
		{
			JsonObject v = (JsonObject)Info(s).DeepClone();
			JsonObject v2 = (JsonObject)User(s).DeepClone();
			try
			{
				JsonObject jsonObject2 = (flag2 ? ((JsonObject)s.GetType().Assembly.GetType("ExtraEquipmentGrants").GetMethod("TryHandle", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[3] { s, route, payload })) : MarketplaceSpecialGrant.TryHandlePetElf(s, route, payload));
				if (flag2 && jsonObject2 != null && Int(jsonObject2["code"]) == 200)
				{
					if (route is "scene.formationHandler.equip" or "scene.formationHandler.unequip")
					{
						var updated = GiftHandlerContract.Power(s);
						jsonObject2["power"] = updated["power"].DeepClone();
						jsonObject2["fightPower"] = updated["fightPower"].DeepClone();
					}
					Call(s, "Save", Array.Empty<object>());
				}
				return jsonObject2 ?? ((JsonObject)Call(s, "HandleCoreBeforeFullMall", new object[2] { route, payload }));
			}
			catch
			{
				SetField(s, "info", v);
				SetField(s, "user", v2);
				return Error("操作未完成，已恢复本次修改");
			}
		}
	}
}
