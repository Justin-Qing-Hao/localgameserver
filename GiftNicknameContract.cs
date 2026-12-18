using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class GiftNicknameContract
{

	private const BindingFlags F = BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic;

	private static object Field(object s, string name)
	{
		return s.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string name, object value)
	{
		s.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).SetValue(s, value);
	}

	private static object Call(object s, string name, object[] args)
	{
		return s.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, args);
	}

	private static JsonObject Info(object s)
	{
		return (JsonObject)Field(s, "info");
	}

	private static JsonObject User(object s)
	{
		return (JsonObject)Field(s, "user");
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int fallback = -1)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && decimal.Truncate(result) == result) ? ((int)result) : fallback;
	}

	private static JsonObject Error(string message)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = message,
			["msg"] = message
		};
	}

	// 幻兵/幻饰/幻衣礼盒：按职业发放对应时装
	private static JsonObject ActiveRecord(object s)
	{
		JsonArray jsonArray = User(s)["records"] as JsonArray;
		int num = N(User(s)["__activeSlot"]);
		if (num < 0 || num >= 16 || jsonArray == null || num >= jsonArray.Count)
		{
			return null;
		}
		return (jsonArray[num] is JsonObject jsonObject && N(jsonObject["status"], 0) != 0 && Info(s)["p1"] is JsonObject) ? jsonObject : null;
	}

	private static JsonObject ExecuteGift(object s, JsonObject p)
	{
		if (p == null)
		{
			return Error("使用请求无效");
		}
		int num = N(p["id"] ?? p["itemId"], 0);
		if (ActiveRecord(s) == null)
		{
			return Error("请先进入有效存档");
		}
		JsonNode n = p["count"] ?? p["num"];
		int num2 = (p.ContainsKey("index") ? N(p["index"]) : 0);
		int num3 = ((!p.ContainsKey("count") && !p.ContainsKey("num")) ? 1 : N(n));
		// PropItem omits the quantity and UseItemCmd serializes it as zero.
		if (num is 101037001 or 101000020 or 101000029 or 101038003 && S(p["count"]) == "0" && !p.ContainsKey("num")) num3 = 1;
		if (num2 < 0 || num2 > 1)
		{
			return Error("角色选择无效");
		}
		if (!(Info(s)[(num2 == 0) ? "p1" : "p2"] is JsonObject jsonObject))
		{
			return Error("所选角色不存在");
		}
		if (num3 < 1 || num3 > 999)
		{
			return Error("使用数量必须为1至999的整数");
		}
		JsonObject jsonObject2 = Info(s)["bag"] as JsonObject;
		JsonObject jsonObject3 = ((jsonObject2 == null) ? null : (jsonObject2["item"] as JsonObject));
		if (jsonObject3 == null)
		{
			return Error("背包状态不可用");
		}
		string text = S(p["entityId"]);
		if (text != "")
		{
			if (!(jsonObject3[text] is JsonObject jsonObject4) || (num > 0 && num != N(jsonObject4["id"])) || N(jsonObject4["count"], 0) < num3)
			{
				return Error("背包中没有对应数量的道具");
			}
			if (num <= 0)
			{
				num = N(jsonObject4["id"]);
			}
		}
		JsonObject jsonObject5 = ((GameState)s).FeatureTable("Prop");
		if (!(jsonObject5[num.ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject6) || S(jsonObject6["type"]) != "item")
		{
			return Error("道具资料不存在，未扣物");
		}
		if (num is 101000020 or 101000029 or 101038003)
		{
			var game = (GameState)s;
			string currency = num == 101000029 ? "lingyu" : "trialStone";
			int amount = num3 * (num == 101038003 ? 10000 : 1);
			if (game.GetMoney(currency) > int.MaxValue-amount) return Error("试炼货币已达上限");
			jsonObject6 = jsonObject6.DeepClone().AsObject();
			jsonObject6["isUse"] = 1;
			jsonObject6["isBatch"] = 1;
			jsonObject6["attributeT1"] = "coin";
			jsonObject6["attributeT2"] = "direct";
			jsonObject6["attributeV1"] = currency;
			jsonObject6["attributeV2"] = (amount/num3).ToString();
		}
		// ManEntity applies the timed buff on success. isUse only controls bag use.
		if (N(jsonObject6["propType"]) == 1009 && N(jsonObject6["isBattle"]) == 1 &&
			S(jsonObject6["attributeT1"]) == "buffId" && N(jsonObject6["attributeV1"]) > 0)
		{
			var game = (GameState)s;
			if (num3 != 1 || game.GetBagItemCount(num) < 1) return Error("每次需使用一瓶回元露");
			game.ConsumeBagItem(num,1);
			game.Save();
			return new JsonObject {
				["code"]=200,
				["consume"]=new JsonArray(new JsonObject { ["type"]="item", ["subType"]=num, ["count"]=1 }),
				["give"]=new JsonArray()
			};
		}
		if (N(jsonObject6["isUse"], 0) != 1)
		{
			return Error("此道具不能直接使用");
		}
		DiagnosticLog.Write($"[use] id={num} count={num3} type={S(jsonObject6["type"])} t1={S(jsonObject6["attributeT1"])} t2={S(jsonObject6["attributeT2"])}");
		if (num3 > 1 && S(jsonObject6["attributeT2"]) != "userChoose" && N(jsonObject6["isBatch"],0) != 1)
			return Error("此礼包不支持批量使用");
		int num4 = N(jsonObject6["userLevel"]);
		int num5 = N(jsonObject6["roleConditions"]);
		if (num4 < 1 || num5 < 0 || num5 > 8)
		{
			return Error("礼包角色或等级配置无效，未扣物");
		}
		if (N(jsonObject["level"], 0) < num4)
		{
			return Error("角色等级不足，未使用礼包");
		}
		if (num5 != 0 && N(jsonObject["charId"], 0) % 10 != num5)
		{
			return Error("此礼包不适用于所选角色");
		}
		return ((GameState)s).OpenConsumable(p,jsonObject6,jsonObject,num,num3,num2);
	}

	internal static JsonObject Use(object s, JsonObject p)
	{
		lock (Field(s, "stateGate"))
		{
			int item = N(p?["id"] ?? p?["itemId"], 0);
			if (item is >= 101707001 and <= 101711004 || S(p?["targetType"]) == "pet")
				return ((GameState)s).UsePetSupply(p, item);
			return ExecuteGift(s, p);
		}
	}

	private static JsonObject Rename(object s, JsonObject p)
	{
		if (p == null)
		{
			return Error("改名请求无效");
		}
		int num = N(p["index"]);
		int num2 = N(User(s)["__activeSlot"]);
		JsonObject jsonObject = ActiveRecord(s);
		if (num < 0 || num >= 16 || num != num2 || jsonObject == null || !(p["recordId"] is JsonValue) || !((JsonValue)p["recordId"]).TryGetValue<string>(out string value) || string.IsNullOrEmpty(value) || value != S(jsonObject["_id"]))
		{
			return Error("存档标识不匹配，请重新进入存档");
		}
		if (!(p["name"] is JsonValue) || !((JsonValue)p["name"]).TryGetValue<string>(out string value2) || value2 == null)
		{
			return Error("昵称必须是文本");
		}
		string text = value2;
		foreach (char c in text)
		{
			if (char.IsControl(c))
			{
				return Error("昵称不能包含控制字符");
			}
		}
		value2 = value2.Trim();
		if (value2.Length < 1 || value2.Length > 12)
		{
			return Error("昵称请输入1至12个字符");
		}
		JsonObject value3 = (JsonObject)Info(s).DeepClone();
		JsonObject value4 = (JsonObject)User(s).DeepClone();
		bool flag = false;
		try
		{
			Info(s)["name"] = value2;
			User(s)["name"] = value2;
			string[] array = new string[2] { "p1", "p2" };
			foreach (string propertyName in array)
			{
				JsonObject jsonObject2 = Info(s)[propertyName] as JsonObject;
				JsonObject jsonObject3 = jsonObject[propertyName] as JsonObject;
				if (jsonObject2 != null)
				{
					jsonObject2["name"] = value2;
				}
				if (jsonObject3 != null)
				{
					jsonObject3["name"] = value2;
				}
			}
			flag = true;
			Call(s, "Save", Array.Empty<object>());
			return new JsonObject
			{
				["code"] = 200,
				["name"] = value2,
				["index"] = num,
				["recordId"] = value
			};
		}
		catch
		{
			Set(s, "info", value3);
			Set(s, "user", value4);
			if (flag)
			{
				try
				{
					Call(s, "Save", Array.Empty<object>());
				}
				catch
				{
					return Error("昵称保存和回滚写入失败，请检查存档备份");
				}
			}
			return Error("昵称保存失败，已恢复原昵称");
		}
	}

	internal static JsonObject Route(object s, string route, JsonObject p)
	{
		if (route != "scene.recordHandler.renameLocalRecord")
		{
			return null;
		}
		lock (Field(s, "stateGate"))
		{
			try
			{
				return Rename(s, p);
			}
			catch
			{
				return Error("昵称保存请求异常，未修改昵称");
			}
		}
	}
}
