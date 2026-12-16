using System;
using System.Globalization;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class StarCaptureContract
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] args)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, args);
	}

	private static object Helper(object s, string type, string method, object[] args)
	{
		return s.GetType().Assembly.GetType(type, throwOnError: true).GetMethod(method, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, args);
	}

	private static int N(JsonNode node, int fallback = 0)
	{
		int result;
		return (node != null && int.TryParse(node.ToString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out result)) ? result : fallback;
	}

	private static string S(JsonNode node)
	{
		return (node == null) ? "" : node.ToString();
	}

	private static JsonObject Error(string message)
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = message,
			["error"] = message
		};
	}

	private static bool IsStar(int id)
	{
		return (id >= 10001 && id <= 10004) || (id >= 10011 && id <= 10014);
	}

	private static double Rate(string value)
	{
		if (!double.TryParse(value, NumberStyles.Float, CultureInfo.InvariantCulture, out var result) || double.IsNaN(result) || double.IsInfinity(result) || result < 0.0 || result > 1.0)
		{
			throw new InvalidOperationException("Invalid configured pet capture rate");
		}
		return result;
	}

	internal static JsonObject Capture(object state, JsonObject payload)
	{
		if (!(Field(state, "activeCopy") is JsonObject jsonObject) || !IsStar(N(jsonObject["mid"])))
		{
			return (JsonObject)Call(state, "CapturePetBeforeStarCapture", new object[1] { payload });
		}
		if (!(bool)Helper(state, "StageSessionGuard", "Matches", new object[1] { state }))
		{
			return Error("关卡所属存档已变化，请重新进入关卡");
		}
		int num = N(payload?["petId"]);
		int num2 = N(payload?["itemId"]);
		if (num <= 0 || num2 <= 0)
		{
			return Error("捕捉目标或道具无效");
		}
		JsonObject jsonObject2 = (JsonObject)Helper(state, "MarketplaceSpecialGrant", "Table", new object[2] { state, "LocalStarCapture" });
		JsonArray jsonArray = ((jsonObject2["stages"]?[N(jsonObject["mid"]).ToString(CultureInfo.InvariantCulture)] is JsonObject jsonObject3) ? jsonObject3["targets"] : null) as JsonArray;
		int num3 = 0;
		if (jsonArray != null)
		{
			foreach (JsonNode item in jsonArray)
			{
				if (item is JsonObject jsonObject4 && N(jsonObject4["canCatch"]) == 1 && N(jsonObject4["petId"]) == num)
				{
					num3 = checked(num3 + Math.Max(0, N(jsonObject4["count"])));
				}
			}
		}
		if (num3 <= 0)
		{
			return Error("此关卡没有该可捕捉灵宠");
		}
		string propertyName = num.ToString(CultureInfo.InvariantCulture);
		JsonObject jsonObject5 = jsonObject["__localStarCaptures"] as JsonObject;
		int num4 = Math.Max(0, N(jsonObject5?[propertyName]));
		if (num4 >= num3)
		{
			return Error("本场该灵宠已捕捉，请重新挑战");
		}
		JsonObject jsonObject6 = jsonObject2["rules"]?[propertyName] as JsonObject;
		JsonObject jsonObject7 = jsonObject2["items"]?[num2.ToString(CultureInfo.InvariantCulture)] as JsonObject;
		if (jsonObject6 == null || jsonObject7 == null || N(jsonObject7["propType"]) != 1017 || N(jsonObject7["isBattle"]) != 1 || N(jsonObject7["isConsume"]) != 1)
		{
			return Error("该道具不能用于此次捕捉");
		}
		string[] array = S(jsonObject6["catchPropId"]).Split(';');
		string[] array2 = S(jsonObject6["catchSuccRate"]).Split(';');
		string[] array3 = S(jsonObject6["catchUpQualityRate"]).Split(';');
		int num5 = Array.IndexOf(array, num2.ToString(CultureInfo.InvariantCulture));
		if (num5 < 0)
		{
			return Error("请使用与该灵宠对应的捕捉葫芦");
		}
		if (array.Length != array2.Length || array.Length != array3.Length)
		{
			throw new InvalidOperationException("Invalid pet capture probability configuration");
		}
		double num6 = Rate(array2[num5]);
		double num7 = Rate(array3[num5]);
		int num8 = N(jsonObject6["catchTargetId"]);
		int num9 = N(jsonObject6["UpQualityTargetId"]);
		if (num8 <= 0 || num9 <= 0)
		{
			throw new InvalidOperationException("Invalid configured capture target");
		}
		if ((int)Call(state, "GetBagItemCount", new object[1] { num2 }) < 1)
		{
			return Error("捕捉葫芦不足");
		}
		string text = (string)Helper(state, "MarketplaceSpecialGrant", "CanGrant", new object[4] { state, "pet", num8, 1 });
		if (text != null)
		{
			return Error(text);
		}
		if (num7 > 0.0)
		{
			text = (string)Helper(state, "MarketplaceSpecialGrant", "CanGrant", new object[4] { state, "pet", num9, 1 });
			if (text != null)
			{
				return Error(text);
			}
		}
		bool flag = Random.Shared.NextDouble() < num6;
		int num10 = ((flag && Random.Shared.NextDouble() < num7) ? num9 : num8);
		Call(state, "ConsumeBagItem", new object[2] { num2, 1 });
		JsonArray jsonArray2 = new JsonArray();
		JsonObject jsonObject8 = new JsonObject();
		jsonObject8["code"] = 200;
		jsonObject8["success"] = (flag ? 1 : 0);
		jsonObject8["consume"] = new JsonArray(new JsonObject
		{
			["type"] = "item",
			["subType"] = num2,
			["count"] = 1
		});
		jsonObject8["give"] = jsonArray2;
		JsonObject jsonObject9 = jsonObject8;
		if (flag)
		{
			JsonObject jsonObject10 = (JsonObject)Helper(state, "MarketplaceSpecialGrant", "Grant", new object[3] { state, "pet", num10 });
			jsonArray2.Add(jsonObject10);
			jsonObject9["entityId"] = S(jsonObject10["entityId"]);
			jsonObject9["pet"] = jsonObject10["data"]?.DeepClone();
			if (jsonObject5 == null)
			{
				jsonObject5 = (JsonObject)(jsonObject["__localStarCaptures"] = new JsonObject());
			}
			jsonObject5[propertyName] = num4 + 1;
		}
		else
		{
			jsonObject9["msg"] = "捕捉失败";
			jsonObject9["error"] = "捕捉失败";
		}
		Call(state, "Save", Array.Empty<object>());
		return jsonObject9;
	}
}
