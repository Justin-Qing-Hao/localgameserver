using System;
using System.Globalization;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject DispatchBase(string route, JsonObject payload)
	{
		if (moduleRoutes.TryGetValue(route, out var action)) return action(payload);

		switch (route)
		{
		case "connector.roleHandler.createRecord":
		case "connector.roleHandler.deleteRecord":
		case EntryRoute:
			// 新建角色还需写入剧情标记。只有通过角色校验的入档请求才会切换当前存档。
			return StoryPrototype.PrepareRecord(ExtraRecords.TryRoute(this, route, payload), this, route, payload)
				?? EnterRecord(payload);
		case "scene.recordHandler.renameLocalRecord":
			return GiftNicknameContract.Route(this, route, payload);
		case "scene.localAdminHandler.save":
			return StoryPrototype.ManualSave(this);
		case "scene.activityHandler.setActivityClose":
		{
			int id = ReadInt(payload, "id", -1);
			int state = ReadInt(payload, "state", -1);
			if (id < 1 || state is not (0 or 1))
				return Error(400, "无效的提醒设置");
			if (user["records"] is not JsonArray records || activeRecordIndex < 0 ||
				activeRecordIndex >= records.Count || records[activeRecordIndex] is not JsonObject record)
				return Error(400, "请先进入存档");
			if (record["actOpen"] is not JsonObject settings)
				record["actOpen"] = settings = new JsonObject();
			settings[id.ToString(CultureInfo.InvariantCulture)] = state;
			Save();
			return new JsonObject { ["code"] = 200, ["id"] = id, ["state"] = state };
		}
		case "scene.activityHandler.getRechargeActivityReward":
			return FirstRecharge.Claim(this, payload);
		case "gate.gateHandler.queryEntry":
			return new JsonObject
			{
				["code"] = 200,
				["host"] = "127.0.0.1",
				["port"] = 3010
			};
		case "connector.entryHandler.auth":
			return new JsonObject
			{
				["code"] = 200,
				["user"] = user.DeepClone()
			};
		case "connector.roleHandler.getUserInfo":
			return new JsonObject
			{
				["code"] = 200,
				["user"] = user.DeepClone()
			};
		case "scene.userHandler.saveClientStore":
			SaveClientStore(payload);
			Save();
			return new JsonObject { ["code"] = 200 };
		case "scene.userHandler.enterScene":
			return EnterScene(payload);
		case "scene.playerHandler.enterScene":
			return EnterScene(payload);
		case "scene.userHandler.clientClick":
			return new JsonObject { ["code"] = 200 };
		case "scene.userHandler.getCurDateTime":
		{
			long num = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
			return new JsonObject
			{
				["code"] = 200,
				["serverTime"] = num,
				["time"] = num
			};
		}
		case "scene.mailHandler.getAllMail":
			return new JsonObject
			{
				["code"] = 200,
				["mails"] = new JsonArray(),
				["list"] = new JsonArray()
			};
		case "scene.activityHandler.getDouble11Data":
			return new JsonObject
			{
				["code"] = 200,
				["open"] = false,
				["enabled"] = false
			};
		case "scene.activityHandler.getAllMyInvite":
			return new JsonObject
			{
				["code"] = 200,
				["list"] = new JsonArray()
			};
		case "scene.activityHandler.getResetActivityReward":
			return new JsonObject
			{
				["code"] = 200,
				["rewards"] = new JsonArray(),
				["received"] = false
			};
		case "scene.apprenticeshipHandler.getApprenticeshipSimpleData":
			return new JsonObject
			{
				["code"] = 200,
				["hasMaster"] = false,
				["hasApprentice"] = false
			};
		case "scene.petWorldCupHandler.getWorldCupConfig":
			return new JsonObject
			{
				["code"] = 200,
				["open"] = false,
				["enabled"] = false,
				["pets"] = new JsonArray()
			};
		case "copy.copyHandler.enter":
			return new JsonObject
			{
				["code"] = 200,
				["info"] = new JsonObject { ["sendKeyFrameNum"] = 2 }
			};
		case "copy.copyHandler.battleExit":
		case "copy.copyHandler.loadComplete":
		case "copy.copyHandler.keyOperation":
		case "copy.copyHandler.ping":
			return new JsonObject { ["code"] = 200 };
		default:
			return HandleLocalEntityRoute(route, payload);
		}
	}

	private JsonObject HandleLocalEntityRoute(string route, JsonObject payload)
	{
		if (route.StartsWith("scene.petHandler.", StringComparison.Ordinal))
		{
			if (route.EndsWith("save", StringComparison.OrdinalIgnoreCase) || route.EndsWith("update", StringComparison.OrdinalIgnoreCase))
			{
				Save();
			}
			return new JsonObject
			{
				["code"] = 200,
				["pet"] = info["p1"]?["equipments"]?["pet"]?.DeepClone()
			};
		}
		if (route.StartsWith("scene.activityHandler.", StringComparison.Ordinal) || route.StartsWith("scene.dungeonHandler.", StringComparison.Ordinal))
		{
			return new JsonObject
			{
				["code"] = 200,
				["open"] = false,
				["enabled"] = false,
				["list"] = new JsonArray(),
				["rewards"] = new JsonArray()
			};
		}
		return new JsonObject { ["code"] = 200 };
	}
}
