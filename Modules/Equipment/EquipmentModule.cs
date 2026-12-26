using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>装备、时装、法宝、阵法、翅膀和光环。</summary>
internal sealed partial class EquipmentModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.equipHandler.fashionRenew", RenewFashion);
		routes.Add("scene.fashionHandler.renew", RenewFashion);
		routes.Add("scene.fashionHandler.discards", DiscardFashions);
		routes.Add("scene.fashionHandler.advance", FashionCompound);
		routes.Add("scene.fashionHandler.advanceByItem", FashionBatchCompound);
		routes.Add("scene.fashionHandler.addBaoZhuExp", FashionAddBaoZhuExp);
		routes.Add("scene.fashionHandler.fashionInheritNew", FashionInherit);
		routes.Add("scene.characterHandler.putOnEquip", PutOnEquip);
		routes.Add("scene.characterHandler.takeOffEquip", TakeOffEquip);
		routes.Add("scene.characterHandler.strengthPart", StrengthPart);
		routes.Add("scene.characterHandler.equOrvPart", ToggleSpiritOrb);
		routes.Add("scene.characterHandler.setShowNewEquip", SetShowNewEquip);
		routes.Add("scene.equipHandler.refine", RefineEquipment);
		routes.Add("scene.equipHandler.intensify", IntensifyEquipment);
		routes.Add("scene.equipHandler.reset", payload => MutateEquipment(payload, "reset"));
		routes.Add("scene.equipHandler.resetAttr", payload => MutateEquipment(payload, "resetAttr"));
		routes.Add("scene.equipHandler.confirmReset", payload => MutateEquipment(payload, "confirmReset"));
		routes.Add("scene.equipHandler.advance", payload => AdvanceEquipment(payload, useTicket: false));
		routes.Add("scene.equipHandler.advanceWithTicket", payload => AdvanceEquipment(payload, useTicket: true));
		routes.Add("scene.equipHandler.inlay", InlayEquipment);
		routes.Add("scene.equipHandler.inlayEquip", payload => LegacyInlay(payload, remove: false));
		routes.Add("scene.equipHandler.uninlay", payload => UninlayEquipment(payload, all: false));
		routes.Add("scene.equipHandler.peelInlayEquip", payload => LegacyInlay(payload, remove: true));
		routes.Add("scene.equipHandler.uninlayAll", payload => UninlayEquipment(payload, all: true));
		routes.Add("scene.equipHandler.upgradeHoleQuality", UpgradeEquipmentHole);
		routes.Add("scene.equipHandler.dismantleEquip", DismantleEquipment);
		routes.Add("scene.equipHandler.dismantle", DismantleEquipment);
		routes.Add("scene.equipHandler.inject", payload => MutateEquipment(payload, "inject"));
		routes.Add("scene.equipHandler.equipRecast", payload => MutateEquipment(payload, "recast"));
		routes.Add("scene.equipHandler.recast", payload => MutateEquipment(payload, "recast"));
		routes.Add("scene.equipHandler.recastSkill", payload => MutateEquipment(payload, "recastSkill"));
		routes.Add("scene.equipHandler.equipRecastSkill", payload => MutateEquipment(payload, "recastSkill"));
		routes.Add("scene.equipHandler.extract", payload => MutateEquipment(payload, "extract"));
		routes.Add("scene.equipHandler.inheritExtract", payload => MutateEquipment(payload, "inherit"));
		routes.Add("scene.equipHandler.lock", payload => MutateEquipment(payload, "lock"));
		routes.Add("scene.magicWeaponHandler.compose", ComposeMagicWeapon);
		routes.Add("scene.magicWeaponHandler.upgrade", payload => UpgradeMagicWeapon(payload, advance: false));
		routes.Add("scene.magicWeaponHandler.advance", payload => UpgradeMagicWeapon(payload, advance: true));
		routes.Add("scene.magicWeaponHandler.tryResetAttr", payload => RelicLifecycle.TryReset(game, payload, RelicLifecycle.ResetMode.Stone));
		routes.Add("scene.magicWeaponHandler.tryResetAttrFree", payload => RelicLifecycle.TryReset(game, payload, RelicLifecycle.ResetMode.Materials));
		routes.Add("scene.magicWeaponHandler.tryResetAttrFreeVIP", payload => RelicLifecycle.TryReset(game, payload, RelicLifecycle.ResetMode.Vip));
		routes.Add("scene.magicWeaponHandler.confirmResetAttr", payload => RelicLifecycle.ConfirmReset(game, payload, prayer: false));
		routes.Add("scene.magicWeaponHandler.inlayRune", InlayRune);
		routes.Add("scene.magicWeaponHandler.uninlayRune", UninlayRune);
		routes.Add("scene.magicWeaponHandler.tryResetRuneAttr", payload => ResetRuneAttribute(payload, confirm: false));
		routes.Add("scene.magicWeaponHandler.confirmResetRuneAttr", payload => ResetRuneAttribute(payload, confirm: true));
		routes.Add("scene.magicWeaponHandler.inheritRune", InheritRune);
		routes.Add("scene.magicWeaponHandler.tryResetLuckyAttr", payload => RelicLifecycle.TryReset(game, payload, RelicLifecycle.ResetMode.Prayer));
		routes.Add("scene.magicWeaponHandler.confirmResetLuckyAttr", payload => RelicLifecycle.ConfirmReset(game, payload, prayer: true));
		routes.Add("scene.formationHandler.equip", EquipFormation);
		routes.Add("scene.formationHandler.unequip", UnequipFormation);
		routes.Add("scene.formationHandler.unEquip", UnequipFormation);
		routes.Add("scene.formationHandler.discardFormationFlag", DiscardFormation);
		routes.Add("scene.formationHandler.formationFlagRest", payload => RestFormation(payload, confirm: false));
		routes.Add("scene.formationHandler.formationFlagSureRest", payload => RestFormation(payload, confirm: true));
		routes.Add("scene.formationHandler.oneKeyDiscardFormationFlag", DiscardFormationBatch);
		routes.Add("scene.wingHandler.upgrade", UpgradeWing);
		routes.Add("scene.wingHandler.activeFacade", payload => RepairWingFacade(payload, activate: true));
		routes.Add("scene.wingHandler.changeFacade", payload => RepairWingFacade(payload, activate: false));
		routes.Add("scene.wingHandler.inlay", payload => RepairWingInlay(payload, inlay: true));
		routes.Add("scene.wingHandler.uninlay", payload => RepairWingInlay(payload, inlay: false));
		routes.Add("scene.wingHandler.feathterAdvance", RepairFeatherAdvance);
		routes.Add("scene.wingHandler.upgradeWingSkill", RepairWingSkill);
		routes.Add("scene.wingHandler.featherVIPRest", payload => RepairFeatherWash(payload, 0));
		routes.Add("scene.wingHandler.featherRest", payload => RepairFeatherWash(payload, 1));
		routes.Add("scene.wingHandler.featherTicketRest", payload => RepairFeatherWash(payload, 2));
		routes.Add("scene.wingHandler.featherSureRest", RepairConfirmFeather);
		routes.Add("scene.wingHandler.discard", payload => RepairDiscardFeather(payload, batch: false));
		routes.Add("scene.wingHandler.oneKeyDiscard", payload => RepairDiscardFeather(payload, batch: true));
		routes.Add("scene.characterHandler.setWingSkillInWar", RepairWingSkillEquip);
		routes.Add("scene.equipSecondHandler.activeWing", ActivateWing);
		routes.Add("scene.equipSecondHandler.equipWing", payload => EquipWing(payload, equip: true));
		routes.Add("scene.equipSecondHandler.unEquipWing", payload => EquipWing(payload, equip: false));
		routes.Add("scene.equipSecondHandler.activeWingFace", payload => UpdateWingFace(payload, activate: true));
		routes.Add("scene.equipSecondHandler.changeWingFace", payload => UpdateWingFace(payload, activate: false));
		routes.Add("scene.equipSecondHandler.inlayFeather", payload => RepairWingInlay(payload, inlay: true));
		routes.Add("scene.equipSecondHandler.peelInlayFeather", payload => RepairWingInlay(payload, inlay: false));
		routes.Add("scene.equipSecondHandler.featherAdvance", RepairFeatherAdvance);
		routes.Add("scene.equipSecondHandler.changeWingQuality", ChangeWingQuality);
		routes.Add("scene.equipSecondHandler.tryResetFeather", payload => EchoFeatureMutation(payload, "feather"));
		routes.Add("scene.equipSecondHandler.resetFeather", payload => EchoFeatureMutation(payload, "feather"));
		routes.Add("scene.equipSecondHandler.featherLuckReset", payload => EchoFeatureMutation(payload, "feather"));
		routes.Add("scene.equipSecondHandler.confirmResetFeather", payload => EchoFeatureMutation(payload, "feather"));
		routes.Add("scene.equipSecondHandler.disassembledFeather", DisassembleWingFeather);
		routes.Add("scene.equipSecondHandler.oneKeyDisassembledFeather", DisassembleWingFeather);
		routes.Add("scene.haloHandler.activeHalo", ActivateHalo);
		routes.Add("scene.haloHandler.trainHalo", TrainHalo);
		routes.Add("scene.haloHandler.equipHalo", EquipHalo);
		routes.Add("scene.haloHandler.activeFacade", payload => UpdateHaloFacade(payload, active: true));
		routes.Add("scene.haloHandler.changeFacade", payload => UpdateHaloFacade(payload, active: false));
		routes.Add("scene.haloHandler.getDungeonId", _ => new JsonObject { ["code"] = 200, ["dungeonId"] = 42 });
		routes.Add("scene.haloHandler.buyHaloRewardCnt", BuyHaloReward);
		routes.Add("scene.characterHandler.setShowWing", RepairWingVisibility);
		routes.Add("scene.playerHandler.setShowWing", RepairWingVisibility);
		routes.Add("scene.characterHandler.setShowHalo", SetHaloVisibility);
	}

	private JsonObject LegacyInlay(JsonObject payload, bool remove)
	{
		NormalizeLegacyInlayPayload(payload);
		return remove ? UninlayEquipment(payload, all: false) : InlayEquipment(payload);
	}

	internal void PrepareFormation(JsonObject reply)
	{
		if (reply["info"] is not JsonObject info) return;
		ExtraEquipmentGrants.Normalize(game);
		ExtraEquipmentGrants.RepairBag(game);
		if (info["bag"] is JsonObject bag && game.info["bag"]?["formationFlag"] is JsonObject flags)
			bag["formationFlag"] = flags.DeepClone();
		info["formation"] = game.info["formation"]?.DeepClone() ?? new JsonObject();
	}

	internal JsonObject TrySocket(string route, JsonObject payload)
	{
		bool formation = route is "scene.formationHandler.equip" or "scene.formationHandler.unequip";
		if (!formation && route is not ("scene.magicWeaponHandler.inlayRune" or "scene.magicWeaponHandler.uninlayRune"))
			return null;

		return game.ApplyEquipmentChange(() =>
		{
			var reply = ExtraEquipmentGrants.TryHandle(game, route, payload);
			if (ReadInt(reply, "code", -1) != 200) return reply;
			if (formation) game.Power.Refresh().Attach(reply);
			game.Save();
			return reply;
		});
	}
}
