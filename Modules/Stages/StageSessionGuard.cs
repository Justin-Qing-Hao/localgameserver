using System;
using System.Text.Json.Nodes;

/// <summary>创建战斗时绑定档位、角色记录和数据编号。拾取和结算前逐项复核，防止同一档位换角后收到旧奖励。</summary>
internal static class StageSessionGuard
{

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

	private static JsonObject Owner(GameState s)
	{
		int num = s.activeRecordIndex;
		JsonObject jsonObject = s.user as JsonObject;
		JsonObject jsonObject2 = s.info as JsonObject;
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

	internal static bool Matches(GameState s)
	{
		JsonObject jsonObject = ((s.activeCopy is JsonObject jsonObject2) ? jsonObject2["__localSaveOwner"] : null) as JsonObject;
		JsonObject jsonObject3 = Owner(s);
		return jsonObject3 != null && jsonObject != null && Number(jsonObject["slot"]) == Number(jsonObject3["slot"]) && jsonObject["recordId"]?.ToString() == jsonObject3["recordId"]?.ToString() && jsonObject["dataId"]?.ToString() == jsonObject3["dataId"]?.ToString();
	}

	internal static JsonObject Create(GameState s, JsonObject payload)
	{
		JsonObject jsonObject = Owner(s);
		if (jsonObject == null)
		{
			return Error();
		}
		JsonObject jsonObject2 = StageContract.StartWithSpawnRules(s, payload);
		if (Number(jsonObject2?["code"]) == 200)
		{
			if (!(s.activeCopy is JsonObject jsonObject3))
			{
				throw new InvalidOperationException("Encounter creation did not set activeCopy");
			}
			jsonObject3["__localSaveOwner"] = jsonObject;
		}
		return jsonObject2;
	}

	internal static JsonObject Sync(GameState s, JsonObject payload)
	{
		if (s.activeCopy != null && !Matches(s))
		{
			return Error();
		}
		return StageContract.SyncBattleDrop(s, payload);
	}

	internal static JsonObject Finish(GameState s, JsonObject payload)
	{
		if (s.activeCopy != null && !Matches(s))
		{
			return Error();
		}
		return ProgressConsistency.SettleProgress(s, payload);
	}
}
