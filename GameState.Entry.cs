using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	/// <summary>所有游戏请求共用的访问检查、状态锁、异常回滚和响应修正。</summary>
	internal JsonObject Handle(string route, JsonObject payload)
	{
		if (CheckRouteAccess(route) is JsonObject unavailable) return unavailable;
		JsonObject reply;
		lock (stateGate)
		{
			if (Stages.CheckCopyAccess(route, payload) is JsonObject blocked) return blocked;
			var previousUser = user.DeepClone().AsObject();
			var previousInfo = info.DeepClone().AsObject();
			var snapshot = RuntimeStateGuard.Capture(this);
			try
			{
				int stage = activeCopy == null ? 0 : ReadInt(activeCopy, "mid", 0);
				reply = DispatchRequest(route, payload);
				if (route == EntryRoute && reply["info"] is JsonObject entered)
					PrepareEntryResponse(entered);
				if (ReadInt(reply, "code", 0) == 200 && (route.StartsWith("scene.wingHandler.", StringComparison.Ordinal)
					|| route.StartsWith("scene.equipSecondHandler.", StringComparison.Ordinal)))
				{
					var power = GiftHandlerContract.Power(this);
					reply["power"] = power["power"].DeepClone();
					reply["fightPower"] = power["fightPower"].DeepClone();
				}
				snapshot.Complete(this, route, reply);
				if (ReadInt(reply, "code", 0) == 200) Stages.CompleteStageRequest(route, stage, reply);
			}
			catch (Exception error)
			{
				RuntimeRepair.LogException(error);
				user = previousUser;
				info = previousInfo;
				snapshot.Restore(this);
				DiagnosticLog.Write("[state] rolled back route=" + route + ": " + error.Message);
				try { Save(); }
				catch (Exception saveError)
				{
					RuntimeRepair.LogException(saveError);
					DiagnosticLog.Write("[state] rollback save failed: " + saveError.Message);
				}
				reply = Error(500, "请求失败，未完成本次操作。详情已记录到本地诊断日志。");
			}
		}
		var response = WingClientFix.Prepare(reply);
		if (response?["code"]?.ToString() == "200")
			WingClientFix.SetFeatherPower(this, response);
		return response;
	}

	private static JsonObject CheckRouteAccess(string route)
	{
		if (route is not ("scene.localAdminHandler.save" or "scene.dailyHandler.getLocalDaily"
             or "scene.petHandler.getLocalPetTrial" or "scene.petHandler.finishLocalPetTrial" or "scene.petHandler.abandonLocalPetTrial") &&
			(route.StartsWith("scene.local", StringComparison.Ordinal) ||
			 route.StartsWith("scene.demonTowerHandler.", StringComparison.Ordinal) ||
			 route.StartsWith("scene.rebirthTowerHandler.", StringComparison.Ordinal) ||
			 route.StartsWith("scene.gmHandler.", StringComparison.Ordinal) ||
			 route.StartsWith("scene.userMazeHandler.", StringComparison.Ordinal) ||
			 route.Contains("Local", StringComparison.Ordinal) && !route.StartsWith("scene.recordHandler.", StringComparison.Ordinal) ||
			 route is "scene.copyHandler.getHaloReward" or "scene.haloHandler.buyHaloRewardCnt"
			 or "scene.haloHandler.getDungeonId" or "scene.haloHandler.getHaloDungeonLog"))
			return Error(400, "该功能已关闭");
		if (IsOnlineRoute(route))
		{
			const string message = "单机版不支持联机玩法";
			return new JsonObject { ["code"] = 400, ["error"] = message, ["msg"] = message };
		}
		return null;
	}

	private void PrepareEntryResponse(JsonObject entered)
	{
		Pets.RepairBagElves(entered);
		foreach(var source in new[]{info,entered})
		{
			foreach(string key in new[]{"p1","p2"})
				if(source[key]?["equipments"]?["amulet"] is JsonObject relic) RelicLifecycle.Refresh(this,relic);
			if(source["bag"]?["magicWeapon"] is JsonObject relics)
				foreach(var pair in relics) RelicLifecycle.Refresh(this,pair.Value as JsonObject);
		}
		RefreshHalos();
		entered["halo"] = info["halo"].DeepClone();
		Pets.SyncPetBonuses(entered);
		entered["everyDaySetting"] = Equipment.WashDay().DeepClone();
		Shop.PrepareEntry(entered);
		// 翅膀激活的被动加成与当前穿戴的翅膀无关。
		var scores = GiftHandlerContract.Power(this);
		entered["power"] = scores["power"].DeepClone();
		foreach (string slot in new[]{"p1","p2"})
		{
			if (entered[slot] is not JsonObject player || info[slot] is not JsonObject role) continue;
			player["fightPower"] = scores[slot].DeepClone();
			foreach (string key in PowerAttributeNames)
			{
				double passive = WingActivationAttribute(key) + FairyHaloBonus(role,key);
				if (passive != 0) player[key] = ReadDouble(role,key,0) + passive;
			}
		}
	}

	private static bool IsOnlineRoute(string route)
	{
		int end = route.LastIndexOf('.');
		return end > 0 && route[..end] is
			"room.waitingRoomHandler" or "room.petPvpRoomHandler" or "copy.copyHandler" or
			"scene.arenaHandler" or "scene.petArenaHandler" or "scene.petPvpHandler" or
			"scene.petWorldCupHandler" or "scene.worldBossHandler" or "scene.pvpHandler" or
			"scene.pvp2Handler" or "scene.socialHandler" or "social.socialHandler" or
			"scene.leagueHandler" or "scene.leagueBossHandler" or "league.leagueHandler" or
			"leagueWar.leagueWarHandler" or "scene.apprenticeshipHandler" or "petMate.petMateHandler"
			|| route is "scene.copyHandler.enterArena" or "scene.gardenHandler.getFriendGardenInfo"
				or "scene.petHandler.cancelMateApply" or "scene.petHandler.finishMate"
				or "scene.petHandler.getRecommendMate" or "scene.petHandler.mateApply";
	}

	private JsonObject EnterScene(JsonObject payload)
	{
		return HeartLifecycle.EnterScene(this, payload);
	}

	private void SaveClientStore(JsonObject payload)
	{
		ProgressConsistency.SaveClientStore(this, payload);
	}

	internal JsonObject ApplyDropGive(JsonObject drop) => Rewards.GrantDrop(drop);

	internal void AddRoleExperience(JsonObject p1, int amount)
	{
		if (amount <= 0)
		{
			return;
		}
		int i = Math.Clamp(ReadInt(p1, "level", 1), 1, MaxRoleLevel);
		int num = Math.Max(0, ReadInt(p1, "exp", 0));
		num = checked(num + amount);
		for (; i < MaxRoleLevel; i++)
		{
			int upgradeExp = expCatalog.GetUpgradeExp(i);
			if (upgradeExp <= 0 || num < upgradeExp)
			{
				break;
			}
			num -= upgradeExp;
		}
		p1["level"] = i;
		p1["exp"] = num;
		p1["expMax"] = expCatalog.GetUpgradeExp(i);
		NormalizeRoleExperience(p1);
	}

	private void NormalizeRoleExperience(JsonObject p1)
	{
		SkillLifecycle.NormalizeExperience(this, p1);
	}

	internal static uint StableHash(params int[] values)
	{
		uint num = 2166136261u;
		for (int i = 0; i < values.Length; i++)
		{
			uint num2 = (uint)values[i];
			num ^= num2;
			num *= 16777619;
			num ^= num2 >> 16;
			num *= 16777619;
		}
		if (num != 0)
		{
			return num;
		}
		return 1u;
	}

	private JsonObject EnterRecord(JsonObject payload)
	{
		// 账号级钱包：切档时各存档位的账号快照会覆盖 user，这里先取后用，保证充值对所有存档生效
		JsonObject wallet = AccountWallet.Capture(this);
		pendingMagicWeapon = null;
		pendingMagicWeaponEntityId = string.Empty;
		ExtraRecords.BeforeEnter(this, payload);
		CleanTitles();
		int value = ReadInt(payload, "index", 0);
		value = (activeRecordIndex = Math.Clamp(value, 0, 15));
		JsonObject jsonObject = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = jsonObject;
		SaveActiveRoleLoadout(jsonObject);
		int num = ExtraRecords.RoleFor(this, value);
		if (!RestoreRoleLoadout(jsonObject, num))
		{
			ApplyRoleLoadout(jsonObject, num);
		}
		NormalizePetMountState();
		NormalizeForgeEquipmentTree(jsonObject["equipments"]?.AsObject());
		SaveActiveRoleLoadout(jsonObject);
		StoryPrototype.OnEnter(this, jsonObject);
		// 新角色的剧情初始化会重建货币和光环字段，必须在其完成后恢复整个账户钱包。
		AccountWallet.Restore(this, wallet);
		Stages.RestoreStageProgress();
		Stages.RefreshStageDay();
		UpdateActiveRecordSummary(jsonObject);
		info["sceneId"] = 1;
		info["serverTime"] = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["info"] = BuildClientEntryInfo()
		};
	}

	private JsonObject BuildClientEntryInfo()
	{
		JsonObject jsonObject = CollectionBonus.Entry(this);
		FirstRecharge.Decorate(this, jsonObject);
		Stages.StageCounters(jsonObject);
		jsonObject["sweepEnergy"]=ReadInt(info,"sweepEnergy",0);
		return jsonObject;
	}

	internal JsonArray BuildClientQuestSnapshot()
	{
		JsonArray jsonArray = ((info["task"]?["quest"] as JsonArray) ?? (info["quest"] as JsonArray))?.DeepClone().AsArray() ?? new JsonArray();
		if (ShouldBridgeLegacyWingTask() && !jsonArray.Any((JsonNode node) => node is JsonObject obj && ReadInt(obj, "id", 0) == 1))
		{
			jsonArray.Add(new JsonObject
			{
				["id"] = 1,
				["status"] = 3,
				["taskClass"] = 0,
				["progress"] = new JsonObject()
			});
		}
		return jsonArray;
	}

	private JsonObject BuildClientTaskSnapshot()
	{
		JsonObject jsonObject = info["task"]?.AsObject();
		JsonObject jsonObject2 = jsonObject?.DeepClone().AsObject() ?? new JsonObject();
		if (!(jsonObject2["curTasks"] is JsonArray))
		{
			jsonObject2["curTasks"] = new JsonArray();
		}
		if (!(jsonObject2["dailyTasks"] is JsonArray))
		{
			jsonObject2["dailyTasks"] = new JsonArray();
		}
		if (!(jsonObject2["moduleNoticeTask"] is JsonObject))
		{
			jsonObject2["moduleNoticeTask"] = new JsonObject();
		}
		if (jsonObject2["dailyTasksNum"] == null)
		{
			jsonObject2["dailyTasksNum"] = 0;
		}
		if (!(jsonObject2["oldTasks"] is JsonArray))
		{
			JsonArray jsonArray = new JsonArray();
			if (jsonObject?["quest"] is JsonArray source)
			{
				foreach (JsonObject item in source.OfType<JsonObject>())
				{
					if (ReadInt(item, "status", 0) >= 3)
					{
						int num = ReadInt(item, "id", 0);
						if (num > 0)
						{
							jsonArray.Add(new JsonObject
							{
								["taskId"] = num,
								["num"] = 1
							});
						}
					}
				}
			}
			jsonObject2["oldTasks"] = jsonArray;
		}
		if (ShouldBridgeLegacyWingTask())
		{
			JsonArray jsonArray2 = jsonObject2["oldTasks"].AsArray();
			if (!jsonArray2.Any((JsonNode node) => node is JsonObject obj && ReadInt(obj, "taskId", 0) == 1))
			{
				jsonArray2.Add(new JsonObject
				{
					["taskId"] = 1,
					["num"] = 1
				});
			}
		}
		return jsonObject2;
	}

	internal bool ShouldBridgeLegacyWingTask()
	{
		if (Quests.FindQuest(1) != null)
		{
			return false;
		}
		if (!(info["task"]?["quest"] is JsonArray source))
		{
			return false;
		}
		HashSet<int> hashSet = (from quest in source.OfType<JsonObject>()
			where ReadInt(quest, "status", 0) >= 3
			select ReadInt(quest, "id", 0)).ToHashSet();
		return Enumerable.Range(2, 7).All(hashSet.Contains);
	}

	private JsonObject BuildClientSceneRecord()
	{
		JsonObject jsonObject = new JsonObject();
		JsonObject jsonObject2 = info["p1"]?.AsObject()?.DeepClone().AsObject() ?? new JsonObject();
		jsonObject2.Remove("showHalo");
		jsonObject2.Remove("haloId");
		jsonObject2.Remove("haloFacadeId");
		jsonObject2.Remove("halo");
		if (jsonObject2["equipments"] is JsonObject jsonObject3)
		{
			JsonObject jsonObject4 = FindEquippedWing();
			if (jsonObject4 != null)
			{
				jsonObject3["wing"] = BuildClientWing(jsonObject4);
			}
			else
			{
				jsonObject3.Remove("wing");
			}
		}
		jsonObject["p1"] = jsonObject2;
		jsonObject["wingList"] = new JsonObject
		{
			["p1"] = BuildClientWingArray(),
			["p2"] = new JsonArray()
		};
		jsonObject["featherBag"] = BuildClientBag("feather", 24);
		jsonObject["equipsBag"] = BuildClientEquipmentBag(500);
		jsonObject["fashionsBag"] = BuildClientBag("fashion", 500);
		jsonObject["itemsBag"] = BuildClientBag("item", 500);
		jsonObject["titleList"] = BuildClientBag("title", 100);
		jsonObject["petList"] = new JsonObject
		{
			["itemCount"] = 500,
			["pets"] = BuildClientPetArray(horseOnly: false)
		};
		jsonObject["horseList"] = new JsonObject
		{
			["itemCount"] = 500,
			["horses"] = BuildClientPetArray(horseOnly: true)
		};
		jsonObject["time"] = info["serverTime"]?.DeepClone() ?? ((JsonNode)DateTimeOffset.UtcNow.ToUnixTimeMilliseconds());
		return jsonObject;
	}

	private JsonArray BuildClientPetArray(bool horseOnly)
	{
		JsonArray jsonArray = new JsonArray();
		HashSet<string> hashSet = new HashSet<string>(StringComparer.Ordinal);
		List<(JsonObject, bool)> list = new List<(JsonObject, bool)>();
		if (info["p1"]?["equipments"]?["pet"] is JsonObject item)
		{
			list.Add((item, true));
		}
		if (info["bag"]?["pet"] is JsonObject jsonObject)
		{
			foreach (KeyValuePair<string, JsonNode> item5 in jsonObject)
			{
				if (item5.Value is JsonObject item2)
				{
					list.Add((item2, false));
				}
			}
		}
		foreach (var item6 in list)
		{
			JsonObject item3 = item6.Item1;
			bool item4 = item6.Item2;
			int num = ReadInt(item3, "id", 0);
			if (!petRelations.TryGetValue(num, out PetRelation value))
			{
				continue;
			}
			if (horseOnly)
			{
				if (value.Type != 2 && ReadInt(item3,"switchAble",0)==0) continue;
				int num2 = ((value.Type == 2) ? num : GetPetHorseTarget(value));
				if (num2 > 0 && petRelations.TryGetValue(num2, out PetRelation value2))
				{
					JsonObject jsonObject2 = item3.DeepClone().AsObject();
					jsonObject2["id"] = num2;
					jsonObject2["charId"] = num2;
					jsonObject2["type"] = 2;
					jsonObject2["part"] = "pet";
					jsonObject2["name"] = value2.Name;
					jsonObject2["status"] = (item4 ? ReadInt(item3, "fightStatus", 0) : 0);
					string text = ReadString(jsonObject2, "entityId", string.Empty);
					if (!string.IsNullOrWhiteSpace(text) && hashSet.Add(text))
					{
						jsonArray.Add(jsonObject2);
					}
				}
			}
			else
			{
				JsonObject jsonObject3 = item3.DeepClone().AsObject();
				jsonObject3["status"] = (item4 ? ReadInt(item3, "fightStatus", 0) : 0);
				string text2 = ReadString(jsonObject3, "entityId", string.Empty);
				if (!string.IsNullOrWhiteSpace(text2) && hashSet.Add(text2))
				{
					jsonArray.Add(jsonObject3);
				}
			}
		}
		return jsonArray;
	}

	private int GetPetHorseTarget(PetRelation relation)
	{
		if (relation.HetiId > 0 && petRelations.ContainsKey(relation.HetiId))
		{
			return relation.HetiId;
		}
		if (relation.SwitchId > 0 && petRelations.TryGetValue(relation.SwitchId, out PetRelation value) && value.Type == 2)
		{
			return value.Id;
		}
		return -1;
	}

	private JsonObject BuildClientBag(string key, int capacity)
	{
		JsonArray jsonArray = new JsonArray();
		if (info["bag"]?[key] is JsonObject jsonObject)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (item.Value is JsonObject jsonObject2)
				{
					jsonArray.Add(jsonObject2.DeepClone());
				}
			}
		}
		return new JsonObject
		{
			["itemCount"] = capacity,
			["items"] = jsonArray
		};
	}

	private JsonObject BuildClientEntryEquipmentMap()
	{
		JsonObject jsonObject = new JsonObject();
		JsonObject obj = info["p1"]?.AsObject();
		int num = Math.Clamp(ReadInt(obj, "roleBaseId", GetBaseRoleId(ReadInt(obj, "charId", 2001))) - 2000, 1, RoleSkills.Length);
		if (info["bag"]?["equip"] is JsonObject jsonObject2)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject2)
			{
				if (item.Value is JsonObject jsonObject3)
				{
					string text = ReadString(jsonObject3, "entityId", item.Key);
					if (IsClientVisibleEquipment("equip", jsonObject3, text, num))
					{
						jsonObject[text] = jsonObject3.DeepClone();
					}
				}
			}
		}
		DiagnosticLog.Write($"[entry-bag] roleCondition={num} visibleEquipment={jsonObject.Count}");
		return jsonObject;
	}

	internal JsonObject BuildClientEquipmentBag(int capacity)
	{
		JsonArray jsonArray = new JsonArray();
		JsonObject obj = info["p1"]?.AsObject();
		int num = Math.Clamp(ReadInt(obj, "roleBaseId", GetBaseRoleId(ReadInt(obj, "charId", 2001))) - 2000, 1, RoleSkills.Length);
		string[] array = new string[2] { "equip", "magicWeapon" };
		foreach (string text in array)
		{
			if (!(info["bag"]?[text] is JsonObject jsonObject))
			{
				continue;
			}
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (item.Value is JsonObject jsonObject2)
				{
					string entityId = ReadString(jsonObject2, "entityId", item.Key);
					if (IsClientVisibleEquipment(text, jsonObject2, entityId, num))
					{
						jsonArray.Add(jsonObject2.DeepClone());
					}
				}
			}
		}
		DiagnosticLog.Write($"[bag] roleCondition={num} visibleEquipment={jsonArray.Count}");
		return new JsonObject
		{
			["itemCount"] = Math.Max(capacity, jsonArray.Count),
			["items"] = jsonArray
		};
	}

	private static bool IsClientVisibleEquipment(string bagKey, JsonObject item, string entityId, int activeRoleCondition)
	{
		return RecordHandlerContract.VisibleEquipment(bagKey, item, entityId, activeRoleCondition);
	}

	private JsonArray BuildClientWingArray()
	{
		JsonArray jsonArray = new JsonArray();
		if (info["bag"]?["wing"] is JsonObject jsonObject)
		{
			foreach (KeyValuePair<string, JsonNode> item in jsonObject)
			{
				if (item.Value is JsonObject jsonObject2 && ReadInt(jsonObject2, "status", 0) <= 0)
				{
					jsonArray.Add(BuildClientWing(jsonObject2));
				}
			}
		}
		return jsonArray;
	}

	internal static JsonObject BuildClientWing(JsonObject source)
	{
		JsonObject jsonObject = source.DeepClone().AsObject();
		int face = ReadInt(jsonObject, "face", ReadInt(jsonObject, "wingFacade", 0));
		jsonObject["face"] = face;
		JsonArray jsonArray = new JsonArray();
		if (jsonObject["faceList"] is JsonArray jsonArray2)
		{
			foreach (JsonNode item in jsonArray2)
			{
				int faceId = ReadNodeInt(item, 0);
				if (faceId > 0 && !jsonArray.Any((JsonNode existing) => ReadNodeInt(existing, 0) == faceId))
				{
					jsonArray.Add(faceId);
				}
			}
		}
		else if (jsonObject["facades"] is JsonObject jsonObject2)
		{
			foreach (KeyValuePair<string, JsonNode> item2 in jsonObject2)
			{
				if (int.TryParse(item2.Key, NumberStyles.Integer, CultureInfo.InvariantCulture, out var result))
				{
					jsonArray.Add(result);
				}
			}
		}
		if (face > 0 && !jsonArray.Any((JsonNode existing) => ReadNodeInt(existing, 0) == face))
		{
			jsonArray.Add(face);
		}
		jsonObject["faceList"] = jsonArray;
		JsonObject jsonObject3 = jsonObject;
		JsonNode? value;
		if (jsonObject["featherInfo"] is JsonArray jsonArray3)
		{
			value = jsonArray3.DeepClone();
		}
		else
		{
			value = ((jsonObject["inlayInfo"] is JsonArray jsonArray4) ? jsonArray4.DeepClone() : new JsonArray());
		}
		jsonObject3["featherInfo"] = value;
		jsonObject["status"] = ReadInt(jsonObject, "status", 0);
		return jsonObject;
	}

	private JsonObject? FindEquippedWing()
	{
		JsonObject jsonObject = info["p1"]?["equipments"]?["wing"]?.AsObject();
		if (jsonObject != null)
		{
			return jsonObject;
		}
		JsonObject jsonObject2 = info["bag"]?["wing"]?.AsObject();
		if (jsonObject2 == null)
		{
			return null;
		}
		return jsonObject2.Select((KeyValuePair<string, JsonNode> pair) => pair.Value).OfType<JsonObject>().FirstOrDefault((JsonObject wing) => ReadInt(wing, "status", 0) > 0);
	}

}
