using System;
using System.Reflection;
using System.Text.Json.Nodes;

internal static class StageSessionGuard
{

	private static object Field(object s, string n)
	{
		return s.GetType().GetField(n, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).GetValue(s);
	}

	private static int Number(JsonNode node, int fallback = -1)
	{
		int result;
		return (node != null && int.TryParse(node.ToString(), out result)) ? result : fallback;
	}

	private static JsonObject Error()
	{
		return new JsonObject
		{
			["code"] = 400,
			["msg"] = "关卡所属存档已变化，请重新进入关卡",
			["error"] = "关卡所属存档已变化，请重新进入关卡"
		};
	}

	private static JsonObject Owner(object s)
	{
		int num = (int)Field(s, "activeRecordIndex");
		JsonObject jsonObject = Field(s, "user") as JsonObject;
		JsonObject jsonObject2 = Field(s, "info") as JsonObject;
		if (!(jsonObject?["records"] is JsonArray jsonArray) || num < 0 || num >= jsonArray.Count || !(jsonObject2?["p1"] is JsonObject))
		{
			return null;
		}
		string text = jsonArray[num]?["_id"]?.ToString();
		if (string.IsNullOrEmpty(text))
		{
			return null;
		}
		string text2 = jsonArray[num]?["__dataId"]?.ToString();
		return new JsonObject
		{
			["slot"] = num,
			["recordId"] = text,
			["dataId"] = text2
		};
	}

	internal static bool Matches(object s)
	{
		JsonObject jsonObject = ((Field(s, "activeCopy") is JsonObject jsonObject2) ? jsonObject2["__localSaveOwner"] : null) as JsonObject;
		JsonObject jsonObject3 = Owner(s);
		return jsonObject3 != null && jsonObject != null && Number(jsonObject["slot"]) == Number(jsonObject3["slot"]) && jsonObject["recordId"]?.ToString() == jsonObject3["recordId"]?.ToString() && jsonObject["dataId"]?.ToString() == jsonObject3["dataId"]?.ToString();
	}

	private static JsonObject Original(object s, string type, string method, JsonObject payload)
	{
		return (JsonObject)s.GetType().Assembly.GetType(type).GetMethod(method, BindingFlags.Instance | BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic).Invoke(null, new object[2] { s, payload });
	}

	internal static JsonObject Create(object s, JsonObject payload)
	{
		JsonObject jsonObject = Owner(s);
		if (jsonObject == null)
		{
			return Error();
		}
		JsonObject jsonObject2 = Original(s, "StageContract", "CreateBeforeSessionGuard", payload);
		if (Number(jsonObject2?["code"]) == 200)
		{
			if (!(Field(s, "activeCopy") is JsonObject jsonObject3))
			{
				throw new InvalidOperationException("Encounter creation did not set activeCopy");
			}
			jsonObject3["__localSaveOwner"] = jsonObject;
		}
		return jsonObject2;
	}

	internal static JsonObject Sync(object s, JsonObject payload)
	{
		if (Field(s, "activeCopy") != null && !Matches(s))
		{
			return Error();
		}
		return Original(s, "StageContract", "SyncBeforeSessionGuard", payload);
	}

	internal static JsonObject Finish(object s, JsonObject payload)
	{
		if (Field(s, "activeCopy") != null && !Matches(s))
		{
			return Error();
		}
		return Original(s, "ProgressConsistency", "FinishBeforeSessionGuard", payload);
	}
}
