using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject DispatchBase(string route, JsonObject payload)
	{
		// 剧情可能加工 ExtraRecords 已生成的结果，不能将两者拆成互斥分支。
		var handled = GiftNicknameContract.Route(this, route, payload)
			?? HeartLifecycle.Route(this, route, payload)
			?? ProgressConsistency.Route(this, route, payload)
			?? StoryPrototype.Route(ExtraRecords.TryRoute(this, route, payload), this, route, payload);
		if (handled != null) return handled;

		switch (route)
		{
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
		case "connector.entryHandler.entry":
			return EnterRecord(payload);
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
		case "scene.copyHandler.createSinglePlayerCopy":
			return CreateSinglePlayerCopy(payload);
		case "scene.copyHandler.canEnterCopy":
		{
			int mid = ReadInt(payload, "mid", 0);
			string? reason = ((ReadInt(payload, "mid", 0) > 0) ? CheckDungeonUnlock(mid) : null);
			return new JsonObject
			{
				["code"] = 200,
				["canEnter"] = (reason == null),
				["msg"] = (reason ?? string.Empty)
			};
		}
		case "scene.copyHandler.copyBuyCount":
			return BuyStageRuns(payload, false);
		case "scene.copyHandler.buyDungeonTreasureCnt":
			return BuyStageRuns(payload, true);
		case "scene.copyHandler.getCard":
			return StageCard(false);
		case "scene.copyHandler.turnCard":
			return StageCard(true);
		case "scene.copyHandler.getDungeonTreasureDrop":
			return NightmareTreasure(payload, false);
		case "scene.copyHandler.getDungeonTreasureReward":
			return NightmareTreasure(payload, true);
		case "scene.copyHandler.syncDropInfo":
			return SyncDropInfo(payload);
		case "scene.copyHandler.finishSingleCopy":
			return FinishCopy(payload);
		case "scene.characterHandler.getPower":
			return GetPower();
		case "scene.playerHandler.getAtkPoint":
			return GetAtkPoint(payload);
		case "scene.characterHandler.changeJob":
			return ChangeJob(payload);
		case "scene.equipHandler.fashionRenew":
		case "scene.fashionHandler.renew":
			return RenewFashion(payload);
		case "scene.fashionHandler.discards":
			return DiscardFashions(payload);
		case "scene.fashionHandler.advance":
			return FashionCompound(payload);
		case "scene.fashionHandler.advanceByItem":
			return FashionBatchCompound(payload);
		case "scene.fashionHandler.addBaoZhuExp":
			return FashionAddBaoZhuExp(payload);
		case "scene.fashionHandler.fashionInheritNew":
			return FashionInherit(payload);
		case "scene.characterHandler.putOnEquip":
			return PutOnEquip(payload);
		case "scene.characterHandler.takeOffEquip":
			return TakeOffEquip(payload);
		case "scene.characterHandler.setShowTitle":
			return SetShowTitle(payload);
		case "scene.titleHandler.activeTitle":
		case "scene.equipHandler.activateTitle":
			return ActivateTitle(payload);
		case "scene.equipHandler.equipTitle1":
			return EquipTitle(payload);
		case "scene.characterHandler.heartUpgrade":
			return UpgradeHeart(payload);
		case "scene.characterHandler.useMedical":
			return UseMedical(payload);
		case "scene.characterHandler.resetAllSkill":
			return ResetAllSkill(payload);
		case "scene.characterHandler.resetJob":
			return ResetJob(payload);
		case "scene.petHandler.rebirthWithSystem":
			return SystemRebirth(payload);
		case "scene.petHandler.putOnEquip":
			return PutOnPetEquip(payload);
		case "scene.petHandler.takeOffEquip":
			return TakeOffPetEquip(payload);
		case "scene.petHandler.getPetFightPower":
			return GetPetFightPower(payload);
		case "scene.petHandler.changeName":
			return ChangePetName(payload);
		case "scene.petHandler.free":
			return FreePet(payload);
		case "scene.petHandler.studySkill":
			return StudyPetSkill(payload, "pet");
		case "scene.petHandler.studyAoyi":
			return StudyPetSkill(payload, "aoyi");
		case "scene.petHandler.studyPassivitySkill":
			return ChangePotential(payload, false);
		case "scene.petHandler.removePassivitySkill":
			return ChangePotential(payload, true);
		case "scene.petHandler.upgradeSkill":
			return UpgradePetSkill(payload, "pet");
		case "scene.petHandler.upgradeAoyi":
			return UpgradePetSkill(payload, "aoyi");
		case "scene.petHandler.upgradePassivitySkill":
			return UpgradePetSkill(payload, "passivity");
		case "scene.petHandler.enableSwitch":
			return EnablePetSwitch(payload);
		case "scene.petHandler.evolve":
			return EvolvePet(payload);
		case "scene.petHandler.tryResetPetAttr":
			return ResetPetAttribute(payload, confirm: false);
		case "scene.petHandler.confirmResetPetAttr":
			return ResetPetAttribute(payload, confirm: true);
		case "scene.petHandler.activePetFacade":
			return ChangePetFacade(payload, "active");
		case "scene.petHandler.changePetFacade":
			return ChangePetFacade(payload, "use");
		case "scene.petHandler.setShowFace":
			return ChangePetFacade(payload, "show");
		case "scene.petHandler.changeSex":
			return ChangePetSex(payload);
		case "scene.petHandler.capture":
			return CapturePet(payload);
		case "scene.animalHandler.rideHorse":
			return SetPetFightStatus(payload, fight: true);
		case "scene.animalHandler.downHorse":
			return SetPetFightStatus(payload, fight: false);
		case "scene.animalHandler.fightPet":
			return SetPetFightStatus(payload, fight: true);
		case "scene.animalHandler.restPet":
			return SetPetFightStatus(payload, fight: false);
		case "scene.animalHandler.freePet":
		case "scene.animalHandler.freeHorse":
			return FreePet(payload);
		case "scene.fairyHandler.activeFairy":
			return ActivateFairy(payload);
		case "scene.fairyHandler.upgrade":
			return UpgradeFairy(payload);
		case "scene.fairyHandler.evolve":
			return EvolveFairy(payload);
		case "scene.fairyHandler.fairyRandomTrain":
			return TrainFairy(payload, -1);
		case "scene.fairyHandler.fairyFixTrain":
			return TrainFairy(payload, ReadInt(payload, "type", 0));
		case "scene.fairyHandler.upgradeHalo":
			return UpgradeFairyHalo(payload);
		case "scene.mailHandler.getAllMail":
			return new JsonObject
			{
				["code"] = 200,
				["mails"] = new JsonArray(),
				["list"] = new JsonArray()
			};
        case "scene.shopHandler.getMall":
            return MallShelfContract.Handle(this, payload);
        case "scene.shopHandler.getMysteryShop":
			return GetMysteryShop();
		case "scene.shopHandler.buyMall":
			return BuyMall(payload);
		case "scene.shopHandler.batchBuyMall":
			return BatchBuyMall(payload);
		case "scene.shopHandler.buy":
			return BuyShop(payload);
		case "scene.shopHandler.buyMysteryShop":
			return BuyMysteryShop(payload);
		case "scene.shopHandler.buyMysteryShopCount":
			return BuyMysteryShopCount(payload);
		case "scene.skillHandler.upgradeSecretSkill":
			return ChangeSecretSkill(payload,true);
		case "scene.skillHandler.equipSecretSill":
			return ChangeSecretSkill(payload,false);
		case "scene.skillHandler.skillUpgrade":
			return UpgradeSkill(payload);
		case "scene.playerHandler.setPlayerkeyBoard":
			return SaveKeyboard(payload);
		case "scene.itemHandler.useItem":
			return UseItem(payload);
		case "scene.itemHandler.sellObject":
			return SellItem(payload);
		case "scene.itemHandler.propExchange":
			return ExchangeProp(payload);
		case "scene.itemHandler.composeAll":
		case "scene.itemHandler.compose":
			return ComposeItem(payload);
		case "scene.itemHandler.updateComposeByTicket":
			return AddComposeExp(payload);
		case "scene.equipHandler.refine":
			return RefineEquipment(payload);
		case "scene.equipHandler.intensify":
			return IntensifyEquipment(payload);
		case "scene.equipHandler.reset":
			return MutateEquipment(payload, "reset");
		case "scene.equipHandler.resetAttr":
			return MutateEquipment(payload, "resetAttr");
		case "scene.equipHandler.confirmReset":
			return MutateEquipment(payload, "confirmReset");
		case "scene.equipHandler.advance":
			return AdvanceEquipment(payload, useTicket: false);
		case "scene.equipHandler.advanceWithTicket":
			return AdvanceEquipment(payload, useTicket: true);
		case "scene.equipHandler.inlay":
			return InlayEquipment(payload);
		case "scene.equipHandler.inlayEquip":
			NormalizeLegacyInlayPayload(payload);
			return InlayEquipment(payload);
		case "scene.equipHandler.uninlay":
			return UninlayEquipment(payload, all: false);
		case "scene.equipHandler.peelInlayEquip":
			NormalizeLegacyInlayPayload(payload);
			return UninlayEquipment(payload, all: false);
		case "scene.equipHandler.uninlayAll":
			return UninlayEquipment(payload, all: true);
		case "scene.equipHandler.upgradeHoleQuality":
			return UpgradeEquipmentHole(payload);
		case "scene.equipHandler.gemResolve":
			return ResolveGem(payload);
		case "scene.equipHandler.dismantleEquip":
		case "scene.equipHandler.dismantle":
			return DismantleEquipment(payload);
		case "scene.equipHandler.inject":
			return MutateEquipment(payload, "inject");
		case "scene.equipHandler.equipRecast":
		case "scene.equipHandler.recast":
			return MutateEquipment(payload, "recast");
		case "scene.equipHandler.recastSkill":
		case "scene.equipHandler.equipRecastSkill":
			return MutateEquipment(payload, "recastSkill");
		case "scene.equipHandler.extract":
			return MutateEquipment(payload, "extract");
		case "scene.equipHandler.inheritExtract":
			return MutateEquipment(payload, "inherit");
		case "scene.equipHandler.lock":
			return MutateEquipment(payload, "lock");
		case "scene.magicWeaponHandler.compose":
			return ComposeMagicWeapon(payload);
		case "scene.magicWeaponHandler.upgrade":
			return UpgradeMagicWeapon(payload, advance: false);
		case "scene.magicWeaponHandler.advance":
			return UpgradeMagicWeapon(payload, advance: true);
		case "scene.magicWeaponHandler.tryResetAttr":
			return ResetMagicAttribute(payload, false);
		case "scene.magicWeaponHandler.tryResetAttrFree":
		case "scene.magicWeaponHandler.tryResetAttrFreeVIP":
			return ResetMagicAttribute(payload, false, immediate: true);
		case "scene.magicWeaponHandler.confirmResetAttr":
			return ResetMagicAttribute(payload, confirm: true);
		case "scene.magicWeaponHandler.inlayRune":
			return InlayRune(payload);
		case "scene.magicWeaponHandler.uninlayRune":
			return UninlayRune(payload);
		case "scene.magicWeaponHandler.tryResetRuneAttr":
			return ResetRuneAttribute(payload, confirm: false);
		case "scene.magicWeaponHandler.confirmResetRuneAttr":
			return ResetRuneAttribute(payload, confirm: true);
		case "scene.magicWeaponHandler.inheritRune":
			return InheritRune(payload);
		case "scene.magicWeaponHandler.tryResetLuckyAttr":
			return ResetMagicAttribute(payload, confirm: false, luckyOnly: true);
		case "scene.magicWeaponHandler.confirmResetLuckyAttr":
			return ResetMagicAttribute(payload, confirm: true, luckyOnly: true);
		case "scene.haloHandler.haloItemResolve":
			return ResolveHaloItem(payload);
		case "scene.formationHandler.equip":
			return EquipFormation(payload);
		case "scene.formationHandler.unequip":
		case "scene.formationHandler.unEquip":
			return UnequipFormation(payload);
		case "scene.formationHandler.discardFormationFlag":
			return DiscardFormation(payload);
		case "scene.formationHandler.formationFlagRest":
			return RestFormation(payload, confirm: false);
		case "scene.formationHandler.formationFlagSureRest":
			return RestFormation(payload, confirm: true);
		case "scene.formationHandler.oneKeyDiscardFormationFlag":
			return DiscardFormationBatch(payload);
		case "scene.wingHandler.upgrade":
			return UpgradeWing(payload);
		case "scene.wingHandler.activeFacade":
			return RepairWingFacade(payload, activate: true);
		case "scene.wingHandler.changeFacade":
			return RepairWingFacade(payload, activate: false);
		case "scene.wingHandler.inlay":
			return RepairWingInlay(payload, inlay: true);
		case "scene.wingHandler.uninlay":
			return RepairWingInlay(payload, inlay: false);
		case "scene.wingHandler.feathterAdvance":
			return RepairFeatherAdvance(payload);
		case "scene.wingHandler.upgradeWingSkill":
			return RepairWingSkill(payload);
		case "scene.wingHandler.featherVIPRest":
			return RepairFeatherWash(payload, 0);
		case "scene.wingHandler.featherRest":
			return RepairFeatherWash(payload, 1);
		case "scene.wingHandler.featherTicketRest":
			return RepairFeatherWash(payload, 2);
		case "scene.wingHandler.featherSureRest":
			return RepairConfirmFeather(payload);
		case "scene.wingHandler.discard":
			return RepairDiscardFeather(payload, batch: false);
		case "scene.wingHandler.oneKeyDiscard":
			return RepairDiscardFeather(payload, batch: true);
		case "scene.characterHandler.setWingSkillInWar":
			return RepairWingSkillEquip(payload);
		case "scene.equipSecondHandler.activeWing":
			return ActivateWing(payload);
		case "scene.equipSecondHandler.equipWing":
			return EquipWing(payload, equip: true);
		case "scene.equipSecondHandler.unEquipWing":
			return EquipWing(payload, equip: false);
		case "scene.equipSecondHandler.activeWingFace":
			return UpdateWingFace(payload, activate: true);
		case "scene.equipSecondHandler.changeWingFace":
			return UpdateWingFace(payload, activate: false);
		case "scene.equipSecondHandler.inlayFeather":
			return RepairWingInlay(payload, inlay: true);
		case "scene.equipSecondHandler.peelInlayFeather":
			return RepairWingInlay(payload, inlay: false);
		case "scene.equipSecondHandler.featherAdvance":
			return RepairFeatherAdvance(payload);
		case "scene.equipSecondHandler.changeWingQuality":
			return ChangeWingQuality(payload);
		case "scene.equipSecondHandler.tryResetFeather":
		case "scene.equipSecondHandler.resetFeather":
		case "scene.equipSecondHandler.featherLuckReset":
		case "scene.equipSecondHandler.confirmResetFeather":
			return EchoFeatureMutation(payload, "feather");
		case "scene.equipSecondHandler.disassembledFeather":
		case "scene.equipSecondHandler.oneKeyDisassembledFeather":
			return DisassembleWingFeather(payload);
		case "scene.haloHandler.activeHalo":
			return ActivateHalo(payload);
		case "scene.haloHandler.trainHalo":
			return TrainHalo(payload);
		case "scene.haloHandler.equipHalo":
			return EquipHalo(payload);
		case "scene.haloHandler.activeFacade":
			return UpdateHaloFacade(payload, active: true);
		case "scene.haloHandler.changeFacade":
			return UpdateHaloFacade(payload, active: false);
		case "scene.haloHandler.getDungeonId":
			return new JsonObject
			{
				["code"] = 200,
				["dungeonId"] = 42
			};
		case "scene.haloHandler.buyHaloRewardCnt":
			return BuyHaloReward(payload);
		case "scene.characterHandler.setShowWing":
			return RepairWingVisibility(payload);
		case "scene.playerHandler.setShowWing":
			return RepairWingVisibility(payload);
		case "scene.characterHandler.setShowHalo":
			return SetFeatureVisibility(payload, "showHalo");
		case "scene.skillHandler.secretItemResolve":
			return ResolveSecretItem(payload);
		case "scene.petHandler.petHorseSwitch":
			return SwitchPetForm(payload);
		case "scene.questHandler.acceptQuest":
			return AcceptQuest(payload);
		case "scene.dailyTaskHandler.dailyTaskSignIn":
			return DailyTaskSignIn(payload);
		case "scene.dailyTaskHandler.getReward":
			return DailyTaskReward(payload);
		case "scene.questHandler.commitQuest":
			return CommitQuest(payload);
		case "scene.questHandler.giveUpQuest":
			return GiveUpQuest(payload);
		case "scene.questHandler.activeAddQuestProgress":
			return AddQuestProgress(payload);
		case "scene.questHandler.getWantedQuestList":
			return GetWantedQuestList();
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

	private int GetMoneyBeforeCurrency(string P_0)
	{
		return P_0 switch
		{
			"ticket" => ReadInt(user, "ticket", 0), 
			"yuanbao" => ReadInt(user, "yuanbao", 0), 
			"spirit" => SpiritForCosts,
			"baoquan" => ReadInt(user, "baoquan", ReadInt(info, "baoquan", 0)), 
			"haloMoney" => ReadInt(info["halo"]?.AsObject(), "haloMoney", 0), 
			_ => 0, 
		};
	}

	private void SetMoneyBeforeCurrency(string P_0, int P_1)
	{
		P_1 = Math.Max(0, P_1);
		JsonObject jsonObject = info["p1"]?.AsObject();
		switch (P_0)
		{
		case "ticket":
			user["ticket"] = P_1;
			info["ticket"] = P_1;
			info["pointTicket"] = P_1;
			if (jsonObject != null)
			{
				jsonObject["pointTicket"] = P_1;
			}
			break;
		case "yuanbao":
			user["yuanbao"] = P_1;
			info["yuanbao"] = P_1;
			if (jsonObject != null)
			{
				jsonObject["yuanbao"] = P_1;
			}
			break;
		case "spirit":
			StoreSpirit(SpiritBalance - SpiritForCosts + P_1);
			break;
		case "baoquan":
			user["baoquan"] = P_1;
			info["baoquan"] = P_1;
			if (jsonObject != null)
			{
				jsonObject["baoquan"] = P_1;
			}
			break;
		case "haloMoney":
		{
			JsonObject jsonObject2 = info["halo"]?.AsObject() ?? new JsonObject();
			info["halo"] = jsonObject2;
			jsonObject2["haloMoney"] = P_1;
			if (jsonObject != null)
			{
				JsonObject jsonObject3 = (JsonObject)(jsonObject["halo"] = jsonObject["halo"]?.AsObject() ?? new JsonObject());
				jsonObject3["haloMoney"] = P_1;
			}
			break;
		}
		}
	}

	private JsonObject ComposeItem(JsonObject P_0)
	{
		return EconomySafety.ComposeItem(this, P_0);
	}

	private JsonObject CreateSinglePlayerCopyBeforeStarSeal(JsonObject P_0)
	{
		return StageContract.Create(this, P_0);
	}

	private JsonObject CapturePetBeforeStarCapture(JsonObject P_0)
	{
		int num = ReadInt(P_0, "petId", ReadInt(P_0, "id", 170111101));
		if (!petDefinitions.TryGetValue(num, out PetSeed value))
		{
			return Error(404, $"Pet {num} is not configured locally");
		}
		string text = $"local_pet_{value.Id}_{Guid.NewGuid():N}";
		JsonObject jsonObject = CreateLocalPet(value, text, -1);
		info["bag"]["pet"].AsObject()[text] = jsonObject;
		Save();
		return new JsonObject
		{
			["code"] = 200,
			["pet"] = jsonObject.DeepClone(),
			["entityId"] = text,
			["consume"] = new JsonArray()
		};
	}

	private JsonObject CreateSinglePlayerCopyBeforeActivityChallenge(JsonObject P_0)
	{
		return StarSealContract.Create(this, P_0);
	}

	internal int GetMoneyBeforeLocalThreeHit(string P_0)
	{
		return CurrencyContract.GetMoney(this, P_0);
	}

	internal void SetMoneyBeforeLocalThreeHit(string P_0, int P_1)
	{
		CurrencyContract.SetMoney(this, P_0, P_1);
	}

	internal void SaveBeforeLocalAchievement()
	{
		QuestRecovery.Normalize(this);
		ProgressConsistency.Normalize(this);
		ExtraRecords.AtomicSave(this);
	}

	internal JsonObject CreateSinglePlayerCopyBeforeLocalDaily(JsonObject P_0)
	{
		return ActivityChallengeContract.Create(this, P_0);
	}

	internal JsonArray BuildCopyDropsBeforeLocalBlessing(int P_0, int P_1)
	{
		JsonArray result = new JsonArray();
		if (!dungeonCatalog.TryGet(P_0, out var definition))
		{
			DiagnosticLog.Write($"[drop] no Dungeon.json entry for mid={P_0}");
			return result;
		}
		for (int i = 0; i < definition.MonsterIds.Length; i++)
		{
			int num = definition.MonsterIds[i];
			int count = ((i < definition.MonsterCounts.Length) ? Math.Clamp(definition.MonsterCounts[i], 0, 999) : 0);
			count = StageContract.ScaleCount(this, P_0, num, count);
			if (num <= 0 || count <= 0)
			{
				continue;
			}
			int[] array = ((i < definition.DropIds.Length) ? definition.DropIds[i] : Array.Empty<int>());
			for (int j = 0; j < count; j++)
			{
				int[] array2 = array;
				foreach (int num2 in array2)
				{
					if (dropCatalog.TryGet(num2, out DropDefinition definition2))
					{
						AddDropValues(result, num, j, definition2.ForStage(this, P_0), StableHash(P_1, P_0, num, j, num2));
					}
				}
			}
		}
		return result;
	}

	internal int GetMoneyBeforeLocalPetTrial(string P_0)
	{
		return ThreeHitHandlerContract.GetMoney(this, P_0);
	}

	internal void SetMoneyBeforeLocalPetTrial(string P_0, int P_1)
	{
		ThreeHitHandlerContract.SetMoney(this, P_0, P_1);
	}

	internal void NormalizeInfoBeforeLocalBagCapacity(JsonObject P_0)
	{
		Ensure("uid", P_0["uid"]?.DeepClone() ?? ((JsonNode)100));
		Ensure("name", P_0["name"]?.DeepClone() ?? ((JsonNode?)"本地玩家"));
		Ensure("sceneId", 1);
		Ensure("serverTime", DateTimeOffset.UtcNow.ToUnixTimeMilliseconds());
		Ensure("gmLevel", 0);
		Ensure("newPlayerStartTime", 0);
		Ensure("newRank", 0);
		Ensure("dungeon", new JsonArray());
		Ensure("energyOfflineDay", 0);
		Ensure("masterUid", 0);
		Ensure("teacherMoneyReward", 0);
		Ensure("power", 0);
		Ensure("ticket", ReadInt(P_0, "ticket", 0));
		Ensure("pointTicket", ReadInt(P_0, "ticket", 0));
		Ensure("yuanbao", ReadInt(P_0, "yuanbao", 0));
		Ensure("jingshu", ReadInt(P_0, "jingshu", 0));
		Ensure("spirit", ReadInt(P_0, "jingshu", 0));
		Ensure("baoquan", ReadInt(P_0, "baoquan", 0));
		EnsureObject("matchTown");
		EnsureObject("socialSetting");
		EnsureObject("clientStore");
		string[] array;
		if (info["clientStore"] is JsonObject jsonObject2)
		{
			array = (from pair in jsonObject2
				select pair.Key into key
				where key.StartsWith("null-", StringComparison.OrdinalIgnoreCase)
				select key).ToArray();
			foreach (string propertyName in array)
			{
				jsonObject2.Remove(propertyName);
			}
		}
		EnsureObject("activityOther");
		EnsureObject("compose", new JsonObject
		{
			["exp"] = 0,
			["level"] = 1
		});
		EnsureObject("stove", new JsonObject
		{
			["fire"] = 0,
			["level"] = 0,
			["id"] = 0
		});
		EnsureObject("landingReward");
		EnsureObject("landingRewardOther");
		EnsureObject("landingRewardOtherUser");
		EnsureObject("calendarSignIn");
		EnsureObject("nationalSignIn");
		EnsureObject("double11LandingReward");
		EnsureObject("vip", new JsonObject
		{
			["level"] = 0,
			["exp"] = 0
		});
		EnsureArray("buffs");
		EnsureObject("dailyTaskSpecial");
		EnsureObject("monthCard");
		EnsureObject("cloudLadder");
		EnsureObject("relicTreasure");
		EnsureObject("halo", CreateHaloState());
		EnsureObject("formation", CreateFormationState());
		EnsureObject("task", new JsonObject { ["quest"] = new JsonArray() });
		EnsureObject("roleLoadouts");
		EnsureObject("bag", CreateBag());
		JsonObject jsonObject3 = info["bag"].AsObject();
		JsonObject jsonObject4 = CreateBag();
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject4)
		{
			if (jsonObject3[item2.Key] == null)
			{
				jsonObject3[item2.Key] = item2.Value?.DeepClone();
			}
		}
		array = BagCapacityKeys;
		foreach (string propertyName2 in array)
		{
			jsonObject3[propertyName2] = jsonObject4[propertyName2].DeepClone();
		}
		if (jsonObject3["1"] is JsonObject source)
		{
			JsonObject jsonObject5 = (JsonObject)(jsonObject3["pet"] = jsonObject3["pet"]?.AsObject() ?? new JsonObject());
			KeyValuePair<string, JsonNode>[] array2 = source.ToArray();
			for (int num = 0; num < array2.Length; num++)
			{
				KeyValuePair<string, JsonNode> keyValuePair = array2[num];
				if (keyValuePair.Value != null && jsonObject5[keyValuePair.Key] == null)
				{
					jsonObject5[keyValuePair.Key] = keyValuePair.Value.DeepClone();
				}
			}
			jsonObject3.Remove("1");
		}
		JsonObject jsonObject6 = (JsonObject)(jsonObject3["item"] = jsonObject3["item"]?.AsObject() ?? new JsonObject());
		JsonObject jsonObject7 = info["task"].AsObject();
		if (jsonObject7["quest"] == null || !(jsonObject7["quest"] is JsonArray))
		{
			jsonObject7["quest"] = new JsonArray();
		}
		SyncQuestAlias();
		JsonObject obj2 = info["halo"].AsObject();
		Ensure(obj2, "body", -1);
		Ensure(obj2, "haloMoney", 0);
		Ensure(obj2, "haloRewardCnt", 0);
		EnsureObjectOn(obj2, "bag");
		NormalizeFeatureData();
		JsonObject jsonObject8 = info["p1"]?.AsObject() ?? new JsonObject();
		info["p1"] = jsonObject8;
		Ensure(jsonObject8, "charId", 2001);
		Ensure(jsonObject8, "userId", info["uid"]?.DeepClone() ?? ((JsonNode)100));
		Ensure(jsonObject8, "level", 1);
		Ensure(jsonObject8, "name", info["name"]?.DeepClone() ?? ((JsonNode?)"本地玩家"));
		Ensure(jsonObject8, "hp", 250000);
		Ensure(jsonObject8, "hpMax", 250000);
		Ensure(jsonObject8, "mp", 1000);
		Ensure(jsonObject8, "mpMax", 1000);
		Ensure(jsonObject8, "exp", 0);
		Ensure(jsonObject8, "expMax", 1000);
		Ensure(jsonObject8, "atk", 523);
		Ensure(jsonObject8, "phyDef", 20);
		Ensure(jsonObject8, "magRes", 20);
		Ensure(jsonObject8, "reHP", 0);
		Ensure(jsonObject8, "reMP", 1000);
		Ensure(jsonObject8, "baoquan", ReadInt(P_0, "baoquan", 0));
		Ensure(jsonObject8, "campId", 1);
		Ensure(jsonObject8, "ps", 1);
		Ensure(jsonObject8, "protectPoint", -1);
		Ensure(jsonObject8, "walkSpeed", 80);
		Ensure(jsonObject8, "showWing", 1);
		Ensure(jsonObject8, "showHalo", 1);
		Ensure(jsonObject8, "wingSkill", 9000101);
		Ensure(jsonObject8, "haloId", ReadInt(info["halo"]?.AsObject(), "body", 230010001));
		Ensure(jsonObject8, "haloFacadeId", 231010001);
		jsonObject8["pointTicket"] = ReadInt(P_0, "ticket", 0);
		jsonObject8["yuanbao"] = ReadInt(P_0, "yuanbao", 0);
		jsonObject8["spirit"] = P_0["jingshu"]?.DeepClone() ?? JsonValue.Create(0);
		EnsureObjectOn(jsonObject8, "equipments");
		EnsureObjectOn(jsonObject8, "skill");
		EnsureObjectOn(jsonObject8, "keyboard");
		EnsureObjectOn(jsonObject8, "heart");
		EnsureObjectOn(jsonObject8, "medical");
		RemoveNumericKeysOutsideRange(jsonObject8["heart"].AsObject(), 10001, 10006);
		Ensure(jsonObject8, "type", 0);
		EnsureArrayOn(jsonObject8, "hpLoseDict");
		EnsureObjectOn(jsonObject8, "hurtSkills");
		EnsureObjectOn(jsonObject8, "halo");
		JsonObject obj3 = jsonObject8["halo"].AsObject();
		Ensure(obj3, "body", -1);
		EnsureObjectOn(obj3, "bag");
		int num2 = 2001;
		try
		{
			num2 = jsonObject8["roleBaseId"]?.GetValue<int>() ?? jsonObject8["charId"]?.GetValue<int>() ?? 2001;
		}
		catch
		{
		}
		if (num2 > 2008)
		{
			num2 = 2001 + Math.Clamp(num2 / 10 - 200, 0, RoleSkills.Length - 1);
		}
		num2 = Math.Clamp(num2, 2001, 2008);
		jsonObject8["roleBaseId"] = num2;
		if (!StoryPrototype.IsStory(this))
		{
			ApplyRoleLoadout(jsonObject8, num2);
		}
		NormalizeRoleExperience(jsonObject8);
		NormalizePetMountState();
		NormalizeFairyState();
		CleanTitles();
	}

	internal void SaveBeforeLocalBagCapacity()
	{
		AchievementHandlerContract.Save(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalBagCapacity()
	{
		return EquipmentContract.Entry(this);
	}

	private static JsonObject CreateBagBeforeLocalBagCapacity()
	{
		return new JsonObject
		{
			["equip"] = new JsonObject(),
			["fashion"] = new JsonObject(),
			["item"] = new JsonObject(),
			["title"] = new JsonObject(),
			["magicWeapon"] = new JsonObject(),
			["card"] = new JsonObject(),
			["cardItem"] = new JsonObject(),
			["feather"] = new JsonObject(),
			["wing"] = new JsonObject(),
			["fairy"] = new JsonObject(),
			["warehouseItem"] = new JsonObject(),
			["superWareHouseItem"] = new JsonObject(),
			["rune"] = new JsonObject(),
			["formationFlag"] = new JsonObject(),
			["petElf"] = new JsonObject(),
			["petBtlTianFu"] = new JsonObject(),
			["petBtlFuLu"] = new JsonObject(),
			["weaponSpirit"] = new JsonObject(),
			["emoji"] = new JsonObject(),
			["pet"] = new JsonObject(),
			["equipBagMax"] = 500,
			["fashionBagMax"] = 500,
			["itemBagMax"] = 500,
			["consumablesBagMax"] = 500,
			["featherBagMax"] = 24,
			["itemWarehouseMax"] = 250,
			["consumablesWarehouseMax"] = 250,
			["superWareHouseItemBagMax"] = 25,
			["superWareHouseConsumablesBagMax"] = 25,
			["runeBagMax"] = 96,
			["formationFlagBagMax"] = 120,
			["petElfBagMax"] = 20
		};
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalCyclicTrial()
	{
		return RecordHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalDailyFour()
	{
		return RebirthTowerHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalHoliday()
	{
		return DailyFourHandlerContract.Entry(this);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalStarMaze()
	{
		return HolidayHandlerContract.Entry(this);
	}

	internal double GetEffectiveRoleAttributeBeforeLocalMaxCollection(JsonObject P_0, string P_1)
	{
		double num = Math.Max(0.0, ReadDouble(P_0, P_1, 0.0)) + WingAttribute(P_0, P_1);
		if (P_0["secretSkill"] is JsonObject secrets)
			foreach (var group in secrets)
				if (group.Value is JsonObject books)
					foreach (var book in books)
						if (book.Value is JsonObject data && ReadInt(data,"equip",0)==1)
							num += Math.Floor(ReadDouble(data,P_1,0)+0.5);
		if (info["halo"]?["bag"] is JsonObject halos)
			foreach (var pair in halos)
				if (pair.Value is JsonObject halo) num += ReadDouble(halo,P_1,0);
		if (P_1 is "hpMax" or "mpMax" or "atk" or "phyDef")
		{
			var config = FeatureRow("Role", ReadInt(P_0,"charId",0));
			num += Math.Max(0, ReadInt(P_0,"level",1)-1) * ReadDouble(config,P_1+"Add",0);
		}
		if (info["formation"] is JsonObject flags)
		{
			foreach (var pair in flags)
			{
				if (pair.Value is JsonObject flag && flag["id"] != null)
					num += Math.Max(0, ReadDouble(flag, P_1, 0));
			}
		}
		if (!(P_0["equipments"] is JsonObject jsonObject))
		{
			return num;
		}
		foreach (KeyValuePair<string, JsonNode> item2 in jsonObject)
		{
			if (item2.Value is JsonObject item && IsRoleEquipmentForPower(item2.Key, item))
			{
				num += (double)Math.Max(0, GetEquipmentAttributeTotal(item, P_1));
			}
		}
		return num + CollectionBonus.FashionSuit(this,P_0,P_1);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalMaxCollection()
	{
		return RecordHandlerContract.Entry(this);
	}
}
