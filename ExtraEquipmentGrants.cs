using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class ExtraEquipmentGrants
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

	private static JsonObject Row(object s, string type, int id)
	{
		if (type != "rune" && type != "formationFlag")
		{
			return null;
		}
		return Obj(Table(s, (type == "rune") ? "Rune" : "FormationFlag")[id.ToString()]);
	}

	private static string[] Stats()
	{
		return new string[12]
		{
			"hpMax", "mpMax", "atk", "phyDef", "reHP", "reMP", "hit", "dodge", "critical", "toughness",
			"lucky", "guardian"
		};
	}

	private static int[] Range(JsonNode n)
	{
		string[] array = S(n).Split(';');
		if (array.Length != 2 || !int.TryParse(array[0], out var result) || !int.TryParse(array[1], out var result2) || result <= 0 || result2 < result || result2 == int.MaxValue)
		{
			throw new InvalidDataException("Invalid equipment attribute range");
		}
		return new int[2] { result, result2 };
	}

	private static List<string> Candidates(JsonObject cfg)
	{
		List<string> list = new List<string>();
		string[] array = S(cfg["attributes"]).Split(';');
		foreach (string text in array)
		{
			if (Array.IndexOf(Stats(), text) < 0 || list.Contains(text))
			{
				throw new InvalidDataException("Invalid equipment attribute");
			}
			Range(cfg[text]);
			list.Add(text);
		}
		if (list.Count == 0)
		{
			throw new InvalidDataException("Empty attributes");
		}
		return list;
	}

	internal static string CanGrant(object s, string type, int id)
	{
		if (!Active(s))
		{
			return "请先进入存档";
		}
		JsonObject jsonObject = Row(s, type, id);
		if (jsonObject == null)
		{
			return "符文或阵旗配置不存在";
		}
		List<string> list = Candidates(jsonObject);
		int num = ((type == "rune") ? list.Count : N(jsonObject["attributeNum"]));
		if (num < 1 || num > list.Count)
		{
			return "物品属性数量配置无效";
		}
		if (N(jsonObject["quality"], -1) < 0)
		{
			return "物品品质配置无效";
		}
		if (type == "rune" && (N(jsonObject["part"], -1) < 0 || N(jsonObject["part"], -1) > 2))
		{
			return "符文位置配置无效";
		}
		if (type == "formationFlag")
		{
			int num2 = N(jsonObject["pos"]);
			if (num2 < 101 || num2 > 699 || num2 % 100 < 1 || num2 % 100 > 12)
			{
				return "阵旗位置配置无效";
			}
		}
		return null;
	}

	internal static JsonObject Create(object s, string type, int id, string entity)
	{
		JsonObject jsonObject = Row(s, type, id);
		if (jsonObject == null)
		{
			throw new InvalidDataException("Equipment config missing");
		}
		List<string> list = Candidates(jsonObject);
		int num = ((type == "rune") ? list.Count : N(jsonObject["attributeNum"]));
		if (num < 1 || num > list.Count)
		{
			throw new InvalidDataException("Attribute count invalid");
		}
		JsonObject jsonObject2 = new JsonObject
		{
			["id"] = id,
			["entityId"] = entity,
			["type"] = type,
			["part"] = S(jsonObject[(type == "formationFlag") ? "pos" : "part"]),
			["name"] = S(jsonObject["name"]),
			["quality"] = N(jsonObject["quality"]),
			["count"] = 1,
			["level"] = 0,
			["lock"] = false
		};
		string[] array = Stats();
		foreach (string propertyName in array)
		{
			jsonObject2[propertyName] = 0;
		}
		for (int j = 0; j < num; j++)
		{
			if (type == "rune" && s is GameState game)
			{
				foreach (var pair in DemonTowerHandlerContract.RuneValues(game,id))
					jsonObject2[pair.Key]=pair.Value.DeepClone();
				return jsonObject2;
			}
			int index = Random.Shared.Next(list.Count);
			string propertyName2 = list[index];
			list.RemoveAt(index);
			int[] array2 = Range(jsonObject[propertyName2]);
			jsonObject2[propertyName2] = Random.Shared.Next(array2[0], array2[1] + 1);
		}
		return jsonObject2;
	}

	internal static JsonObject Grant(object s, string type, int id)
	{
		string text = CanGrant(s, type, id);
		if (text != null)
		{
			throw new InvalidOperationException(text);
		}
		JsonObject jsonObject = Create(s, type, id, "local_" + type + "_" + id + "_" + Guid.NewGuid().ToString("N"));
		string text2 = S(jsonObject["entityId"]);
		Ensure(Ensure(Info(s), "bag"), type)[text2] = jsonObject;
		return new JsonObject
		{
			["type"] = type,
			["subType"] = id,
			["count"] = 1,
			["entityId"] = text2,
			["data"] = jsonObject.DeepClone()
		};
	}

	internal static void RepairBag(GameState state)
	{
		if (state.info["bag"]?["formationFlag"] is not JsonObject flags) return;
		foreach (var pair in flags)
		{
			if (pair.Value is not JsonObject flag) continue;
			int id = N(flag["id"]);
			var config = Row(state, "formationFlag", id);
			if (config == null || S(flag["part"]) == S(config["pos"])) continue;
			bool empty = true;
			foreach (string stat in Stats())
				if (N(flag[stat], 0) != 0) empty = false;
			if (empty)
			{
				var rolled = Create(state, "formationFlag", id, pair.Key);
				foreach (string stat in Stats()) flag[stat] = rolled[stat]?.DeepClone();
			}
			flag["part"] = S(config["pos"]);
			flag["quality"] = N(config["quality"]);
			flag["name"] = S(config["name"]);
		}
	}

	internal static void Normalize(object s)
	{
		JsonObject jsonObject = Obj(Info(s)["formation"]);
		if (jsonObject == null)
		{
			return;
		}
		bool flag = false;
		foreach (KeyValuePair<string, JsonNode> item in jsonObject)
		{
			JsonObject jsonObject2 = Obj(item.Value);
			if (jsonObject2 != null && jsonObject2["id"] == null)
			{
				flag = true;
			}
		}
		if (!flag)
		{
			return;
		}
		JsonObject jsonObject3 = new JsonObject();
		JsonObject bag = Ensure(Ensure(Info(s), "bag"), "formationFlag");
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject)
		{
			JsonObject jsonObject4 = Obj(item2.Value);
			if (jsonObject4 == null)
			{
				continue;
			}
			if (jsonObject4["id"] != null)
			{
				KeepFlag(s, jsonObject3, bag, jsonObject4);
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item3 in jsonObject4)
			{
				JsonObject jsonObject5 = Obj(item3.Value);
				if (jsonObject5 != null && jsonObject5["id"] != null)
				{
					KeepFlag(s, jsonObject3, bag, jsonObject5);
				}
			}
		}
		Info(s)["formation"] = jsonObject3;
	}

	private static void KeepFlag(object s, JsonObject flat, JsonObject bag, JsonObject item)
	{
		JsonObject jsonObject = Row(s, "formationFlag", N(item["id"]));
		string text = ((jsonObject == null) ? S(item["part"]) : S(jsonObject["pos"]));
		JsonObject jsonObject2 = Obj(flat[text]);
		if (jsonObject2 != null && S(jsonObject2["entityId"]) != S(item["entityId"]))
		{
			bag[S(jsonObject2["entityId"])] = jsonObject2.DeepClone();
		}
		JsonObject jsonObject3 = item.DeepClone().AsObject();
		jsonObject3["part"] = text;
		flat[text] = jsonObject3;
	}

	internal static JsonObject TryHandle(object s, string route, JsonObject p)
	{
		if (route != "scene.formationHandler.equip" && route != "scene.formationHandler.unequip" && route != "scene.magicWeaponHandler.inlayRune" && route != "scene.magicWeaponHandler.uninlayRune")
		{
			return null;
		}
		if (!Active(s))
		{
			return Error("请先进入存档");
		}
		if (route == "scene.formationHandler.equip")
		{
			return Equip(s, p);
		}
		if (route == "scene.formationHandler.unequip")
		{
			return Unequip(s, p);
		}
		return Rune(s, p, route == "scene.magicWeaponHandler.inlayRune");
	}

	private static JsonObject Equip(object s, JsonObject p)
	{
		string text = S(p["entityId"]);
		JsonObject jsonObject = Obj(Obj(Info(s)["bag"])?["formationFlag"]);
		JsonObject jsonObject2 = Obj(jsonObject?[text]);
		if (jsonObject2 == null)
		{
			return Error("背包中没有该阵旗");
		}
		JsonObject jsonObject3 = Row(s, "formationFlag", N(jsonObject2["id"]));
		if (jsonObject3 == null)
		{
			return Error("阵旗配置不存在");
		}
		string text2 = S(jsonObject3["pos"]);
		int num = N(p["formationId"], N(p["fid"], N(p["id"], N(jsonObject3["pos"]) % 100)));
		if (num != N(jsonObject3["pos"]) % 100 || (p.ContainsKey("pos") && N(p["pos"]) != N(jsonObject3["pos"])))
		{
			return Error("阵旗与所选阵型或位置不符");
		}
		Normalize(s);
		JsonObject jsonObject4 = Ensure(Info(s), "formation");
		JsonObject jsonObject5 = Obj(jsonObject4[text2]);
		JsonObject jsonObject6 = jsonObject2.DeepClone().AsObject();
		jsonObject6["part"] = text2;
		jsonObject4[text2] = jsonObject6;
		jsonObject.Remove(text);
		if (jsonObject5 != null)
		{
			jsonObject[S(jsonObject5["entityId"])] = jsonObject5.DeepClone();
		}
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["formationFlag"] = jsonObject6.DeepClone(),
			["oldFormationFlag"] = jsonObject5?.DeepClone(),
			["formation"] = jsonObject4.DeepClone()
		};
	}

	private static JsonObject Unequip(object s, JsonObject p)
	{
		Normalize(s);
		JsonObject jsonObject = Obj(Info(s)["formation"]);
		if (jsonObject == null)
		{
			return Error("没有已装备的阵旗");
		}
		string text = S(p["pos"]);
		string text2 = S(p["entityId"]);
		JsonObject jsonObject2 = null;
		if (text.Length > 0)
		{
			jsonObject2 = Obj(jsonObject[text]);
		}
		else if (text2.Length > 0)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				JsonObject jsonObject3 = Obj(item.Value);
				if (jsonObject3 != null && S(jsonObject3["entityId"]) == text2)
				{
					text = item.Key;
					jsonObject2 = jsonObject3;
					break;
				}
			}
		}
		if (jsonObject2 == null || (text2.Length > 0 && S(jsonObject2["entityId"]) != text2))
		{
			return Error("所选阵旗未装备");
		}
		int num = N(p["formationId"], N(p["fid"], N(jsonObject2["part"]) % 100));
		if (num != N(jsonObject2["part"]) % 100)
		{
			return Error("阵型不匹配");
		}
		Ensure(Ensure(Info(s), "bag"), "formationFlag")[S(jsonObject2["entityId"])] = jsonObject2.DeepClone();
		jsonObject.Remove(text);
		return new JsonObject
		{
			["code"] = 200,
			["entityId"] = S(jsonObject2["entityId"]),
			["pos"] = text,
			["oldFormationFlag"] = jsonObject2.DeepClone(),
			["formationFlag"] = jsonObject2.DeepClone(),
			["formation"] = jsonObject.DeepClone()
		};
	}

	private static JsonObject Rune(object s, JsonObject p, bool insert)
	{
		string text = S(p["entityId"]);
		JsonObject jsonObject = (JsonObject)Call(s, "FindMagicWeapon", new object[1] { text });
		if (jsonObject == null)
		{
			return Error("法宝不存在");
		}
		int num = N(p["i"], N(p["index"], -1));
		if (num < 0 || num > 2)
		{
			return Error("符文位置无效");
		}
		JsonObject jsonObject2 = Obj(Table(s, "Magicweapon")[S(jsonObject["id"])]);
		if (jsonObject2 == null || N(jsonObject2["hole"]) == 0)
		{
			return Error("该法宝尚未开启符文镶嵌");
		}
		JsonObject jsonObject3 = Obj(Obj(jsonObject["inlay"])?[num.ToString()]);
		JsonObject jsonObject4 = Obj(Obj(Info(s)["bag"])?["rune"]);
		string text2 = S(p["runeEntityId"]);
		JsonObject jsonObject5 = null;
		if (insert)
		{
			jsonObject5 = Obj(jsonObject4?[text2]);
			if (jsonObject5 == null)
			{
				return Error("背包中没有该符文");
			}
			JsonObject jsonObject6 = Row(s, "rune", N(jsonObject5["id"]));
			if (jsonObject6 == null || N(jsonObject6["part"], -1) != num)
			{
				return Error("符文与镶嵌位置不符");
			}
		}
		else if (jsonObject3 == null)
		{
			return Error("该位置没有符文");
		}
		JsonObject jsonObject7 = Ensure(jsonObject, "inlay");
		jsonObject4 = Ensure(Ensure(Info(s), "bag"), "rune");
		if (insert)
		{
			JsonObject jsonObject8 = jsonObject5.DeepClone().AsObject();
			jsonObject8["part"] = num.ToString();
			jsonObject7[num.ToString()] = jsonObject8;
			jsonObject4.Remove(text2);
		}
		else
		{
			jsonObject7.Remove(num.ToString());
		}
		if (jsonObject3 != null)
		{
			jsonObject4[S(jsonObject3["entityId"])] = jsonObject3.DeepClone();
		}
		JsonObject jsonObject9 = Obj(Info(s)["p1"]);
		if (jsonObject9 != null)
		{
			Call(s, "SaveActiveRoleLoadout", new object[1] { jsonObject9 });
		}
		JsonObject jsonObject10 = new JsonObject
		{
			["code"] = 200,
			["entityId"] = text,
			["index"] = num,
			["magicWeapon"] = jsonObject.DeepClone()
		};
		if (insert)
		{
			jsonObject10["runeEntityId"] = text2;
		}
		if (jsonObject3 != null)
		{
			jsonObject10["rune"] = jsonObject3.DeepClone();
		}
		return jsonObject10;
	}
}
