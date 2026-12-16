using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json.Nodes;

internal static class EquipmentSales
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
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

	private static int N(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : d;
	}

	private static string S(JsonNode n)
	{
		return n?.ToString() ?? "";
	}

	private static bool On(JsonNode n)
	{
		return n != null && S(n) != "0" && S(n) != "false" && S(n) != "";
	}

	private static JsonObject Err(string t)
	{
		return new JsonObject
		{
			["code"] = 500,
			["error"] = t,
			["msg"] = t
		};
	}

	private static JsonObject Table(object s, string n)
	{
		string path = (string)Field(s, "path");
		return (JsonObject)JsonNode.Parse(File.ReadAllText(Path.GetFullPath(Path.Combine(Path.GetDirectoryName(path), "..", "..", "config", "game-config", n + ".json"))));
	}

	private static JsonObject Record(object s)
	{
		JsonArray jsonArray = User(s)["records"] as JsonArray;
		int num = N(User(s)["__activeSlot"], -1);
		return (jsonArray != null && num >= 0 && num < jsonArray.Count) ? (jsonArray[num] as JsonObject) : null;
	}

	private static bool Refers(JsonNode n, string id)
	{
		if (n is JsonObject jsonObject)
		{
			if (S(jsonObject["entityId"]) == id)
			{
				return true;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (item.Key == id || Refers(item.Value, id))
				{
					return true;
				}
			}
		}
		else if (n is JsonArray jsonArray)
		{
			foreach (JsonNode item2 in jsonArray)
			{
				if (Refers(item2, id))
				{
					return true;
				}
			}
		}
		else if (n != null && S(n) == id)
		{
			return true;
		}
		return false;
	}

	private static bool Protected(object s, JsonObject item, string id)
	{
		if (On(item["lock"]) || On(item["locked"]) || On(item["isLocked"]) || On(item["equipped"]) || On(item["isEquipped"]))
		{
			return true;
		}
		if ((item["canSell"] != null && !On(item["canSell"])) || (item["isSell"] != null && !On(item["isSell"])) || On(item["noSell"]))
		{
			return true;
		}
		if (item["extract"] is JsonObject jsonObject && (N(jsonObject["level"]) > 0 || N(jsonObject["exp"]) > 0))
		{
			return true;
		}
		JsonObject jsonObject2 = Info(s);
		return Refers(jsonObject2["p1"]?["equipments"], id) || Refers(jsonObject2["p2"]?["equipments"], id) || Refers(jsonObject2["roleLoadouts"], id) || Refers(jsonObject2["pet"], id);
	}

	private static JsonObject Find(JsonObject bag, string id, out string key)
	{
		key = null;
		JsonObject jsonObject = null;
		foreach (KeyValuePair<string, JsonNode> item in bag)
		{
			if (item.Value is JsonObject jsonObject2 && (S(jsonObject2["entityId"]) == id || (S(jsonObject2["entityId"]) == "" && item.Key == id)))
			{
				if (jsonObject != null)
				{
					return null;
				}
				jsonObject = jsonObject2;
				key = item.Key;
			}
		}
		return jsonObject;
	}

	private static HashSet<string> Visible(object s)
	{
		HashSet<string> hashSet = new HashSet<string>(StringComparer.Ordinal);
		JsonObject jsonObject = (JsonObject)Call(s, "BuildClientEquipmentBag", new object[1] { 0 });
		if (jsonObject["items"] is JsonArray jsonArray)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (item is JsonObject jsonObject2)
				{
					hashSet.Add(S(jsonObject2["entityId"]));
				}
			}
		}
		return hashSet;
	}

	private static int Quality(JsonObject c)
	{
		int num = N(c["quality"], -1);
		if (num < 0)
		{
			return -1;
		}
		while (num >= 10)
		{
			num /= 10;
		}
		return num;
	}

	private static int Price(JsonObject c, decimal discount)
	{
		if (!decimal.TryParse(S(c?["price"]), NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || result <= 0m || discount <= 0m || discount > 1m)
		{
			return -1;
		}
		decimal num = result * discount;
		if (num < 1m || num > 2000000000m || decimal.Truncate(num) != num)
		{
			return -1;
		}
		return (int)num;
	}

	private static bool ConfigProtected(JsonObject c)
	{
		return c == null || (c["canSell"] != null && !On(c["canSell"])) || (c["isSell"] != null && !On(c["isSell"])) || On(c["noSell"]);
	}

	private static JsonObject Entry(object s, JsonObject item, string key, JsonObject cfg, decimal discount, HashSet<string> visible, int sellLevel)
	{
		string text = S(item["entityId"]);
		if (text == "")
		{
			text = key;
		}
		JsonObject c = cfg[N(item["id"], -1).ToString()] as JsonObject;
		if (S(item["type"]) != "equipment" || N(item["count"], 1) != 1 || ConfigProtected(c) || N(item["level"]) >= sellLevel || Protected(s, item, text) || !visible.Contains(text))
		{
			return null;
		}
		int num = Price(c, discount);
		int num2 = Quality(c);
		if (num < 0 || num2 < 0 || num2 > 9)
		{
			return null;
		}
		return new JsonObject
		{
			["id"] = text,
			["key"] = key,
			["type"] = "equipment",
			["count"] = 1,
			["spirit"] = num,
			["quality"] = num2,
			["state"] = item.ToJsonString()
		};
	}

	private static JsonObject Coin(int n)
	{
		return new JsonObject
		{
			["type"] = "coin",
			["subType"] = "spirit",
			["count"] = n
		};
	}

	private static string Token(object s, JsonArray selected, JsonArray qualities, int balance, int index)
	{
		string s2 = S(Record(s)?["__dataId"]) + "|" + S(User(s)["__activeSlot"]) + "|" + index + "|" + S(Info(s)["p1"]?["charId"]) + "|" + balance + "|" + qualities.ToJsonString() + "|" + selected.ToJsonString();
		return Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(s2)));
	}

	internal static JsonObject Sell(object s, JsonObject p)
	{
		string text = S(p["mode"]);
		string text2 = S(p["id"]);
		if (text2 == "")
		{
			text2 = S(p["entityId"]);
		}
		string text3 = S(p["type"]);
		if (text != "" && text != "preview" && text != "commit")
		{
			return Err("未知出售操作");
		}
		if (!(Info(s)["bag"]?["equip"] is JsonObject jsonObject) || Record(s) == null)
		{
			return Err("请先进入存档");
		}
		if (text == "" && text3 != "equipment" && text3 != "")
		{
			if (Find(jsonObject, text2, out var _) != null)
			{
				return Err("装备出售类型不匹配");
			}
			return (JsonObject)Call(s, "SellItemLegacy", new object[1] { p });
		}
		if (Field(s, "activeCopy") is JsonObject)
		{
			return Err("请返回地图或主城后出售装备");
		}
		HashSet<string> hashSet = new HashSet<string>(StringComparer.Ordinal);
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			if (item.Value is JsonObject jsonObject2)
			{
				string text4 = S(jsonObject2["entityId"]);
				if (text4 == "")
				{
					text4 = item.Key;
				}
				if (!hashSet.Add(text4))
				{
					return Err("背包装备编号重复，未出售任何装备，请先修复背包数据");
				}
			}
		}
		int num = (p.ContainsKey("index") ? N(p["index"], -1) : 0);
		if (num < 0 || num > 1 || !(Info(s)[(num == 0) ? "p1" : "p2"] is JsonObject))
		{
			return Err("角色不存在");
		}
		JsonObject jsonObject3 = Table(s, "Equipment");
		JsonObject jsonObject4 = Table(s, "Common")["1"] as JsonObject;
		if (!decimal.TryParse(S(jsonObject4?["sellDiscount"]), NumberStyles.Float, CultureInfo.InvariantCulture, out var result))
		{
			return Err("出售价格配置缺失");
		}
		int num2 = N(jsonObject4?["equLevelSell"], -1);
		if (num2 <= 0)
		{
			return Err("强化装备出售限制配置缺失");
		}
		HashSet<string> visible = Visible(s);
		JsonArray jsonArray = new JsonArray();
		JsonArray jsonArray2 = new JsonArray();
		JsonObject jsonObject5 = new JsonObject();
		int num3 = 0;
		if (text == "")
		{
			if (text2 == "" || ((!p.ContainsKey("count")) ? 1 : N(p["count"], -1)) != 1)
			{
				return Err("装备出售数量必须为1");
			}
			JsonObject jsonObject6 = Find(jsonObject, text2, out var key2);
			if (jsonObject6 == null)
			{
				return Err("装备不存在或已出售，请刷新背包");
			}
			JsonObject jsonObject7 = Entry(s, jsonObject6, key2, jsonObject3, result, visible, num2);
			if (jsonObject7 == null)
			{
				return Err("该装备已穿戴、锁定、淬炼或不可出售");
			}
			jsonArray.Add(jsonObject7);
		}
		else
		{
			if (!(p["qualities"] is JsonArray { Count: not 0, Count: <=10 } jsonArray3))
			{
				return Err("请先选择装备品质");
			}
			SortedSet<int> sortedSet = new SortedSet<int>();
			foreach (JsonNode item2 in jsonArray3)
			{
				int num4 = N(item2, -1);
				if (num4 < 0 || num4 > 9)
				{
					return Err("装备品质无效");
				}
				sortedSet.Add(num4);
			}
			foreach (int item3 in sortedSet)
			{
				jsonArray2.Add(item3);
			}
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item4 in jsonObject)
			{
				list.Add(item4.Key);
			}
			list.Sort(StringComparer.Ordinal);
			foreach (string item5 in list)
			{
				if (jsonObject[item5] is JsonObject jsonObject8 && jsonObject3[N(jsonObject8["id"], -1).ToString()] is JsonObject c && sortedSet.Contains(Quality(c)))
				{
					JsonObject jsonObject9 = Entry(s, jsonObject8, item5, jsonObject3, result, visible, num2);
					if (jsonObject9 == null)
					{
						num3++;
						continue;
					}
					jsonArray.Add(jsonObject9);
					string propertyName = S(jsonObject9["quality"]);
					jsonObject5[propertyName] = N(jsonObject5[propertyName]) + 1;
				}
			}
		}
		long num5 = 0L;
		foreach (JsonNode item6 in jsonArray)
		{
			num5 += N(item6["spirit"]);
		}
		int num6 = (int)Call(s, "GetMoney", new object[1] { "spirit" });
		if (num5 > 2000000000 || num6 < 0 || num6 + num5 > 2000000000)
		{
			return Err("出售后灵魂超出上限，未出售装备");
		}
		string text5 = Token(s, jsonArray, jsonArray2, num6, num);
		if (text == "preview")
		{
			return new JsonObject
			{
				["code"] = 200,
				["token"] = text5,
				["count"] = jsonArray.Count,
				["spirit"] = (int)num5,
				["qualityCounts"] = jsonObject5,
				["skipped"] = num3
			};
		}
		if (jsonArray.Count == 0)
		{
			return Err("没有符合条件的可出售装备");
		}
		if (text == "commit" && (S(p["token"]) == "" || S(p["token"]) != text5))
		{
			return Err("背包或存档已变化，请重新预览后出售");
		}
		JsonArray jsonArray4 = new JsonArray();
		foreach (JsonNode item7 in jsonArray)
		{
			if (!jsonObject.Remove(S(item7["key"])))
			{
				throw new InvalidOperationException("Equipment changed during sale");
			}
			jsonArray4.Add(new JsonObject
			{
				["id"] = S(item7["id"]),
				["type"] = "equipment",
				["count"] = 1
			});
		}
		Call(s, "SetMoney", new object[2]
		{
			"spirit",
			num6 + (int)num5
		});
		Call(s, "Save", Array.Empty<object>());
		JsonObject jsonObject10 = new JsonObject();
		jsonObject10["code"] = 200;
		jsonObject10["sales"] = jsonArray4;
		jsonObject10["count"] = jsonArray.Count;
		jsonObject10["spirit"] = (int)num5;
		jsonObject10["give"] = new JsonArray(Coin((int)num5));
		JsonObject jsonObject11 = jsonObject10;
		if (text == "")
		{
			jsonObject11["id"] = text2;
			jsonObject11["type"] = "equipment";
			jsonObject11["count"] = 1;
		}
		return jsonObject11;
	}
}
