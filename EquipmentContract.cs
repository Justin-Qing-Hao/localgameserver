using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class EquipmentContract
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

	private static int I(JsonNode n, int d = 0)
	{
		decimal result;
		return (n != null && decimal.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= -2147483648m && result <= 2147483647m && result == decimal.Truncate(result)) ? ((int)result) : d;
	}

	private static JsonObject Error(string m)
	{
		return new JsonObject
		{
			["code"] = 500,
			["error"] = m,
			["msg"] = m
		};
	}

	private static JsonObject Copy(JsonObject j)
	{
		return (JsonObject)j.DeepClone();
	}

	private static JsonObject Obj(JsonObject j, string k)
	{
		return (j == null) ? null : (j[k] as JsonObject);
	}

	private static JsonObject Ensure(JsonObject j, string k)
	{
		JsonObject jsonObject = Obj(j, k);
		if (jsonObject == null)
		{
			jsonObject = (JsonObject)(j[k] = new JsonObject());
		}
		return jsonObject;
	}

	private static JsonObject Table(object s)
	{
		string text = Path.Combine((string)Field(s, "featureConfigRoot"), "Equipment.json");
		string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text });
		return (JsonObject)JsonNode.Parse(json);
	}

	private static JsonObject Row(JsonObject t, JsonObject item)
	{
		return t[I(item["id"], I(item["subType"])).ToString()] as JsonObject;
	}

	private static bool Ordinary(JsonObject row)
	{
		if (row == null || I(row["equType"]) != 0)
		{
			return false;
		}
		string text = S(row["part"]);
		int result;
		switch (text)
		{
		default:
			result = ((text == "ornament") ? 1 : 0);
			break;
		case "weapon":
		case "armor":
		case "helmet":
			result = 1;
			break;
		}
		return (byte)result != 0;
	}

	private static bool Allowed(JsonObject row, int charId)
	{
		return I(row["roleConditions"]) == 0 || I(row["roleConditions"]) == charId % 10;
	}

	private static int Index(JsonObject p)
	{
		if (!p.ContainsKey("index"))
		{
			return 0;
		}
		int value;
		return (p["index"] is JsonValue jsonValue && jsonValue.TryGetValue<int>(out value) && (value == 0 || value == 1)) ? value : (-1);
	}

	private static bool Canonical(JsonObject item, JsonObject row)
	{
		bool result = S(item["part"]) != S(row["part"]) || S(item["type"]) != "equipment";
		item["part"] = S(row["part"]);
		item["type"] = "equipment";
		return result;
	}

	private static JsonObject Flat(JsonObject item)
	{
		JsonObject jsonObject = Copy(item);
		JsonObject jsonObject2 = Obj(jsonObject, "data");
		if (jsonObject2 != null)
		{
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject2)
			{
				if (jsonObject[item2.Key] == null)
				{
					jsonObject[item2.Key] = ((item2.Value == null) ? null : item2.Value.DeepClone());
				}
			}
			jsonObject.Remove("data");
		}
		return jsonObject;
	}

	private static void Sync(object s, JsonObject role, int index)
	{
		if (index == 0)
		{
			Call(s, "SaveActiveRoleLoadout", new object[1] { role });
		}
	}

	internal static void Add(object s, JsonObject give)
	{
		Call(s, "AddGiveToBagBeforeEquipmentContract", new object[1] { give });
		if (S(give["type"]) != "equipment")
		{
			return;
		}
		JsonObject jsonObject = Obj(Obj(Info(s), "bag"), "equip");
		if (Table(s)[I(give["subType"]).ToString()] is JsonObject jsonObject2 && jsonObject != null)
		{
			JsonObject jsonObject3 = Obj(jsonObject, S(give["entityId"]));
			if (jsonObject3 != null)
			{
				Canonical(jsonObject3, jsonObject2);
				give["part"] = S(jsonObject2["part"]);
			}
		}
	}

	internal static bool Repair(object s)
	{
		JsonObject j = Info(s);
		JsonObject jsonObject = Ensure(Ensure(j, "bag"), "equip");
		JsonObject t = Table(s);
		bool flag = false;
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject)
		{
			if (item2.Value is JsonObject item)
			{
				JsonObject jsonObject2 = Row(t, item);
				if (jsonObject2 != null)
				{
					flag = Canonical(item, jsonObject2) | flag;
				}
			}
		}
		string[] array = new string[2] { "p1", "p2" };
		foreach (string text in array)
		{
			JsonObject jsonObject3 = Obj(j, text);
			if (jsonObject3 == null)
			{
				continue;
			}
			JsonObject jsonObject4 = Obj(jsonObject3, "equipments");
			if (jsonObject4 == null)
			{
				continue;
			}
			bool flag2 = false;
			List<string> list = new List<string>();
			foreach (KeyValuePair<string, JsonNode> item3 in jsonObject4)
			{
				list.Add(item3.Key);
			}
			foreach (string item4 in list)
			{
				JsonObject jsonObject5 = Obj(jsonObject4, item4);
				if (jsonObject5 == null)
				{
					continue;
				}
				JsonObject jsonObject6 = Row(t, jsonObject5);
				if (!Ordinary(jsonObject6))
				{
					continue;
				}
				string text2 = S(jsonObject6["part"]);
				if (item4 == text2)
				{
					if (Canonical(jsonObject5, jsonObject6))
					{
						flag = true;
						flag2 = true;
					}
					continue;
				}
				string text3 = S(jsonObject5["entityId"]);
				if (text3 == "" || jsonObject[text3] != null)
				{
					continue;
				}
				jsonObject4.Remove(item4);
				Canonical(jsonObject5, jsonObject6);
				if (Allowed(jsonObject6, I(jsonObject3["charId"])) && jsonObject4[text2] == null && jsonObject[text3] == null)
				{
					jsonObject4[text2] = jsonObject5;
				}
				else
				{
					jsonObject5["fightStatus"] = -1;
					if (jsonObject[text3] == null)
					{
						jsonObject[text3] = jsonObject5;
					}
				}
				flag = true;
				flag2 = true;
			}
			if (flag2)
			{
				Sync(s, jsonObject3, (!(text == "p1")) ? 1 : 0);
			}
		}
		return flag;
	}

	internal static JsonObject Entry(object s)
	{
		if (Repair(s))
		{
			Call(s, "Save", Array.Empty<object>());
		}
		return (JsonObject)Call(s, "BuildClientEntryInfoBeforeEquipmentContract", Array.Empty<object>());
	}

	internal static JsonObject Put(object s, JsonObject p)
	{
		int num = Index(p);
		if (num < 0)
		{
			return Error("角色位置无效");
		}
		string text = S(p["type"]);
		if (text == "")
		{
			text = "equipment";
		}
		if (text != "equipment")
		{
			if (num != 0)
			{
				return Error("此类装备暂不支持第二角色");
			}
			return (JsonObject)Call(s, "PutOnEquipBeforeEquipmentContract", new object[1] { p });
		}
		JsonObject j = Info(s);
		JsonObject jsonObject = Obj(j, "p" + (num + 1));
		JsonObject jsonObject2 = Obj(Obj(j, "bag"), "equip");
		if (jsonObject == null || jsonObject2 == null)
		{
			return Error("角色或背包不可用");
		}
		string text2 = S(p["entityId"]);
		JsonObject jsonObject3 = Obj(jsonObject2, text2);
		if (jsonObject3 == null || S(jsonObject3["entityId"]) != text2 || I(jsonObject3["count"], 1) < 1)
		{
			return Error("装备不在背包中，请刷新后重试");
		}
		JsonObject jsonObject4 = Row(Table(s), jsonObject3);
		if (!Ordinary(jsonObject4))
		{
			return Error("此装备不能穿戴在角色身上");
		}
		if (!Allowed(jsonObject4, I(jsonObject["charId"])))
		{
			return Error("此装备不适用于当前角色");
		}
		JsonObject jsonObject5 = Ensure(jsonObject, "equipments");
		string text3 = S(jsonObject4["part"]);
		JsonObject jsonObject6 = Obj(jsonObject5, text3);
		string text4 = ((jsonObject6 == null) ? "" : S(jsonObject6["entityId"]));
		if (jsonObject6 != null && (text4 == "" || jsonObject2[text4] != null))
		{
			return Error("装备状态冲突，未进行更换");
		}
		JsonObject jsonObject7 = Flat(jsonObject3);
		Canonical(jsonObject7, jsonObject4);
		jsonObject7["index"] = num;
		jsonObject2.Remove(text2);
		if (jsonObject6 != null)
		{
			JsonObject jsonObject8 = Flat(jsonObject6);
			jsonObject8["fightStatus"] = -1;
			jsonObject2[text4] = jsonObject8;
		}
		jsonObject5[text3] = jsonObject7;
		Sync(s, jsonObject, num);
		Call(s, "Save", Array.Empty<object>());
		JsonObject jsonObject9 = new JsonObject
		{
			["code"] = 200,
			["type"] = "equipment",
			["index"] = num,
			["ps"] = num + 1,
			["equipEntityId"] = text2,
			["equip"] = Flat(jsonObject7)
		};
		if (jsonObject6 != null)
		{
			jsonObject9["oldEntityId"] = text4;
			jsonObject9["oldEquip"] = Flat((JsonObject)jsonObject2[text4]);
		}
		return jsonObject9;
	}

	internal static JsonObject Take(object s, JsonObject p)
	{
		int num = Index(p);
		if (num < 0)
		{
			return Error("角色位置无效");
		}
		string text = S(p["type"]);
		if (text == "")
		{
			text = "equipment";
		}
		JsonObject j = Info(s);
		JsonObject jsonObject = Obj(j, "p" + (num + 1));
		JsonObject jsonObject2 = Obj(jsonObject, "equipments");
		string text2 = S(p["part"]);
		JsonObject jsonObject3 = Obj(jsonObject2, text2);
		if (jsonObject3 == null)
		{
			return Error("此部位没有装备");
		}
		if (text != "equipment")
		{
			if (num != 0)
			{
				return Error("此类装备暂不支持第二角色");
			}
			JsonObject jsonObject4 = Flat(jsonObject3);
			JsonObject jsonObject5 = (JsonObject)Call(s, "TakeOffEquipBeforeEquipmentContract", new object[1] { p });
			if (I(jsonObject5["code"]) == 200)
			{
				jsonObject4["fightStatus"] = -1;
				jsonObject5["equip"] = jsonObject4;
				jsonObject5["ps"] = num + 1;
			}
			return jsonObject5;
		}
		JsonObject jsonObject6 = Row(Table(s), jsonObject3);
		if (!Ordinary(jsonObject6) || text2 != S(jsonObject6["part"]))
		{
			return Error("装备部位不一致，未执行卸下");
		}
		JsonObject jsonObject7 = Obj(j, "bag");
		JsonObject jsonObject8 = Obj(jsonObject7, "equip");
		string text3 = S(jsonObject3["entityId"]);
		if (jsonObject8 == null || text3 == "" || jsonObject8[text3] != null)
		{
			return Error("背包装备状态冲突");
		}
		if (jsonObject8.Count >= I(jsonObject7["equipBagMax"], 500))
		{
			return Error("装备背包已满，未卸下");
		}
		JsonObject jsonObject9 = Flat(jsonObject3);
		Canonical(jsonObject9, jsonObject6);
		jsonObject9["fightStatus"] = -1;
		jsonObject2.Remove(text2);
		jsonObject8[text3] = jsonObject9;
		Sync(s, jsonObject, num);
		Call(s, "Save", Array.Empty<object>());
		return new JsonObject
		{
			["code"] = 200,
			["type"] = "equipment",
			["index"] = num,
			["ps"] = num + 1,
			["entityId"] = text3,
			["equip"] = Flat(jsonObject9)
		};
	}
}
