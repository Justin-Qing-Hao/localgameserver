using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class ShopPurchaseConsistency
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

	private static JsonObject Table(object s, string name)
	{
		string text = Path.Combine((string)Field(s, "featureConfigRoot"), name + ".json");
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
			Configs[text] = jsonObject;
			return jsonObject;
		}
	}

	private static JsonObject Row(object s, string table, int id)
	{
		return Table(s, table)[id.ToString(CultureInfo.InvariantCulture)] as JsonObject;
	}

	private static bool Passed(object s, int id)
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

	private static bool HasRole(object s, int role)
	{
		if (role == 0)
		{
			return true;
		}
		string[] array = new string[2] { "p1", "p2" };
		foreach (string propertyName in array)
		{
			if (Info(s)[propertyName] is JsonObject jsonObject && Int(jsonObject["charId"], 0) % 10 == role)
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

	private static string ValidateRow(object s, JsonObject row, int count, JsonNode quotedPrice)
	{
		if (row == null)
		{
			return "此商品不在当前客户端商城配置中";
		}
		if (count < 1 || count > 999)
		{
			return "购买数量必须为1至999的整数";
		}
		int num = Int(row["consume_count"]);
		int num2 = Int(row["sell_count"]);
		if (num < 0 || num2 < 1 || (long)num * (long)count > int.MaxValue || (long)num2 * (long)count > int.MaxValue)
		{
			return "商品价格或数量配置无效";
		}
		if (quotedPrice == null || Int(quotedPrice) != num)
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
		if (!HasRole(s, Int(row["roleConditions"], 0)))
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
		if (Int(row["purchaseMaxNum"]) > 0 || Int(row["dayPurchaseMaxNum"]) > 0 || Int(row["weekPurchaseMaxNum"]) > 0)
		{
			return "此限购商品尚未接入本地限购记录，暂不能购买";
		}
		string text2 = Str(row["sell_type"]);
		int num5 = Int(row["sell_subType"]);
		if (text2 != "item" && text2 != "fashion")
		{
			return "此商品类型暂未完成本地发货支持，未扣款";
		}
		JsonObject jsonObject3 = Row(s, (text2 == "item") ? "Prop" : "Fashion", num5);
		if (jsonObject3 == null)
		{
			return "商品资料缺失，暂不能购买";
		}
		if (text2 == "fashion")
		{
			if (!HasRole(s, Int(jsonObject3["roleConditions"], 0)))
			{
				return "此时装不适用于当前角色";
			}
			if (Int(jsonObject3["usefulLife"]) != Int(row["usefulLife"]))
			{
				return "时装有效期配置不一致，未扣款";
			}
			string text3 = Str(jsonObject3["part"]);
			if (text3 != "fashionWeapon" && text3 != "fashionArmor" && text3 != "fashionHelmet")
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
		string text4 = Str(row["song_type"]);
		if (text4 != "" && text4 != "null")
		{
			int num6 = Int(row["song_subType"]);
			int num7 = Int(row["song_count"]);
			if (text4 != "item" || num6 < 1 || num7 < 1 || (long)num7 * (long)count > int.MaxValue || Row(s, "Prop", num6) == null)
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
		int num = 0;
		for (int i = 0; i < rows.Count; i++)
		{
			JsonObject jsonObject2 = (JsonObject)rows[i];
			int num2 = Int(counts[i]);
			if (Str(jsonObject2["sell_type"]) == "item")
			{
				AddQuantity(dictionary, Int(jsonObject2["sell_subType"]), (long)Int(jsonObject2["sell_count"]) * (long)num2);
			}
			else
			{
				num = checked(num + Int(jsonObject2["sell_count"]) * num2);
			}
			if (Str(jsonObject2["song_type"]) == "item")
			{
				AddQuantity(dictionary, Int(jsonObject2["song_subType"]), (long)Int(jsonObject2["song_count"]) * (long)num2);
			}
		}
		JsonObject jsonObject3 = jsonObject["fashion"] as JsonObject;
		if (num > 0 && (long)(jsonObject3?.Count ?? 0) + (long)num > Int(jsonObject["fashionBagMax"], 500))
		{
			return "时装背包空间不足";
		}
		Dictionary<int, long> dictionary2 = new Dictionary<int, long>();
		if (jsonObject["item"] is JsonObject jsonObject4)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject4)
			{
				if (item.Value is JsonObject)
				{
					int id = Int(item.Value["id"]);
					int num3 = Int(item.Value["count"], 0);
					if (num3 > 0)
					{
						AddQuantity(dictionary2, id, num3);
					}
				}
			}
		}
		foreach (KeyValuePair<int, long> item2 in dictionary)
		{
			dictionary2.TryGetValue(item2.Key, out var value);
			if (value + item2.Value > int.MaxValue)
			{
				return "物品数量已达上限";
			}
			dictionary2[item2.Key] = value + item2.Value;
		}
		int num4 = 0;
		int num5 = 0;
		foreach (KeyValuePair<int, long> item3 in dictionary2)
		{
			JsonObject jsonObject5 = Row(s, "Prop", item3.Key);
			if (jsonObject5 != null && Int(jsonObject5["isConsume"], 0) == 1)
			{
				num5++;
			}
			else
			{
				num4++;
			}
		}
		if (num4 > Int(jsonObject["itemBagMax"], 500) || num5 > Int(jsonObject["consumablesBagMax"], 500))
		{
			return "材料或消耗品背包空间不足";
		}
		return null;
	}

	private static JsonArray Give(object s, JsonObject row, int count)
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
			if (text != "item")
			{
				jsonObject["entityId"] = "mall_" + Str(row["id"]) + "_" + Guid.NewGuid().ToString("N");
			}
			Call(s, "AddGiveToBag", new object[1] { jsonObject });
			jsonArray.Add(jsonObject);
		}
		if (Str(row["song_type"]) == "item")
		{
			JsonObject jsonObject2 = new JsonObject
			{
				["type"] = "item",
				["subType"] = Int(row["song_subType"]),
				["count"] = checked(Int(row["song_count"]) * count)
			};
			Call(s, "AddGiveToBag", new object[1] { jsonObject2 });
			jsonArray.Add(jsonObject2);
		}
		return jsonArray;
	}

	internal static JsonObject BuyTimeShop(GameState s, JsonObject request, JsonObject row, DateTime now)
	{
		bool Active(string key, bool start)
		{
			string text = Str(row[key]);
			return text == "-1" || (DateTime.TryParseExact(text, "yyyy/M/d-H:mm:ss", System.Globalization.CultureInfo.InvariantCulture,
				System.Globalization.DateTimeStyles.None, out var limit) && (start ? now >= limit : now <= limit));
		}
		if (!Active("shelfTime", true) || !Active("underTime", false))
			return Error("该商品不在出售时间内");
		string key = Str(row["id"]);
		int count = request.ContainsKey("count") ? Int(request["count"], -1) : 1;
		int price = Int(row["consume_count"]), units = Int(row["sell_count"]), id = Int(row["sell_subType"]);
		string type = Str(row["sell_type"]);
		if (count < 1 || count > 999 || price < 1 || units < 1 || (long)price*count > int.MaxValue ||
			(long)units*count > int.MaxValue || Str(row["consume_type"]) != "coin" || Str(row["consume_subType"]) != "ticket")
			return Error("时光商店购买数量或价格无效");
		var info = s.info;
		if (info["bag"] is not JsonObject bag || Int(info["p1"]?["level"]) < Int(row["showLevel"],1))
			return Error("请先进入满足等级要求的存档");
		int bought = Int(info["shop"]?[key]?["buyCount"],0), limit = Int(row["purchaseMaxNum"],-1);
		if ((long)bought+count > int.MaxValue || (limit > 0 && (long)bought+count > limit))
			return Error("已达到该商品的限购数量");
		int cost = price * count, balance = s.GetMoney("ticket");
		if (balance < cost) return Error("点券不足");
		if (type == "item")
		{
			if (Row(s,"Prop",id)==null) return Error("缺少物品配置");
			string error = ValidateCapacity(s, new JsonArray(row.DeepClone()), new JsonArray(JsonValue.Create(count)));
			if (error != null) return Error(error);
		}
		else if (type == "equipment" || type == "feather")
		{
			string slot = type == "equipment" ? "equip" : "feather";
			if (((bag[slot] as JsonObject)?.Count ?? 0) + (long)units*count > Int(bag[slot+"BagMax"],slot=="equip"?500:24))
				return Error("背包空间不足");
		}
		else return Error("不支持该商品类型");
		var before = info.DeepClone();
		var user = s.user.DeepClone();
		try
		{
			var give = Give(s,row,count);
			s.SetMoney("ticket",balance-cost);
			info["shop"] ??= new JsonObject();
			var record = new JsonObject { ["buyCount"] = bought+count };
			info["shop"][key] = record;
			s.Save();
			return new JsonObject {
				["code"]=200, ["shop"]=new JsonObject { [key]=record.DeepClone() },
				["consume"]=new JsonArray(new JsonObject { ["type"]="coin", ["subType"]="ticket", ["count"]=cost }),
				["give"]=give
			};
		}
		catch
		{
			SetField(s,"info",before);
			SetField(s,"user",user);
			return Error("时光商店购买失败，已回滚");
		}
	}

	private static JsonObject Execute(object s, JsonArray ids, JsonArray counts, JsonArray prices, bool batch)
	{
		JsonArray jsonArray = new JsonArray();
		Dictionary<string, long> dictionary = new Dictionary<string, long>();
		for (int i = 0; i < ids.Count; i++)
		{
			int id = Int(ids[i]);
			JsonObject jsonObject = FullMallContract.Table(s, "Mall")[id.ToString()] as JsonObject;
			string text = ValidateRow(s, jsonObject, Int(counts[i]), prices[i]);
			if (text != null)
			{
				return Error(text);
			}
			if (batch && Str(jsonObject["sell_type"]) != "fashion")
			{
				return Error("批量时装购买只接受时装商品");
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
		return FullMallContract.Buy(s, p);
	}

	internal static JsonObject Batch(GameState s, JsonObject p)
	{
		return FullMallContract.Batch(s, p);
	}

	internal static JsonObject BuyBeforeFullMall(object P_0, JsonObject P_1)
	{
		if (P_1 == null)
		{
			return Error("购买请求无效");
		}
		lock (Field(P_0, "stateGate"))
		{
			try
			{
				return Execute(P_0, new JsonArray(new JsonNode[1] { Int(P_1["shopId"]) }), new JsonArray(new JsonNode[1] { Int(P_1["count"]) }), new JsonArray((P_1["money"] == null) ? null : P_1["money"].DeepClone()), batch: false);
			}
			catch
			{
				return Error("商城配置加载失败，本次购买未扣款");
			}
		}
	}

	internal static JsonObject BatchBeforeFullMall(object P_0, JsonObject P_1)
	{
		JsonArray jsonArray = ((P_1 == null) ? null : (P_1["shopIds"] as JsonArray));
		JsonArray jsonArray2 = ((P_1 == null) ? null : (P_1["money"] as JsonArray));
		if (jsonArray == null || jsonArray.Count < 1 || jsonArray.Count > 999 || jsonArray2 == null || jsonArray.Count != jsonArray2.Count)
		{
			return Error("批量购买数据无效");
		}
		lock (Field(P_0, "stateGate"))
		{
			try
			{
				JsonArray jsonArray3 = new JsonArray();
				for (int i = 0; i < jsonArray.Count; i++)
				{
					jsonArray3.Add(1);
				}
				return Execute(P_0, jsonArray, jsonArray3, jsonArray2, batch: true);
			}
			catch
			{
				return Error("商城配置加载失败，本次购买未扣款");
			}
		}
	}
}
