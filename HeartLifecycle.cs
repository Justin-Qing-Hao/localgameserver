using System;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class HeartLifecycle
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static void Set(object s, string n, object v)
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

	private static JsonObject Table(object s)
	{
		string fullPath = Path.GetFullPath(Path.Combine(Path.GetDirectoryName((string)Field(s, "path")), "..", "..", "config", "game-config", "LocalHeartRules.json"));
		return (JsonObject)JsonNode.Parse(File.ReadAllText(fullPath));
	}

	private static JsonObject Role(object s, int i)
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

	private static void Save(object s, JsonObject r, int i)
	{
		if (i == 0)
		{
			Call(s, "SaveActiveRoleLoadout", new object[1] { r });
		}
		Call(s, "Save", Array.Empty<object>());
	}

	internal static JsonObject Upgrade(object s, JsonObject p)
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
		int num5 = (int)Call(s, "GetMoney", new object[1] { "spirit" });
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
		Call(s, "SetMoney", new object[2]
		{
			"spirit",
			num5 - num4
		});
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

	internal static JsonObject Medical(object s, JsonObject p)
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
		if ((int)Call(s, "GetBagItemCount", new object[1] { num2 }) < 1)
		{
			return Err("背包中没有该丹药");
		}
		string a = S(jsonObject3["attributeT1"]);
		int v = N(jsonObject3["attributeV1"]);
		if (!CanAdd(jsonObject, a, v))
		{
			return Err("丹药配置或属性异常，未修改数据");
		}
		Call(s, "ConsumeBagItem", new object[2] { num2, 1 });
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

	internal static JsonObject EnterScene(object s, JsonObject p)
	{
		object v = Field(s, "activeCopy");
		try
		{
			JsonObject jsonObject = (JsonObject)Call(s, "EnterSceneBeforeHeartFix", new object[1] { p });
			if (N(jsonObject["code"]) == 200)
			{
				Set(s, "activeCopy", null);
			}
			return jsonObject;
		}
		catch
		{
			Set(s, "activeCopy", v);
			throw;
		}
	}

	internal static JsonObject Route(object s, string route, JsonObject p)
	{
		if (route != "scene.copyHandler.abandonSingleCopy")
		{
			return null;
		}
		if (Role(s, 0) == null)
		{
			return Err("请先进入存档");
		}
		if (!(Field(s, "activeCopy") is JsonObject jsonObject))
		{
			return new JsonObject
			{
				["code"] = 200,
				["abandoned"] = false
			};
		}
		if (N(p["mid"], -1) != N(jsonObject["mid"], -2) || N(p["rnd"], int.MinValue) != (N(jsonObject["serverRnd"]) ^ N(jsonObject["rnd"])))
		{
			return Err("退出关卡标识不匹配，请返回地图后重试");
		}
		Set(s, "activeCopy", null);
		return new JsonObject
		{
			["code"] = 200,
			["abandoned"] = true
		};
	}
}
