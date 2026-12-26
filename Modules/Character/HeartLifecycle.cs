using System;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;

internal static class HeartLifecycle
{

	private static JsonObject Info(GameState s)
	{
		return s.info;
	}

	private static JsonObject User(GameState s)
	{
		return s.user;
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

	private static JsonObject Err(string t)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = t,
			["error"] = t
		};
	}

	private static JsonObject Table(GameState s) =>
		s.Config.Game("LocalHeartRules");

	private static JsonObject Role(GameState s, int i)
	{
		JsonArray jsonArray = User(s)["records"] as JsonArray;
		int num = N(User(s)["__activeSlot"], -1);
		if (jsonArray == null || num < 0 || num >= jsonArray.Count || !(jsonArray[num] is JsonObject) || i < 0 || i > 1)
		{
			return null;
		}
		return Info(s)[(i == 0) ? "p1" : "p2"] as JsonObject;
	}

	private static JsonObject Give(string a, int v)
	{
		return new JsonObject
		{
			["type"] = "basic",
			["subType"] = a,
			["count"] = v
		};
	}

	private static bool Attr(string a)
	{
		int result;
		switch (a)
		{
		default:
			result = ((a == "reMP") ? 1 : 0);
			break;
		case "hpMax":
		case "mpMax":
		case "atk":
		case "phyDef":
		case "reHP":
			result = 1;
			break;
		}
		return (byte)result != 0;
	}

	private static bool CanAdd(JsonObject r, string a, int v)
	{
		return Attr(a) && v > 0 && N(r[a], -1) >= 0 && (long)N(r[a]) + (long)v <= 2000000000;
	}

	private static void Add(JsonObject r, string a, int v)
	{
		checked
		{
			r[a] = N(r[a]) + v;
			if (a == "hpMax")
			{
				r["hp"] = Math.Min(N(r["hpMax"]), N(r["hp"]) + v);
			}
			if (a == "mpMax")
			{
				r["mp"] = Math.Min(N(r["mpMax"]), N(r["mp"]) + v);
			}
		}
	}

	private static void Save(GameState s, JsonObject r, int i)
	{
		if (i == 0)
		{
			s.SaveActiveRoleLoadout(r);
		}
		s.Save();
	}

	internal static JsonObject Upgrade(GameState s, JsonObject p)
	{
		int num = N(p["index"]);
		int num2 = N(p["heartId"], -1);
		JsonObject jsonObject = Role(s, num);
		if (jsonObject == null)
		{
			return Err("请先选择有效角色");
		}
		JsonObject jsonObject2 = Table(s);
		if (!(jsonObject2["hearts"]?[num2.ToString()] is JsonObject jsonObject3))
		{
			return Err("心法不存在");
		}
		JsonObject jsonObject4 = (jsonObject["heart"] as JsonObject) ?? new JsonObject();
		int num3 = N(jsonObject4[num2.ToString()]);
		if (num3 < 0 || num3 >= N(jsonObject3["maxLevel"]))
		{
			return Err("心法已达到上限，未扣除灵魂");
		}
		if (!(jsonObject2["levels"]?[num2 + "_" + (num3 + 1)] is JsonObject jsonObject5))
		{
			return Err("心法等级配置缺失");
		}
		if (N(jsonObject["level"]) < N(jsonObject5["roleLev"]))
		{
			return Err("角色等级不足");
		}
		int num4 = N(jsonObject5["consume_count"], -1);
		int num5 = s.Wallet.Get("spirit");
		int v = N(jsonObject5["attributeV"]);
		string a = S(jsonObject3["attributeT"]);
		if (S(jsonObject5["consume_type"]) != "coin" || S(jsonObject5["consume_subType"]) != "spirit" || num4 < 0 || !CanAdd(jsonObject, a, v))
		{
			return Err("心法配置或属性异常，未修改数据");
		}
		if (num5 < num4)
		{
			return Err("灵魂不足，需要" + num4);
		}
		s.Wallet.Set("spirit", num5 - num4);
		if (jsonObject["heart"] == null)
		{
			jsonObject["heart"] = jsonObject4;
		}
		jsonObject4[num2.ToString()] = num3 + 1;
		Add(jsonObject, a, v);
		Save(s, jsonObject, num);
		JsonObject jsonObject6 = new JsonObject();
		jsonObject6["code"] = 200;
		jsonObject6["index"] = num;
		jsonObject6["heartId"] = num2;
		jsonObject6["level"] = num3 + 1;
		jsonObject6["heart"] = jsonObject4.DeepClone();
		jsonObject6["consume"] = new JsonArray(new JsonObject
		{
			["type"] = "coin",
			["subType"] = "spirit",
			["count"] = num4
		});
		jsonObject6["give"] = new JsonArray(Give(a, v));
		return jsonObject6;
	}

	internal static JsonObject Medical(GameState s, JsonObject p)
	{
		int num = N(p["index"]);
		int num2 = N(p["medicalId"], -1);
		JsonObject jsonObject = Role(s, num);
		if (jsonObject == null)
		{
			return Err("请先选择有效角色");
		}
		JsonObject jsonObject2 = Table(s);
		if (!(jsonObject2["medical"]?[num2.ToString()] is JsonObject jsonObject3))
		{
			return Err("丹药不存在");
		}
		int num3 = N(jsonObject3["heartId"]);
		int num4 = N(jsonObject3["heartLev"]);
		if (N(jsonObject["heart"]?[num3.ToString()]) < num4)
		{
			return Err("请先将对应心法提升至" + num4 + "级");
		}
		JsonObject jsonObject4 = (jsonObject["medical"] as JsonObject) ?? new JsonObject();
		int num5 = N(jsonObject4[num2.ToString()]);
		int num6 = N(jsonObject3["numMax"]);
		if (num5 < 0 || num5 >= num6)
		{
			return Err("该丹药已达到服用上限");
		}
		if (s.Inventory.Count(num2) < 1)
		{
			return Err("背包中没有该丹药");
		}
		string a = S(jsonObject3["attributeT1"]);
		int v = N(jsonObject3["attributeV1"]);
		if (!CanAdd(jsonObject, a, v))
		{
			return Err("丹药配置或属性异常，未修改数据");
		}
		s.Inventory.Consume(num2, 1);
		if (jsonObject["medical"] == null)
		{
			jsonObject["medical"] = jsonObject4;
		}
		jsonObject4[num2.ToString()] = num5 + 1;
		Add(jsonObject, a, v);
		Save(s, jsonObject, num);
		JsonObject jsonObject5 = new JsonObject();
		jsonObject5["code"] = 200;
		jsonObject5["index"] = num;
		jsonObject5["medicalId"] = num2;
		jsonObject5["medical"] = jsonObject4.DeepClone();
		jsonObject5["consume"] = new JsonArray(new JsonObject
		{
			["type"] = "item",
			["subType"] = num2,
			["count"] = 1
		});
		jsonObject5["give"] = new JsonArray(Give(a, v));
		return jsonObject5;
	}

	internal static JsonObject EnterScene(GameState s, JsonObject p)
	{
		var v = s.activeCopy;
		try
		{
			JsonObject jsonObject = s.BuildSceneResponse(p);
			if (N(jsonObject["code"]) == 200)
			{
				s.activeCopy = null;
			}
			return jsonObject;
		}
		catch
		{
			s.activeCopy = v;
			throw;
		}
	}

}
