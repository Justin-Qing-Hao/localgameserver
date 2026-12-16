using System;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class StarSealContract
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static int N(JsonNode n, int fallback = 0)
	{
		int result;
		return (n != null && int.TryParse(n.ToString(), out result)) ? result : fallback;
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

	private static bool Selected(int mid)
	{
		return (mid >= 10001 && mid <= 10004) || (mid >= 10011 && mid <= 10014);
	}

	private static JsonObject Rules(object s)
	{
		string text = Path.Combine((string)Field(s, "featureConfigRoot"), "LocalStarSealRules.json");
		string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text });
		if (!(JsonNode.Parse(json) is JsonObject jsonObject) || N(jsonObject["version"]) != 1)
		{
			throw new InvalidDataException("Invalid Star Seal rules");
		}
		return jsonObject;
	}

	private static int TotalStars(JsonObject info, JsonObject rules)
	{
		int num = 0;
		JsonArray jsonArray = info["dungeon"] as JsonArray;
		if (!(rules["starLevels"] is JsonObject jsonObject))
		{
			throw new InvalidDataException("Missing star level configuration");
		}
		if (jsonArray != null)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (item is JsonObject && jsonObject.ContainsKey(N(item["id"]).ToString()))
				{
					num = checked(num + Math.Max(0, N(item["star"])));
				}
			}
		}
		return num;
	}

	internal static JsonObject Create(object s, JsonObject request)
	{
		int num = N(request?["mid"], -1);
		if (!Selected(num))
		{
			return (JsonObject)Call(s, "CreateSinglePlayerCopyBeforeStarSeal", new object[1] { request });
		}
		JsonObject jsonObject = Field(s, "info") as JsonObject;
		if (!(jsonObject?["p1"] is JsonObject jsonObject2) || s.GetType().Assembly.GetType("StoryPrototype").GetMethod("ActiveRecord", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { s }) == null)
		{
			return Error("请先进入有效存档");
		}
		JsonObject jsonObject3 = Rules(s);
		if (!(jsonObject3["stages"]?[num.ToString()] is JsonObject jsonObject4))
		{
			return Error("该诸星关卡暂不可用，未扣除门票");
		}
		if (N(jsonObject2["level"]) < N(jsonObject4["level"], 1))
		{
			return Error("角色等级不足，未扣除门票");
		}
		int num2 = N(jsonObject4["stars"]);
		if (TotalStars(jsonObject, jsonObject3) < num2)
		{
			return Error("该关卡需要累计" + num2 + "颗通关星，未扣除门票");
		}
		int num3 = N(jsonObject4["ticket"]);
		int num4 = N(jsonObject4["count"]);
		if (num3 == 0 != (num4 == 0) || num4 < 0 || (num4 > 0 && (num3 != 101041001 || num4 > 2)))
		{
			throw new InvalidDataException("Invalid Star Seal entry cost");
		}
		if (num4 > 0 && (int)Call(s, "GetBagItemCount", new object[1] { num3 }) < num4)
		{
			return Error("捕宠关卡门票不足，需要" + num4 + "张，未进入关卡");
		}
		JsonObject jsonObject5 = (JsonObject)Call(s, "CreateSinglePlayerCopyBeforeStarSeal", new object[1] { request });
		if (N(jsonObject5?["code"], -1) != 200)
		{
			return jsonObject5;
		}
		if (!(Field(s, "activeCopy") is JsonObject jsonObject6) || N(jsonObject6["mid"]) != num)
		{
			throw new InvalidOperationException("Star Seal encounter not created");
		}
		JsonArray jsonArray = jsonObject5["consume"] as JsonArray;
		if (jsonArray == null)
		{
			jsonArray = (JsonArray)(jsonObject5["consume"] = new JsonArray());
		}
		if (num4 > 0)
		{
			Call(s, "ConsumeBagItem", new object[2] { num3, num4 });
			jsonArray.Add(new JsonObject
			{
				["type"] = "item",
				["subType"] = num3,
				["count"] = num4
			});
			jsonObject6["__localStarSealPaid"] = new JsonObject
			{
				["itemId"] = num3,
				["count"] = num4
			};
			Call(s, "Save", Array.Empty<object>());
		}
		return jsonObject5;
	}
}
