using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json.Nodes;

internal static class StageContract
{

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

	private static JsonObject Table(GameState s, string n) =>
		s.Config.Server(n);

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

	internal static int ScaleCount(GameState s, int mid, int monster, int count)
	{
		var value = s.Stages.SpawnRules;
		if (value == null || N(value["mid"]) != mid || !Has(value["monsters"], monster))
		{
			return count;
		}
		return checked(count * N(value["count"], 1));
	}

	private static bool Instant(GameState s, JsonNode drop)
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

	internal static JsonObject StartWithSpawnRules(GameState P_0, JsonObject P_1)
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
		P_0.Stages.SpawnRules = jsonObject2;
		try
		{
			JsonObject jsonObject3 = P_0.Stages.StartSession(P_1);
			if (N(jsonObject3["code"]) == 200 && P_0.activeCopy is JsonObject)
			{
				(P_0.activeCopy)["localStage"] = jsonObject2.DeepClone();
				jsonObject3["localStage"] = jsonObject2.DeepClone();
			}
			return jsonObject3;
		}
		finally
		{
			P_0.Stages.SpawnRules = null;
		}
	}

	internal static JsonObject SyncBattleDrop(GameState P_0, JsonObject P_1)
	{
		JsonObject jsonObject = P_0.activeCopy as JsonObject;
		if (!(jsonObject?["drops"] is JsonArray jsonArray))
		{
			return P_0.Stages.ClaimDrop(P_1);
		}
		int num = StageModule.DecodeDropIndex(P_1, jsonObject, jsonArray.Count);
		if (num < 0 || num >= jsonArray.Count || !Instant(P_0, jsonArray[num]))
		{
			return P_0.Stages.ClaimDrop(P_1);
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
				P_0.Save();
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

	internal static JsonObject SettleBattleDrops(GameState P_0, JsonObject P_1)
	{
		JsonObject jsonObject = P_0.activeCopy as JsonObject;
		if (!(jsonObject?["drops"] is JsonArray jsonArray))
		{
			return P_0.Stages.SettleSession(P_1);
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
			JsonObject jsonObject2 = P_0.Stages.SettleSession(P_1);
			if (N(jsonObject2["code"]) != 200)
			{
				jsonObject["claimed"] = value;
			}
			return jsonObject2;
		}
		catch
		{
			if (P_0.activeCopy is JsonObject jsonObject3)
			{
				jsonObject3["claimed"] = value;
			}
			throw;
		}
	}

}
