using System;
using System.Collections.Generic;
using System.Globalization;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class AutomaticWardrobe
{

	private static readonly Dictionary<string, string[]> Eligible = new Dictionary<string, string[]>(StringComparer.OrdinalIgnoreCase);

	private static int Number(JsonNode node, int fallback = 0)
	{
		if (node == null || !int.TryParse(node.ToString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
		{
			return fallback;
		}
		return result;
	}

	private static int Role(JsonObject info, string position)
	{
		int num = ((info[position] is JsonObject jsonObject) ? Number(jsonObject["charId"]) : 0);
		if (num < 2001)
		{
			return 0;
		}
		string text = num.ToString(CultureInfo.InvariantCulture);
		if (text.Length < 4)
		{
			return 0;
		}
		int num2 = text[3] - 48;
		if (num2 < 1 || num2 > 8)
		{
			return 0;
		}
		return num2;
	}

	private static bool SupportedPart(JsonNode part)
	{
		string text = ((part == null) ? "" : part.ToString());
		switch (text)
		{
		default:
			return text == "wardRobeTitle";
		case "wardRobeWeapon":
		case "wardRobeArmor":
		case "wardRobeHelmet":
		case "wardRobeWing":
			return true;
		}
	}

	private static bool Owned(JsonNode node)
	{
		if (!(node is JsonValue jsonValue))
		{
			return false;
		}
		if (jsonValue.TryGetValue<bool>(out var value))
		{
			return value;
		}
		if (jsonValue.TryGetValue<int>(out var value2))
		{
			return value2 == 1;
		}
		if (jsonValue.TryGetValue<string>(out string value3))
		{
			if (!(value3 == "true"))
			{
				return value3 == "1";
			}
			return true;
		}
		return false;
	}

	private static JsonObject Table(GameState state)
	{
		return (JsonObject)typeof(AutomaticWardrobe).Assembly.GetType("FullMallContract", throwOnError: true).GetMethod("Table", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[2] { state, "WardRobe" });
	}

	private static string[] ApplicableIds(GameState state, int first, int second)
	{
		string text = (string)state.GetType().GetField("featureConfigRoot", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(state);
		string key = text + "|" + first.ToString(CultureInfo.InvariantCulture) + "|" + second.ToString(CultureInfo.InvariantCulture);
		string[] value;
		lock (Eligible)
		{
			if (Eligible.TryGetValue(key, out value))
			{
				return value;
			}
		}
		List<string> list = new List<string>();
		bool flag = first != 0 && second != 0;
		foreach (KeyValuePair<string, JsonNode> item in Table(state))
		{
			if (item.Value is JsonObject jsonObject && SupportedPart(jsonObject["wardRobePart"]))
			{
				int num = Number(jsonObject["roleConditions"]);
				if ((num == 0 || num == first || num == second) && (Number(jsonObject["isDoublePlayer"]) == 0 || flag) && int.TryParse((jsonObject["id"] == null) ? item.Key : jsonObject["id"].ToString(), NumberStyles.Integer, CultureInfo.InvariantCulture, out var result) && result > 0)
				{
					list.Add(result.ToString(CultureInfo.InvariantCulture));
				}
			}
		}
		value = list.ToArray();
		lock (Eligible)
		{
			if (Eligible.TryGetValue(key, out var value2))
			{
				return value2;
			}
			Eligible.Add(key, value);
			return value;
		}
	}

	internal static int Ensure(GameState state)
	{
		JsonObject jsonObject = (JsonObject)state.GetType().GetField("info", BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(state);
		if (jsonObject == null)
		{
			return 0;
		}
		int num = Role(jsonObject, "p1");
		int num2 = Role(jsonObject, "p2");
		if (num == 0 && num2 == 0)
		{
			return 0;
		}
		JsonObject jsonObject2 = jsonObject["wardRobe"] as JsonObject;
		int num3 = 0;
		string[] array = ApplicableIds(state, num, num2);
		foreach (string propertyName in array)
		{
			if (jsonObject2 == null || !Owned(jsonObject2[propertyName]))
			{
				if (jsonObject2 == null)
				{
					jsonObject2 = (JsonObject)(jsonObject["wardRobe"] = new JsonObject());
				}
				jsonObject2[propertyName] = true;
				num3++;
			}
		}
		return num3;
	}

	internal static void BeforeSave(GameState state)
	{
		Ensure(state);
	}
}
