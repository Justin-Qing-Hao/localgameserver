using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class RelicLifecycle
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

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static int N(JsonNode n, int d = 0)
	{
		int result;
		return int.TryParse(S(n), out result) ? result : d;
	}

	private static double D(JsonNode n)
	{
		double result;
		return double.TryParse(S(n), NumberStyles.Float, CultureInfo.InvariantCulture, out result) ? result : 0.0;
	}

	private static JsonObject Obj(JsonNode n)
	{
		return n as JsonObject;
	}

	private static JsonObject Ensure(JsonObject o, string k)
	{
		JsonObject jsonObject = Obj(o[k]);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(o[k] = new JsonObject());
		}
		return jsonObject;
	}

	private static JsonObject Error(string m)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = m,
			["error"] = m
		};
	}

	private static JsonObject Table(object s, string n)
	{
		string path = (string)Field(s, "featureConfigRoot");
		string text = Path.Combine(path, n + ".json");
		if (!File.Exists(text) && File.Exists(Path.Combine(path, "game-config", n + ".json")))
		{
			text = Path.Combine(path, "game-config", n + ".json");
		}
		return JsonNode.Parse((string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text })).AsObject();
	}

	private static bool Active(object s)
	{
		return Obj(Info(s)["p1"]) != null && s.GetType().Assembly.GetType("StoryPrototype").GetMethod("ActiveRecord", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { s }) != null;
	}

	private static JsonObject Row(object s, int id)
	{
		return Obj(Table(s, "Magicweapon")[id.ToString()]);
	}

	private static int[] Range(JsonNode n)
	{
		string[] array = S(n).Split(';');
		if (array.Length != 2)
		{
			throw new InvalidDataException("Invalid relic range");
		}
		return new int[2]
		{
			int.Parse(array[0]),
			int.Parse(array[1])
		};
	}

	private static int Roll(JsonNode n)
	{
		int[] array = Range(n);
		return Random.Shared.Next(array[0], array[1] + 1);
	}

	internal static void Refresh(GameState game,JsonObject item)
	{
		if(item!=null && Row(game,N(item["id"])) is JsonObject cfg) Stats(item,cfg);
	}

	private static void Stats(JsonObject item, JsonObject cfg)
	{
		int num = N(item["level"]);
		int num2 = N(item["growthRate"]);
		int[] array = Range(cfg["growthRate"]);
		if (num2 < array[0] || num2 > array[1])
		{
			item["growthRate"] = (num2 = Math.Clamp(num2, array[0], array[1]));
		}
		string[] array2 = new string[12]
		{
			"hpMax", "mpMax", "atk", "phyDef", "reHP", "reMP", "hit", "dodge", "critical", "toughness",
			"lucky", "guardian"
		};
		var wishes = S(item["fiveElements"]).Split(',');
		foreach (string text in array2)
		{
			double value = D(cfg[text]) + (double)((num - 1) * num2) * D(cfg[text + "Add"]);
			string wish = text switch { "atk"=>"1", "mpMax"=>"3", "hpMax"=>"4", "phyDef"=>"5", _=>null };
			if(wish!=null && Array.IndexOf(wishes,wish)>=0) value*=1.5;
			item[text] = Math.Round(value, 6, MidpointRounding.AwayFromZero);
		}
		item["magRes"] = item["phyDef"].DeepClone();
		item["name"] = S(cfg["name"]);
		item["quality"] = N(cfg["quality"]);
		item["step"] = N(cfg["order"], 1);
	}

	internal static JsonObject Create(object s, int id, string entity, int index)
	{
		JsonObject jsonObject = Row(s, id);
		if (jsonObject == null || index < 0 || index > 1)
		{
			throw new InvalidDataException("Invalid relic");
		}
		JsonObject jsonObject2 = new JsonObject
		{
			["id"] = id,
			["entityId"] = entity,
			["type"] = "amulet",
			["part"] = "amulet",
			["index"] = index,
			["count"] = 1,
			["level"] = 1,
			["exp"] = 0,
			["growthRate"] = Roll(jsonObject["growthRate"]),
			["cd"] = 0,
			["inlay"] = new JsonObject(),
			["gemHole"] = new JsonObject()
		};
		string[] array = S(jsonObject["fiveElements"]).Split(',');
		jsonObject2["fiveElements"] = array[Random.Shared.Next(array.Length)];
		Stats(jsonObject2, jsonObject);
		return jsonObject2;
	}

	internal static string CanGrant(object s, int id)
	{
		if (!Active(s))
		{
			return "请先进入存档";
		}
		if (Row(s, id) == null)
		{
			return "法宝配置不存在";
		}
		return HasId(s, id, 0, null) ? "当前角色已拥有该法宝" : null;
	}

	private static bool HasId(object s, int id, int index, string exclude)
	{
		JsonObject jsonObject = Obj(Obj(Info(s)["bag"])?["magicWeapon"]);
		if (jsonObject != null)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				JsonObject jsonObject2 = Obj(item.Value);
				if (jsonObject2 != null && N(jsonObject2["id"]) == id && N(jsonObject2["index"]) == index && S(jsonObject2["entityId"]) != exclude)
				{
					return true;
				}
			}
		}
		JsonObject jsonObject3 = Obj(Obj(Obj(Info(s)[(index == 0) ? "p1" : "p2"])?["equipments"])?["amulet"]);
		return jsonObject3 != null && N(jsonObject3["id"]) == id && S(jsonObject3["entityId"]) != exclude;
	}

	internal static JsonObject Grant(object s, int id)
	{
		string text = CanGrant(s, id);
		if (text != null)
		{
			throw new InvalidOperationException(text);
		}
		JsonObject jsonObject = Create(s, id, "local_amulet_" + id + "_" + Guid.NewGuid().ToString("N"), 0);
		Ensure(Ensure(Info(s), "bag"), "magicWeapon")[S(jsonObject["entityId"])] = jsonObject;
		return new JsonObject
		{
			["type"] = "amulet",
			["subType"] = id,
			["count"] = 1,
			["data"] = jsonObject.DeepClone()
		};
	}

	private static JsonArray Costs(JsonObject row, bool ticket)
	{
		JsonArray jsonArray = new JsonArray();
		if (ticket)
		{
			int num = N(row["vipMagicweaponLevTicket"], -1);
			if (num <= 0)
			{
				throw new InvalidDataException("Invalid relic ticket cost");
			}
			jsonArray.Add(new JsonObject
			{
				["type"] = "coin",
				["subType"] = "ticket",
				["count"] = num
			});
			return jsonArray;
		}
		string[] array = S(row["consume_type"]).Split(';');
		string[] array2 = S(row["consume_subType"]).Split(';');
		string[] array3 = S(row["consume_count"]).Split(';');
		if (array.Length != array2.Length || array.Length != array3.Length)
		{
			throw new InvalidDataException("Invalid relic costs");
		}
		for (int i = 0; i < array.Length; i++)
		{
			string[] array4 = array2[i].Split(',');
			string[] array5 = array3[i].Split(',');
			if (array4.Length != array5.Length)
			{
				throw new InvalidDataException("Invalid relic costs");
			}
			for (int j = 0; j < array4.Length; j++)
			{
				int num2 = int.Parse(array5[j]);
				if (num2 <= 0)
				{
					throw new InvalidDataException("Invalid relic count");
				}
				JsonObject jsonObject = new JsonObject
				{
					["type"] = array[i],
					["count"] = num2
				};
				if (array[i] == "item")
				{
					jsonObject["subType"] = int.Parse(array4[j]);
				}
				else
				{
					if (!(array[i] == "coin"))
					{
						throw new InvalidDataException("Unsupported relic cost");
					}
					jsonObject["subType"] = array4[j];
				}
				jsonArray.Add(jsonObject);
			}
		}
		return jsonArray;
	}

	private static string Enough(object s, JsonArray costs)
	{
		Dictionary<string, long> dictionary = new Dictionary<string, long>();
		foreach (JsonObject cost in costs)
		{
			string key = S(cost["type"]) + ":" + S(cost["subType"]);
			dictionary.TryGetValue(key, out var value);
			dictionary[key] = value + N(cost["count"]);
		}
		foreach (KeyValuePair<string, long> item in dictionary)
		{
			string[] array = item.Key.Split(':');
			if (item.Value > int.MaxValue)
			{
				return "法宝消耗配置超出上限";
			}
			int num = ((array[0] == "item") ? ((int)Call(s, "GetBagItemCount", new object[1] { int.Parse(array[1]) })) : ((int)Call(s, "GetMoney", new object[1] { array[1] })));
			if (num < item.Value)
			{
				return (array[0] == "item") ? "法宝材料不足" : "法宝升级所需货币不足";
			}
		}
		return null;
	}

	private static void Consume(object s, JsonArray costs)
	{
		foreach (JsonObject cost in costs)
		{
			int num = N(cost["count"]);
			if (S(cost["type"]) == "item")
			{
				Call(s, "ConsumeBagItem", new object[2]
				{
					N(cost["subType"]),
					num
				});
			}
			else
			{
				string text = S(cost["subType"]);
				Call(s, "SetMoney", new object[2]
				{
					text,
					(int)Call(s, "GetMoney", new object[1] { text }) - num
				});
			}
		}
	}

	private static bool HasSeries(object s, int series, int index, JsonObject catalog)
	{
		JsonObject jsonObject = Obj(Obj(Info(s)["bag"])?["magicWeapon"]);
		if (jsonObject != null)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				JsonObject jsonObject2 = Obj(item.Value);
				if (jsonObject2 != null && N(jsonObject2["index"]) == index && N(Obj(catalog[S(jsonObject2["id"])])?["series"]) == series)
				{
					return true;
				}
			}
		}
		JsonObject jsonObject3 = Obj(Obj(Obj(Info(s)[(index == 0) ? "p1" : "p2"])?["equipments"])?["amulet"]);
		return jsonObject3 != null && N(Obj(catalog[S(jsonObject3["id"])])?["series"]) == series;
	}

	internal static JsonObject Compose(object s, JsonObject request)
	{
		if (!Active(s))
		{
			return Error("请先进入存档");
		}
		int num = N(request["magicWeaponId"]);
		int num2 = N(request["index"]);
		JsonObject jsonObject = Row(s, num);
		if (jsonObject == null || N(jsonObject["order"]) != 1 || num2 < 0 || num2 > 1 || Obj(Info(s)[(num2 == 0) ? "p1" : "p2"]) == null)
		{
			return Error("法宝合成参数无效");
		}
		if (HasSeries(s, N(jsonObject["series"]), num2, Table(s, "Magicweapon")))
		{
			return Error("当前角色已拥有该系列法宝");
		}
		JsonObject jsonObject2 = Obj(Table(s, "MagicweaponLev")[num + "_0"]);
		if (jsonObject2 == null)
		{
			return Error("法宝合成配置缺失");
		}
		JsonArray jsonArray = Costs(jsonObject2, ticket: false);
		string text = Enough(s, jsonArray);
		if (text != null)
		{
			return Error(text);
		}
		JsonObject jsonObject3 = Create(s, num, "local_amulet_" + num + "_" + Guid.NewGuid().ToString("N"), num2);
		Consume(s, jsonArray);
		Ensure(Ensure(Info(s), "bag"), "magicWeapon")[S(jsonObject3["entityId"])] = jsonObject3;
		Call(s, "Save", Array.Empty<object>());
		JsonObject jsonObject4 = new JsonObject();
		jsonObject4["code"] = 200;
		jsonObject4["consume"] = jsonArray;
		jsonObject4["give"] = new JsonArray(new JsonObject
		{
			["type"] = "amulet",
			["subType"] = num,
			["count"] = 1,
			["data"] = jsonObject3.DeepClone()
		});
		return jsonObject4;
	}

	internal static JsonObject Upgrade(object s, JsonObject request, bool advance)
	{
		if (!Active(s))
		{
			return Error("请先进入存档");
		}
		string text = S(request["entityId"]);
		JsonObject jsonObject = (JsonObject)Call(s, "FindMagicWeapon", new object[1] { text });
		if (jsonObject == null)
		{
			return Error("法宝不存在");
		}
		int id = N(jsonObject["id"]);
		int num = N(jsonObject["level"]);
		int num2 = N(request["type"]);
		if (request.ContainsKey("type") && S(request["type"]) != "0" && S(request["type"]) != "1")
		{
			return Error("法宝升级方式无效");
		}
		JsonObject jsonObject2 = Row(s, id);
		if (jsonObject2 == null || num < 1 || num > 10)
		{
			return Error("法宝等级或配置无效");
		}
		JsonObject jsonObject3 = null;
		JsonObject jsonObject4;
		if (advance)
		{
			jsonObject4 = Obj(Table(s, "MagicweaponAdvance")[id.ToString()]);
			if (jsonObject4 == null || num != N(jsonObject4["levelMax"]) || num2 != 0)
			{
				return Error("尚未达到进阶条件");
			}
			jsonObject3 = Row(s, N(jsonObject4["newMagicweaponId"]));
			if (jsonObject3 == null)
			{
				return Error("进阶法宝配置缺失");
			}
			if (HasId(s, N(jsonObject3["id"]), N(jsonObject["index"]), text))
			{
				return Error("当前角色已拥有进阶后的法宝");
			}
		}
		else
		{
			jsonObject4 = Obj(Table(s, "MagicweaponLev")[id + "_" + num]);
			if (jsonObject4 == null)
			{
				return Error("法宝已达到当前阶段等级上限");
			}
			if (num2 == 1 && N(Obj(Table(s, "VIP")[N(Obj(Info(s)["vip"])?["level"]).ToString()])?["isMagicweaponLev"]) != 1)
			{
				return Error("当前VIP不支持点券升级法宝");
			}
		}
		JsonArray jsonArray = Costs(jsonObject4, !advance && num2 == 1);
		string text2 = Enough(s, jsonArray);
		if (text2 != null)
		{
			return Error(text2);
		}
		int value = N(jsonObject["growthRate"]);
		int[] array = Range(jsonObject2["growthRate"]);
		value = Math.Clamp(value, array[0], array[1]);
		Consume(s, jsonArray);
		if (advance)
		{
			jsonObject["id"] = N(jsonObject3["id"]);
			jsonObject["level"] = 1;
			jsonObject["growthRate"] = value + Roll(jsonObject4["growthRateAdd"]);
			jsonObject2 = jsonObject3;
		}
		else
		{
			jsonObject["level"] = num + 1;
			jsonObject["growthRate"] = value;
		}
		jsonObject["exp"] = 0;
		Stats(jsonObject, jsonObject2);
		JsonObject jsonObject5 = Obj(Info(s)["p1"]);
		if (jsonObject5 != null)
		{
			Call(s, "SaveActiveRoleLoadout", new object[1] { jsonObject5 });
		}
		Call(s, "Save", Array.Empty<object>());
		return new JsonObject
		{
			["code"] = 200,
			["consume"] = jsonArray,
			["magicWeapon"] = jsonObject.DeepClone()
		};
	}
}
