using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json.Nodes;

internal sealed partial class GameState
{
	private JsonObject HandleCoreBeforeQuestRecovery(string P_0, JsonObject P_1)
	{
		JsonObject jsonObject = GiftNicknameContract.Route(this, P_0, P_1);
		if (jsonObject != null)
		{
			return jsonObject;
		}
		JsonObject jsonObject2 = HeartLifecycle.Route(this, P_0, P_1);
		if (jsonObject2 != null)
		{
			return jsonObject2;
		}
		JsonObject jsonObject3 = ProgressConsistency.Route(this, P_0, P_1);
		if (jsonObject3 != null)
		{
			return jsonObject3;
		}
		JsonObject jsonObject4 = StoryPrototype.Route(ExtraRecords.TryRoute(this, P_0, P_1), this, P_0, P_1);
		if (jsonObject4 != null)
		{
			return jsonObject4;
		}
		switch (P_0)
		{
		case "scene.activityHandler.getRechargeActivityReward":
			return FirstRecharge.Claim(this, P_1);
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
			return EnterRecord(P_1);
		case "scene.userHandler.saveClientStore":
			SaveClientStore(P_1);
			Save();
			return new JsonObject { ["code"] = 200 };
		case "scene.userHandler.enterScene":
			return EnterScene(P_1);
		case "scene.playerHandler.enterScene":
			return EnterScene(P_1);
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
			return CreateSinglePlayerCopy(P_1);
		case "scene.copyHandler.canEnterCopy":
		{
			int mid = ReadInt(P_1, "mid", 0);
			string? reason = ((ReadInt(P_1, "mid", 0) > 0) ? CheckDungeonUnlock(mid) : null);
			return new JsonObject
			{
				["code"] = 200,
				["canEnter"] = (reason == null),
				["msg"] = (reason ?? string.Empty)
			};
		}
		case "scene.copyHandler.copyBuyCount":
			return BuyStageRuns(P_1, false);
		case "scene.copyHandler.buyDungeonTreasureCnt":
			return BuyStageRuns(P_1, true);
		case "scene.copyHandler.getCard":
			return StageCard(false);
		case "scene.copyHandler.turnCard":
			return StageCard(true);
		case "scene.copyHandler.getDungeonTreasureDrop":
			return NightmareTreasure(P_1, false);
		case "scene.copyHandler.getDungeonTreasureReward":
			return NightmareTreasure(P_1, true);
		case "scene.copyHandler.syncDropInfo":
			return SyncDropInfo(P_1);
		case "scene.copyHandler.finishSingleCopy":
			return FinishCopy(P_1);
		case "scene.characterHandler.getPower":
			return GetPower();
		case "scene.playerHandler.getAtkPoint":
			return GetAtkPoint(P_1);
		case "scene.characterHandler.changeJob":
			return ChangeJob(P_1);
		case "scene.equipHandler.fashionRenew":
		case "scene.fashionHandler.renew":
			return RenewFashion(P_1);
		case "scene.fashionHandler.discards":
			return DiscardFashions(P_1);
		case "scene.fashionHandler.advance":
			return FashionCompound(P_1);
		case "scene.fashionHandler.advanceByItem":
			return FashionBatchCompound(P_1);
		case "scene.fashionHandler.addBaoZhuExp":
			return FashionAddBaoZhuExp(P_1);
		case "scene.fashionHandler.fashionInheritNew":
			return FashionInherit(P_1);
		case "scene.characterHandler.putOnEquip":
			return PutOnEquip(P_1);
		case "scene.characterHandler.takeOffEquip":
			return TakeOffEquip(P_1);
		case "scene.characterHandler.setShowTitle":
			return SetShowTitle(P_1);
		case "scene.titleHandler.activeTitle":
		case "scene.equipHandler.activateTitle":
			return ActivateTitle(P_1);
		case "scene.equipHandler.equipTitle1":
			return EquipTitle(P_1);
		case "scene.characterHandler.heartUpgrade":
			return UpgradeHeart(P_1);
		case "scene.characterHandler.useMedical":
			return UseMedical(P_1);
		case "scene.characterHandler.resetAllSkill":
			return ResetAllSkill(P_1);
		case "scene.characterHandler.resetJob":
			return ResetJob(P_1);
		case "scene.petHandler.putOnEquip":
			return PutOnPetEquip(P_1);
		case "scene.petHandler.takeOffEquip":
			return TakeOffPetEquip(P_1);
		case "scene.petHandler.getPetFightPower":
			return GetPetFightPower(P_1);
		case "scene.petHandler.changeName":
			return ChangePetName(P_1);
		case "scene.petHandler.free":
			return FreePet(P_1);
		case "scene.petHandler.studySkill":
			return StudyPetSkill(P_1, "pet");
		case "scene.petHandler.studyAoyi":
			return StudyPetSkill(P_1, "aoyi");
		case "scene.petHandler.studyPassivitySkill":
			return StudyPetSkill(P_1, "passivity");
		case "scene.petHandler.removePassivitySkill":
			return RemovePetPassivitySkill(P_1);
		case "scene.petHandler.upgradeSkill":
			return UpgradePetSkill(P_1, "pet");
		case "scene.petHandler.upgradeAoyi":
			return UpgradePetSkill(P_1, "aoyi");
		case "scene.petHandler.upgradePassivitySkill":
			return UpgradePetSkill(P_1, "passivity");
		case "scene.petHandler.enableSwitch":
			return EnablePetSwitch(P_1);
		case "scene.petHandler.evolve":
			return EvolvePet(P_1);
		case "scene.petHandler.tryResetPetAttr":
			return ResetPetAttribute(P_1, confirm: false);
		case "scene.petHandler.confirmResetPetAttr":
			return ResetPetAttribute(P_1, confirm: true);
		case "scene.petHandler.activePetFacade":
			return ChangePetFacade(P_1, "active");
		case "scene.petHandler.changePetFacade":
			return ChangePetFacade(P_1, "use");
		case "scene.petHandler.setShowFace":
			return ChangePetFacade(P_1, "show");
		case "scene.petHandler.changeSex":
			return ChangePetSex(P_1);
		case "scene.petHandler.capture":
			return CapturePet(P_1);
		case "scene.animalHandler.rideHorse":
			return SetPetFightStatus(P_1, fight: true);
		case "scene.animalHandler.downHorse":
			return SetPetFightStatus(P_1, fight: false);
		case "scene.animalHandler.fightPet":
			return SetPetFightStatus(P_1, fight: true);
		case "scene.animalHandler.restPet":
			return SetPetFightStatus(P_1, fight: false);
		case "scene.animalHandler.freePet":
		case "scene.animalHandler.freeHorse":
			return FreePet(P_1);
		case "scene.fairyHandler.activeFairy":
			return ActivateFairy(P_1);
		case "scene.fairyHandler.upgrade":
			return UpgradeFairy(P_1);
		case "scene.fairyHandler.evolve":
			return EvolveFairy(P_1);
		case "scene.fairyHandler.fairyRandomTrain":
			return TrainFairy(P_1, -1);
		case "scene.fairyHandler.fairyFixTrain":
			return TrainFairy(P_1, ReadInt(P_1, "type", 0));
		case "scene.fairyHandler.upgradeHalo":
			return UpgradeFairyHalo(P_1);
		case "scene.mailHandler.getAllMail":
			return new JsonObject
			{
				["code"] = 200,
				["mails"] = new JsonArray(),
				["list"] = new JsonArray()
			};
        case "scene.shopHandler.getMall":
            return MallShelfContract.Handle(this, P_1);
        case "scene.shopHandler.getMysteryShop":
			return GetMysteryShop();
		case "scene.shopHandler.buyMall":
			return BuyMall(P_1);
		case "scene.shopHandler.batchBuyMall":
			return BatchBuyMall(P_1);
		case "scene.shopHandler.buy":
			return BuyShop(P_1);
		case "scene.shopHandler.buyMysteryShop":
			return BuyMysteryShop(P_1);
		case "scene.shopHandler.buyMysteryShopCount":
			return BuyMysteryShopCount(P_1);
		case "scene.skillHandler.skillUpgrade":
			return UpgradeSkill(P_1);
		case "scene.playerHandler.setPlayerkeyBoard":
			return SaveKeyboard(P_1);
		case "scene.itemHandler.useItem":
			return UseItem(P_1);
		case "scene.itemHandler.sellObject":
			return SellItem(P_1);
		case "scene.itemHandler.propExchange":
			return ExchangeProp(P_1);
		case "scene.itemHandler.composeAll":
		case "scene.itemHandler.compose":
			return ComposeItem(P_1);
		case "scene.itemHandler.updateComposeByTicket":
			return AddComposeExp(P_1);
		case "scene.equipHandler.refine":
			return RefineEquipment(P_1);
		case "scene.equipHandler.intensify":
			return IntensifyEquipment(P_1);
		case "scene.equipHandler.reset":
			return MutateEquipment(P_1, "reset");
		case "scene.equipHandler.resetAttr":
			return MutateEquipment(P_1, "resetAttr");
		case "scene.equipHandler.confirmReset":
			return MutateEquipment(P_1, "confirmReset");
		case "scene.equipHandler.advance":
			return AdvanceEquipment(P_1, useTicket: false);
		case "scene.equipHandler.advanceWithTicket":
			return AdvanceEquipment(P_1, useTicket: true);
		case "scene.equipHandler.inlay":
			return InlayEquipment(P_1);
		case "scene.equipHandler.inlayEquip":
			NormalizeLegacyInlayPayload(P_1);
			return InlayEquipment(P_1);
		case "scene.equipHandler.uninlay":
			return UninlayEquipment(P_1, all: false);
		case "scene.equipHandler.peelInlayEquip":
			NormalizeLegacyInlayPayload(P_1);
			return UninlayEquipment(P_1, all: false);
		case "scene.equipHandler.uninlayAll":
			return UninlayEquipment(P_1, all: true);
		case "scene.equipHandler.upgradeHoleQuality":
			return UpgradeEquipmentHole(P_1);
		case "scene.equipHandler.gemResolve":
			return ResolveGem(P_1);
		case "scene.equipHandler.dismantleEquip":
		case "scene.equipHandler.dismantle":
			return DismantleEquipment(P_1);
		case "scene.equipHandler.inject":
			return MutateEquipment(P_1, "inject");
		case "scene.equipHandler.equipRecast":
		case "scene.equipHandler.recast":
			return MutateEquipment(P_1, "recast");
		case "scene.equipHandler.recastSkill":
		case "scene.equipHandler.equipRecastSkill":
			return MutateEquipment(P_1, "recastSkill");
		case "scene.equipHandler.extract":
			return MutateEquipment(P_1, "extract");
		case "scene.equipHandler.inheritExtract":
			return MutateEquipment(P_1, "inherit");
		case "scene.equipHandler.lock":
			return MutateEquipment(P_1, "lock");
		case "scene.magicWeaponHandler.compose":
			return ComposeMagicWeapon(P_1);
		case "scene.magicWeaponHandler.upgrade":
			return UpgradeMagicWeapon(P_1, advance: false);
		case "scene.magicWeaponHandler.advance":
			return UpgradeMagicWeapon(P_1, advance: true);
		case "scene.magicWeaponHandler.tryResetAttr":
			return ResetMagicAttribute(P_1, false);
		case "scene.magicWeaponHandler.tryResetAttrFree":
		case "scene.magicWeaponHandler.tryResetAttrFreeVIP":
			return ResetMagicAttribute(P_1, false, immediate: true);
		case "scene.magicWeaponHandler.confirmResetAttr":
			return ResetMagicAttribute(P_1, confirm: true);
		case "scene.magicWeaponHandler.inlayRune":
			return InlayRune(P_1);
		case "scene.magicWeaponHandler.uninlayRune":
			return UninlayRune(P_1);
		case "scene.magicWeaponHandler.tryResetRuneAttr":
			return ResetRuneAttribute(P_1, confirm: false);
		case "scene.magicWeaponHandler.confirmResetRuneAttr":
			return ResetRuneAttribute(P_1, confirm: true);
		case "scene.magicWeaponHandler.inheritRune":
			return InheritRune(P_1);
		case "scene.magicWeaponHandler.tryResetLuckyAttr":
			return ResetMagicAttribute(P_1, confirm: false, luckyOnly: true);
		case "scene.magicWeaponHandler.confirmResetLuckyAttr":
			return ResetMagicAttribute(P_1, confirm: true, luckyOnly: true);
		case "scene.haloHandler.haloItemResolve":
			return ResolveHaloItem(P_1);
		case "scene.formationHandler.equip":
			return EquipFormation(P_1);
		case "scene.formationHandler.unequip":
		case "scene.formationHandler.unEquip":
			return UnequipFormation(P_1);
		case "scene.formationHandler.discardFormationFlag":
			return DiscardFormation(P_1);
		case "scene.formationHandler.formationFlagRest":
			return RestFormation(P_1, confirm: false);
		case "scene.formationHandler.formationFlagSureRest":
			return RestFormation(P_1, confirm: true);
		case "scene.formationHandler.oneKeyDiscardFormationFlag":
			return DiscardFormationBatch(P_1);
		case "scene.wingHandler.upgrade":
			return UpgradeWing(P_1);
		case "scene.wingHandler.activeFacade":
			return RepairWingFacade(P_1, activate: true);
		case "scene.wingHandler.changeFacade":
			return RepairWingFacade(P_1, activate: false);
		case "scene.wingHandler.inlay":
			return RepairWingInlay(P_1, inlay: true);
		case "scene.wingHandler.uninlay":
			return RepairWingInlay(P_1, inlay: false);
		case "scene.wingHandler.feathterAdvance":
			return RepairFeatherAdvance(P_1);
		case "scene.wingHandler.upgradeWingSkill":
			return RepairWingSkill(P_1);
		case "scene.wingHandler.featherVIPRest":
			return RepairFeatherWash(P_1, 0);
		case "scene.wingHandler.featherRest":
			return RepairFeatherWash(P_1, 1);
		case "scene.wingHandler.featherTicketRest":
			return RepairFeatherWash(P_1, 2);
		case "scene.wingHandler.featherSureRest":
			return RepairConfirmFeather(P_1);
		case "scene.wingHandler.discard":
			return RepairDiscardFeather(P_1, batch: false);
		case "scene.wingHandler.oneKeyDiscard":
			return RepairDiscardFeather(P_1, batch: true);
		case "scene.characterHandler.setWingSkillInWar":
			return RepairWingSkillEquip(P_1);
		case "scene.equipSecondHandler.activeWing":
			return ActivateWing(P_1);
		case "scene.equipSecondHandler.equipWing":
			return EquipWing(P_1, equip: true);
		case "scene.equipSecondHandler.unEquipWing":
			return EquipWing(P_1, equip: false);
		case "scene.equipSecondHandler.activeWingFace":
			return UpdateWingFace(P_1, activate: true);
		case "scene.equipSecondHandler.changeWingFace":
			return UpdateWingFace(P_1, activate: false);
		case "scene.equipSecondHandler.inlayFeather":
			return RepairWingInlay(P_1, inlay: true);
		case "scene.equipSecondHandler.peelInlayFeather":
			return RepairWingInlay(P_1, inlay: false);
		case "scene.equipSecondHandler.featherAdvance":
			return RepairFeatherAdvance(P_1);
		case "scene.equipSecondHandler.changeWingQuality":
			return ChangeWingQuality(P_1);
		case "scene.equipSecondHandler.tryResetFeather":
		case "scene.equipSecondHandler.resetFeather":
		case "scene.equipSecondHandler.featherLuckReset":
		case "scene.equipSecondHandler.confirmResetFeather":
			return EchoFeatureMutation(P_1, "feather");
		case "scene.equipSecondHandler.disassembledFeather":
		case "scene.equipSecondHandler.oneKeyDisassembledFeather":
			return DisassembleWingFeather(P_1);
		case "scene.haloHandler.activeHalo":
			return ActivateHalo(P_1);
		case "scene.haloHandler.trainHalo":
			return TrainHalo(P_1);
		case "scene.haloHandler.equipHalo":
			return EquipHalo(P_1);
		case "scene.haloHandler.activeFacade":
			return UpdateHaloFacade(P_1, active: true);
		case "scene.haloHandler.changeFacade":
			return UpdateHaloFacade(P_1, active: false);
		case "scene.haloHandler.getDungeonId":
			return new JsonObject
			{
				["code"] = 200,
				["dungeonId"] = 42
			};
		case "scene.haloHandler.buyHaloRewardCnt":
			return BuyHaloReward(P_1);
		case "scene.characterHandler.setShowWing":
			return RepairWingVisibility(P_1);
		case "scene.playerHandler.setShowWing":
			return RepairWingVisibility(P_1);
		case "scene.characterHandler.setShowHalo":
			return SetFeatureVisibility(P_1, "showHalo");
		case "scene.skillHandler.secretItemResolve":
			return ResolveSecretItem(P_1);
		case "scene.petHandler.petHorseSwitch":
			return SwitchPetForm(P_1);
		case "scene.questHandler.acceptQuest":
			return AcceptQuest(P_1);
		case "scene.dailyTaskHandler.dailyTaskSignIn":
			return DailyTaskSignIn(P_1);
		case "scene.dailyTaskHandler.getReward":
			return DailyTaskReward(P_1);
		case "scene.questHandler.commitQuest":
			return CommitQuest(P_1);
		case "scene.questHandler.giveUpQuest":
			return GiveUpQuest(P_1);
		case "scene.questHandler.activeAddQuestProgress":
			return AddQuestProgress(P_1);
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
			return HandleLocalEntityRoute(P_0, P_1);
		}
	}

	private JsonObject HandleCoreBeforeWardrobe(string P_0, JsonObject P_1)
	{
		return QuestRecovery.Handle(this, P_0, P_1);
	}

	private JsonObject HandleCoreBeforeVipGift(string P_0, JsonObject P_1)
	{
		return WardrobeContract.Handle(this, P_0, P_1);
	}

	private JsonObject HandleCoreBeforeCurrency(string P_0, JsonObject P_1)
	{
		return VipGiftContract.Handle(this, P_0, P_1);
	}

	private int GetMoneyBeforeCurrency(string P_0)
	{
		return P_0 switch
		{
			"ticket" => ReadInt(user, "ticket", 0), 
			"yuanbao" => ReadInt(user, "yuanbao", 0), 
			"spirit" => ReadInt(info["p1"]?.AsObject(), "spirit", ReadInt(user, "jingshu", 0)), 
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
			user["jingshu"] = P_1;
			info["jingshu"] = P_1;
			info["spirit"] = P_1;
			if (jsonObject != null)
			{
				jsonObject["spirit"] = P_1;
			}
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

	private JsonObject HandleCoreBeforeCardHouse(string P_0, JsonObject P_1)
	{
		return CurrencyContract.Handle(this, P_0, P_1);
	}

	private JsonObject HandleCoreBeforeFullMall(string P_0, JsonObject P_1)
	{
		return CardHouseContract.Handle(this, P_0, P_1);
	}

	private JsonObject HandleCoreBeforeFeatureAvailability(string P_0, JsonObject P_1)
	{
		return FullMallContract.Handle(this, P_0, P_1);
	}

	private JsonObject ComposeItem(JsonObject P_0)
	{
		return EconomySafety.ComposeItem(this, P_0);
	}

	private JsonObject HandleCore(string P_0, JsonObject P_1)
	{
		return RecordHandlerContract.Handle(this, P_0, P_1);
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

	private JsonObject HandleCoreBeforeMonthlySignin(string P_0, JsonObject P_1)
	{
		return ExchangeHandlerContract.Handle(this, P_0, P_1);
	}

	private JsonObject CreateSinglePlayerCopyBeforeActivityChallenge(JsonObject P_0)
	{
		return StarSealContract.Create(this, P_0);
	}

	private JsonObject HandleCoreBeforeActivityChallenge(string P_0, JsonObject P_1)
	{
		return MonthlySigninContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalStriveGifts(string P_0, JsonObject P_1)
	{
		return ActivityChallengeContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalMonthCard(string P_0, JsonObject P_1)
	{
		return StriveGiftHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalPetElfLottery(string P_0, JsonObject P_1)
	{
		return MonthCardHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalJumpContract(string P_0, JsonObject P_1)
	{
		return PetElfLotteryHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalDouble11(string P_0, JsonObject P_1)
	{
		return JumpHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalThreeHit(string P_0, JsonObject P_1)
	{
		return Double11HandlerContract.Handle(this, P_0, P_1);
	}

	internal int GetMoneyBeforeLocalThreeHit(string P_0)
	{
		return CurrencyContract.GetMoney(this, P_0);
	}

	internal void SetMoneyBeforeLocalThreeHit(string P_0, int P_1)
	{
		CurrencyContract.SetMoney(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalGrowth(string P_0, JsonObject P_1)
	{
		return DailyHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalAchievement(string P_0, JsonObject P_1)
	{
		return LivenessHandlerContract.Handle(this, P_0, P_1);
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

	internal JsonObject HandleCoreBeforeLocalGrowthBeforeLocalDaily(string P_0, JsonObject P_1)
	{
		return ThreeHitHandlerContract.Handle(this, P_0, P_1);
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

	internal JsonObject HandleCoreBeforeLocalLevelGift(string P_0, JsonObject P_1)
	{
		return AchievementHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalPetTrial(string P_0, JsonObject P_1)
	{
		return GiftHandlerContract.Handle(this, P_0, P_1);
	}

	internal int GetMoneyBeforeLocalPetTrial(string P_0)
	{
		return ThreeHitHandlerContract.GetMoney(this, P_0);
	}

	internal void SetMoneyBeforeLocalPetTrial(string P_0, int P_1)
	{
		ThreeHitHandlerContract.SetMoney(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalDemonTower(string P_0, JsonObject P_1)
	{
		return PetTrialHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject HandleCoreBeforeLocalBagCapacity(string P_0, JsonObject P_1)
	{
		return GiftHandlerContract.Handle(this, P_0, P_1);
	}

	internal void NormalizeInfoBeforeLocalBagCapacity(JsonObject P_0)
	{
		Ensure("uid", P_0["uid"]?.DeepClone() ?? ((JsonNode)100));
		Ensure("name", P_0["name"]?.DeepClone() ?? ((JsonNode?)"本地玩家"));
		Ensure("sceneId", 1);
		Ensure("serverTime", DateTimeOffset.UtcNow.ToUnixTimeMilliseconds());
		Ensure("gmLevel", 9);
		Ensure("newPlayerStartTime", 0);
		Ensure("newRank", 0);
		Ensure("dungeon", new JsonArray());
		if (!StoryPrototype.IsStory(this))
		{
			JsonArray jsonArray = info["dungeon"] as JsonArray;
			if (jsonArray == null)
			{
				jsonArray = new JsonArray();
				info["dungeon"] = jsonArray;
			}
			JsonObject jsonObject = jsonArray.OfType<JsonObject>().FirstOrDefault((JsonObject record) => ReadInt(record, "id", 0) == 36);
			if (jsonObject == null)
			{
				jsonObject = new JsonObject { ["id"] = 36 };
				jsonArray.Add(jsonObject);
			}
			jsonObject["passNum"] = Math.Max(1, ReadInt(jsonObject, "passNum", 0));
			jsonObject["dailyCount"] = ReadInt(jsonObject, "dailyCount", 0);
			jsonObject["allCount"] = Math.Max(1, ReadInt(jsonObject, "allCount", 0));
			jsonObject["star"] = Math.Max(1, ReadInt(jsonObject, "star", 0));
			jsonObject["starInfo"] = Math.Max(1, ReadInt(jsonObject, "starInfo", 0));
		}
		Ensure("energyOfflineDay", 0);
		Ensure("masterUid", 0);
		Ensure("teacherMoneyReward", 0);
		Ensure("power", 0);
		Ensure("ticket", ReadInt(P_0, "ticket", 1000000));
		Ensure("pointTicket", ReadInt(P_0, "ticket", 1000000));
		Ensure("yuanbao", ReadInt(P_0, "yuanbao", 1000000));
		Ensure("jingshu", ReadInt(P_0, "jingshu", 1000000));
		Ensure("spirit", ReadInt(P_0, "jingshu", 1000000));
		Ensure("baoquan", ReadInt(P_0, "baoquan", 1000000));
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
		if (!StoryPrototype.IsStory(this))
		{
			foreach (JsonObject item in (from pair in info["roleLoadouts"].AsObject()
				select pair.Value).OfType<JsonObject>())
			{
				item["level"] = MaxRoleLevel;
				item["exp"] = 0;
				item["expMax"] = expCatalog.GetUpgradeExp(MaxRoleLevel);
				if (item["heart"] is JsonObject obj)
				{
					RemoveNumericKeysOutsideRange(obj, 10001, 10006);
				}
			}
		}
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
		if (!StoryPrototype.IsStory(this) && jsonObject6["local_item_101006305"] == null)
		{
			jsonObject6["local_item_101006305"] = new JsonObject
			{
				["id"] = 101006305,
				["entityId"] = "local_item_101006305",
				["type"] = "item",
				["part"] = "item",
				["count"] = 99
			};
		}
		JsonObject jsonObject7 = info["task"].AsObject();
		if (jsonObject7["quest"] == null || !(jsonObject7["quest"] is JsonArray))
		{
			jsonObject7["quest"] = new JsonArray();
		}
		JsonArray jsonArray2 = jsonObject7["quest"].AsArray();
		if (!StoryPrototype.IsStory(this))
		{
			if (jsonArray2.Count == 0)
			{
				jsonArray2.Add(new JsonObject
				{
					["id"] = 2,
					["status"] = 1,
					["taskClass"] = 0,
					["progress"] = new JsonObject()
				});
			}
			int questId;
			for (questId = 2; questId <= 8; questId++)
			{
				if (!jsonArray2.OfType<JsonObject>().Any((JsonObject quest) => ReadInt(quest, "id", 0) == questId))
				{
					jsonArray2.Add(new JsonObject
					{
						["id"] = questId,
						["status"] = 1,
						["taskClass"] = 0,
						["progress"] = new JsonObject()
					});
				}
			}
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
		Ensure(jsonObject8, "baoquan", ReadInt(P_0, "baoquan", 1000000));
		Ensure(jsonObject8, "campId", 1);
		Ensure(jsonObject8, "ps", 1);
		Ensure(jsonObject8, "protectPoint", -1);
		Ensure(jsonObject8, "walkSpeed", 80);
		Ensure(jsonObject8, "showWing", 1);
		Ensure(jsonObject8, "showHalo", 1);
		Ensure(jsonObject8, "wingSkill", 9000101);
		Ensure(jsonObject8, "haloId", ReadInt(info["halo"]?.AsObject(), "body", 230010001));
		Ensure(jsonObject8, "haloFacadeId", 231010001);
		jsonObject8["pointTicket"] = ReadInt(P_0, "ticket", 1000000);
		jsonObject8["yuanbao"] = ReadInt(P_0, "yuanbao", 1000000);
		jsonObject8["spirit"] = ReadInt(P_0, "jingshu", 1000000);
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
		EnsureStarterEquipment(info, jsonObject8, num2);
		AddStarterPets(info, jsonObject8);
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

	internal JsonObject HandleCoreBeforeLocalCyclicTrial(string P_0, JsonObject P_1)
	{
		return RecordHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalCyclicTrial()
	{
		return RecordHandlerContract.Entry(this);
	}

	internal JsonObject HandleCoreBeforeLocalDailyFour(string P_0, JsonObject P_1)
	{
		return RebirthTowerHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalDailyFour()
	{
		return RebirthTowerHandlerContract.Entry(this);
	}

	internal JsonObject HandleCoreBeforeLocalHoliday(string P_0, JsonObject P_1)
	{
		return DailyFourHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalHoliday()
	{
		return DailyFourHandlerContract.Entry(this);
	}

	internal JsonObject HandleCoreBeforeLocalStarMaze(string P_0, JsonObject P_1)
	{
		return HolidayHandlerContract.Handle(this, P_0, P_1);
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalStarMaze()
	{
		return HolidayHandlerContract.Entry(this);
	}

	internal JsonObject HandleCoreBeforeLocalFreeMaze(string P_0, JsonObject P_1)
	{
		return StarMazeHandlerContract.Handle(this, P_0, P_1);
	}

	internal double GetEffectiveRoleAttributeBeforeLocalMaxCollection(JsonObject P_0, string P_1)
	{
		double num = Math.Max(0.0, ReadDouble(P_0, P_1, 0.0)) + WingAttribute(P_0, P_1);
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
		return num;
	}

	internal JsonObject BuildClientEntryInfoBeforeLocalMaxCollection()
	{
		return RecordHandlerContract.Entry(this);
	}
}
