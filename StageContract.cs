using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class StageContract
{

	private static Dictionary<object, JsonObject> pending = new Dictionary<object, JsonObject>();

	private static Dictionary<string, JsonObject> tables = new Dictionary<string, JsonObject>();

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static object Call(object s, string n, object[] a)
	{
		return s.GetType().GetMethod(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(s, a);
	}

	private static int N(JsonNode n, int d = 0)
	{
		int result;
		return (n != null && int.TryParse(n.ToString(), out result)) ? result : d;
	}

	private static double D(JsonNode n, double d = 1.0)
	{
		double result;
		return (n != null && double.TryParse(n.ToString(), NumberStyles.Float, CultureInfo.InvariantCulture, out result)) ? result : d;
	}

	private static string S(JsonNode n)
	{
		return (n == null) ? "" : n.ToString();
	}

	private static JsonObject Error(string msg)
	{
		return new JsonObject
		{
			["code"] = 400,
			["error"] = msg,
			["msg"] = msg
		};
	}

	private static JsonObject Table(object s, string n)
	{
		string text = RuntimeRepair.TablePath((string)Field(s, "featureConfigRoot"), n + ".json");
		lock (tables)
		{
			if (tables.TryGetValue(text, out var value))
			{
				return value;
			}
			string json = (string)s.GetType().Assembly.GetType("ConfigFiles").GetMethod("ReadAllText", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[1] { text });
			if (!(JsonNode.Parse(json) is JsonObject jsonObject))
			{
				throw new InvalidDataException("Missing configuration: " + n);
			}
			tables.Add(text, jsonObject);
			return jsonObject;
		}
	}

	private static bool Has(JsonNode list, int value)
	{
		if (list is JsonArray)
		{
			foreach (JsonNode item in (JsonArray)list)
			{
				if (N(item) == value)
				{
					return true;
				}
			}
		}
		return false;
	}

	internal static JsonObject Create(object s, JsonObject p)
	{
		return StageSessionGuard.Create(s, p);
	}

	internal static int ScaleCount(object s, int mid, int monster, int count)
	{
		JsonObject value;
		lock (pending)
		{
			if (!pending.TryGetValue(s, out value))
			{
				return count;
			}
		}
		if (N(value["mid"]) != mid || !Has(value["monsters"], monster))
		{
			return count;
		}
		return checked(count * N(value["count"], 1));
	}

	private static bool Instant(object s, JsonNode drop)
	{
		if (drop == null || S(drop["type"]) != "item")
		{
			return false;
		}
		JsonNode jsonNode = Table(s, "Prop")[S(drop["subType"])];
		if (jsonNode == null || N(jsonNode["propType"]) != 1014 || N(jsonNode["isBattle"]) != 0 || N(jsonNode["isUse"]) != 0)
		{
			return false;
		}
		string text = S(jsonNode["attributeT1"]);
		int result;
		switch (text)
		{
		default:
			result = ((text == "mpMax") ? 1 : 0);
			break;
		case "hp":
		case "mp":
		case "hpMax":
			result = 1;
			break;
		}
		return (byte)result != 0;
	}

	internal static JsonObject Sync(object s, JsonObject p)
	{
		return StageSessionGuard.Sync(s, p);
	}

	internal static JsonObject Finish(GameState s, JsonObject p)
	{
		return DailyHandlerContract.Finish(s, p);
	}

	internal static JsonObject CreateBeforeSessionGuard(object P_0, JsonObject P_1)
	{
		int value = 1;
		double value2 = 1.0;
		if (P_1.ContainsKey("localCount") && (!(P_1["localCount"] is JsonValue) || !((JsonValue)P_1["localCount"]).TryGetValue<int>(out value)))
		{
			return Error("小怪数量参数无效");
		}
		if (P_1.ContainsKey("localSpeed") && (!(P_1["localSpeed"] is JsonValue) || !((JsonValue)P_1["localSpeed"]).TryGetValue<double>(out value2) || double.IsNaN(value2) || double.IsInfinity(value2)))
		{
			return Error("出怪速度参数无效");
		}
		if (value != 1 && value != 2 && value != 3)
		{
			return Error("小怪数量只支持1、2、3倍");
		}
		if (value2 != 1.0 && value2 != 1.5 && value2 != 2.0)
		{
			return Error("出怪速度只支持1、1.5、2倍");
		}
		int num = N(P_1["mid"], 11);
		JsonObject jsonObject = Table(P_0, "LocalStageRules")["stages"]?[num.ToString()] as JsonObject;
		if (jsonObject == null)
		{
			value = 1;
			value2 = 1.0;
		}
		JsonObject jsonObject2 = new JsonObject
		{
			["mid"] = num,
			["count"] = value,
			["speed"] = value2,
			["monsters"] = jsonObject?["monsters"]?.DeepClone(),
			["waves"] = jsonObject?["waves"]?.DeepClone()
		};
		lock (pending)
		{
			pending[P_0] = jsonObject2;
		}
		try
		{
			JsonObject jsonObject3 = (JsonObject)Call(P_0, "CreateSinglePlayerCopyBeforeStageFix", new object[1] { P_1 });
			if (N(jsonObject3["code"]) == 200 && Field(P_0, "activeCopy") is JsonObject)
			{
				((JsonObject)Field(P_0, "activeCopy"))["localStage"] = jsonObject2.DeepClone();
				jsonObject3["localStage"] = jsonObject2.DeepClone();
			}
			return jsonObject3;
		}
		finally
		{
			lock (pending)
			{
				pending.Remove(P_0);
			}
		}
	}

	internal static JsonObject SyncBeforeSessionGuard(object P_0, JsonObject P_1)
	{
		JsonObject jsonObject = Field(P_0, "activeCopy") as JsonObject;
		if (!(jsonObject?["drops"] is JsonArray jsonArray))
		{
			return (JsonObject)Call(P_0, "SyncDropInfoBeforeStageFix", new object[1] { P_1 });
		}
		int num = (int)P_0.GetType().GetMethod("DecodeDropIndex", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[3] { P_1, jsonObject, jsonArray.Count });
		if (num < 0 || num >= jsonArray.Count || !Instant(P_0, jsonArray[num]))
		{
			return (JsonObject)Call(P_0, "SyncDropInfoBeforeStageFix", new object[1] { P_1 });
		}
		JsonNode value = jsonObject["claimed"]?.DeepClone();
		JsonArray jsonArray2 = jsonObject["claimed"] as JsonArray;
		if (jsonArray2 == null)
		{
			jsonArray2 = (JsonArray)(jsonObject["claimed"] = new JsonArray());
		}
		if (!Has(jsonArray2, num))
		{
			jsonArray2.Add(num);
			try
			{
				Call(P_0, "Save", Array.Empty<object>());
			}
			catch
			{
				jsonObject["claimed"] = value;
				throw;
			}
		}
		return new JsonObject
		{
			["code"] = 200,
			["give"] = new JsonArray()
		};
	}

	internal static JsonObject FinishBeforeActivityChallenge(object P_0, JsonObject P_1)
	{
		JsonObject jsonObject = Field(P_0, "activeCopy") as JsonObject;
		if (!(jsonObject?["drops"] is JsonArray jsonArray))
		{
			return (JsonObject)Call(P_0, "FinishCopyBeforeStageFix", new object[1] { P_1 });
		}
		JsonNode value = jsonObject["claimed"]?.DeepClone();
		JsonArray jsonArray2 = jsonObject["claimed"] as JsonArray;
		if (jsonArray2 == null)
		{
			jsonArray2 = (JsonArray)(jsonObject["claimed"] = new JsonArray());
		}
		for (int i = 0; i < jsonArray.Count; i++)
		{
			if (Instant(P_0, jsonArray[i]) && !Has(jsonArray2, i))
			{
				jsonArray2.Add(i);
			}
		}
		try
		{
			JsonObject jsonObject2 = (JsonObject)Call(P_0, "FinishCopyBeforeStageFix", new object[1] { P_1 });
			if (N(jsonObject2["code"]) != 200)
			{
				jsonObject["claimed"] = value;
			}
			return jsonObject2;
		}
		catch
		{
			if (Field(P_0, "activeCopy") is JsonObject jsonObject3)
			{
				jsonObject3["claimed"] = value;
			}
			throw;
		}
	}

	internal static JsonObject FinishBeforeLocalDaily(object P_0, JsonObject P_1)
	{
		return ActivityChallengeContract.Finish(P_0, P_1);
	}
}
