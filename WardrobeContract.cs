using System;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class WardrobeContract
{

	private static object Field(object state, string name)
	{
		return state.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(state);
	}

	private static object Call(object state, string name, object[] args)
	{
		return state.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(state, args);
	}

	private static string S(JsonNode node)
	{
		return (node == null) ? "" : node.ToString();
	}

	private static int N(JsonNode node, int fallback = -1)
	{
		int result;
		return int.TryParse(S(node), out result) ? result : fallback;
	}

	private static bool Owned(JsonObject info, int id)
	{
		return info["wardRobe"] is JsonObject jsonObject && (S(jsonObject[id.ToString()]) == "true" || S(jsonObject[id.ToString()]) == "1");
	}

	private static bool Part(string part)
	{
		int result;
		switch (part)
		{
		default:
			result = ((part == "wardRobeTitle") ? 1 : 0);
			break;
		case "wardRobeWeapon":
		case "wardRobeArmor":
		case "wardRobeHelmet":
		case "wardRobeWing":
			result = 1;
			break;
		}
		return (byte)result != 0;
	}

	private static JsonObject Error(string text)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = text,
			["msg"] = text
		};
	}

	private static JsonObject Table(object state)
	{
		string fullPath = Path.GetFullPath(Path.Combine(Path.GetDirectoryName((string)Field(state, "path")), "..", "..", "config", "game-config", "WardRobe.json"));
		return JsonNode.Parse(File.ReadAllText(fullPath)).AsObject();
	}

	internal static JsonObject Handle(object state, string route, JsonObject request)
	{
		bool flag = route == "scene.equipHandler.activeWardRobe";
		bool flag2 = route == "scene.characterHandler.putOnEquip";
		bool flag3 = route == "scene.characterHandler.takeOffEquip";
		if (!flag && (!(flag2 | flag3) || S(request["type"]) != "wardrobe"))
		{
			JsonObject jsonObject = (JsonObject)Call(state, "HandleCoreBeforeWardrobe", new object[2] { route, request });
			if (route == "connector.entryHandler.entry" && N(jsonObject["code"]) == 200 && jsonObject["info"] is JsonObject jsonObject2 && jsonObject2["wardRobe"] == null)
			{
				jsonObject2["wardRobe"] = new JsonObject();
			}
			return jsonObject;
		}
		JsonObject jsonObject3 = (JsonObject)Field(state, "info");
		int num = ((request["index"] != null) ? N(request["index"]) : 0);
		if (num < 0 || num > 1)
		{
			return Error("角色位置无效");
		}
		if (!(jsonObject3[(num == 0) ? "p1" : "p2"] is JsonObject jsonObject4) || N(jsonObject4["charId"]) < 2001)
		{
			return Error("此角色不存在");
		}
		string text = S(request["part"]);
		if (!Part(text))
		{
			return Error("衣柜部位无效");
		}
		JsonObject jsonObject5 = jsonObject4["equipments"] as JsonObject;
		int num2 = ((jsonObject5 == null) ? (-1) : N(jsonObject5[text]));
		int num3 = N(request["id"], N(request["entityId"], flag3 ? num2 : (-1)));
		if (request["entityId"] != null && N(request["entityId"]) != num3)
		{
			return Error("衣柜项目不一致");
		}
		if (!(Table(state)[num3.ToString()] is JsonObject jsonObject6) || S(jsonObject6["wardRobePart"]) != text)
		{
			return Error("衣柜项目或部位不匹配");
		}
		if (!Owned(jsonObject3, num3))
		{
			return Error("此衣柜项目尚未激活");
		}
		int num4 = N(jsonObject6["roleConditions"], 0);
		string text2 = S(jsonObject4["charId"]);
		int num5 = ((text2.Length > 3) ? (text2[3] - 48) : (-1));
		if (num4 != 0 && num4 != num5)
		{
			return Error("此衣柜项目不适用于当前角色");
		}
		JsonObject jsonObject7 = jsonObject3["p2"] as JsonObject;
		if (N(jsonObject6["isDoublePlayer"], 0) != 0 && (jsonObject7 == null || N(jsonObject7["charId"]) < 2001))
		{
			return Error("此衣柜项目需要双角色存档");
		}
		if (flag)
		{
			return new JsonObject
			{
				["code"] = 200,
				["wardRobe"] = jsonObject3["wardRobe"].DeepClone()
			};
		}
		if (flag3 && num2 != num3)
		{
			return Error("此部位当前未穿戴该衣柜项目");
		}
		if (jsonObject5 == null)
		{
			jsonObject5 = (JsonObject)(jsonObject4["equipments"] = new JsonObject());
		}
		jsonObject5[text] = (flag2 ? num3 : (-1));
		if (num == 0)
		{
			Call(state, "SaveActiveRoleLoadout", new object[1] { jsonObject4 });
		}
		Call(state, "Save", Array.Empty<object>());
		return new JsonObject
		{
			["code"] = 200,
			["id"] = num3,
			["entityId"] = num3,
			["part"] = text,
			["index"] = num,
			["ps"] = num + 1
		};
	}
}
