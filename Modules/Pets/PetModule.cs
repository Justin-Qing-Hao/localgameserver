using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;
using static GameState;

/// <summary>宠物、坐骑和幻兽。</summary>
internal sealed partial class PetModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.petHandler.rebirthWithSystem", SystemRebirth);
		routes.Add("scene.petHandler.putOnEquip", PutOnPetEquip);
		routes.Add("scene.petHandler.takeOffEquip", TakeOffPetEquip);
		routes.Add("scene.petHandler.getPetFightPower", GetPetFightPower);
		routes.Add("scene.petHandler.changeName", ChangePetName);
		routes.Add("scene.petHandler.free", FreePet);
		routes.Add("scene.petHandler.studySkill", payload => StudyPetSkill(payload, "pet"));
		routes.Add("scene.petHandler.studyAoyi", payload => StudyPetSkill(payload, "aoyi"));
		routes.Add("scene.petHandler.studyPassivitySkill", payload => ChangePotential(payload, false));
		routes.Add("scene.petHandler.removePassivitySkill", payload => ChangePotential(payload, true));
		routes.Add("scene.petHandler.upgradeSkill", payload => UpgradePetSkill(payload, "pet"));
		routes.Add("scene.petHandler.upgradeAoyi", payload => UpgradePetSkill(payload, "aoyi"));
		routes.Add("scene.petHandler.upgradePassivitySkill", payload => UpgradePetSkill(payload, "passivity"));
		routes.Add("scene.petHandler.enableSwitch", EnablePetSwitch);
		routes.Add("scene.petHandler.evolve", EvolvePet);
		routes.Add("scene.petHandler.tryResetPetAttr", payload => ResetPetAttribute(payload, confirm: false));
		routes.Add("scene.petHandler.confirmResetPetAttr", payload => ResetPetAttribute(payload, confirm: true));
		routes.Add("scene.petHandler.activePetFacade", payload => ChangePetFacade(payload, "active"));
		routes.Add("scene.petHandler.changePetFacade", payload => ChangePetFacade(payload, "use"));
		routes.Add("scene.petHandler.setShowFace", payload => ChangePetFacade(payload, "show"));
		routes.Add("scene.petHandler.changeSex", ChangePetSex);
		routes.Add("scene.petHandler.capture", CapturePet);
		routes.Add("scene.animalHandler.rideHorse", payload => SetPetFightStatus(payload, fight: true));
		routes.Add("scene.animalHandler.downHorse", payload => SetPetFightStatus(payload, fight: false));
		routes.Add("scene.animalHandler.fightPet", payload => SetPetFightStatus(payload, fight: true));
		routes.Add("scene.animalHandler.restPet", payload => SetPetFightStatus(payload, fight: false));
		routes.Add("scene.animalHandler.freePet", FreePet);
		routes.Add("scene.animalHandler.freeHorse", FreePet);
		routes.Add("scene.fairyHandler.activeFairy", payload => FairyContract.ActivateFairy(game, payload));
		routes.Add("scene.fairyHandler.upgrade", payload => FairyContract.UpgradeFairy(game, payload));
		routes.Add("scene.fairyHandler.evolve", payload => FairyContract.EvolveFairy(game, payload));
		routes.Add("scene.fairyHandler.fairyRandomTrain", payload => FairyContract.TrainFairy(game, payload, -1));
		routes.Add("scene.fairyHandler.fairyFixTrain", payload => FairyContract.TrainFairy(game, payload, ReadInt(payload, "type", 0)));
		routes.Add("scene.fairyHandler.upgradeHalo", payload => FairyContract.UpgradeFairyHalo(game, payload));
		routes.Add("scene.petHandler.petHorseSwitch", SwitchPetForm);
	}

	private JsonObject PetRule(string table, string key) => game.Config.Client(table)[key] as JsonObject;

	// 真灵和普通宠物装备共用穿脱协议，必须按 type 区分，避免同一请求被处理两次。
	internal JsonObject TrySpecialRequest(string route, JsonObject payload)
	{
		var lottery = PetElfLotteryHandlerContract.TryHandle(game, route, payload);
		if (lottery != null) return lottery;
		return route switch
		{
			"scene.petHandler.putOnEquip" or "scene.petHandler.takeOffEquip" when payload?["type"]?.ToString() == "petElf" =>
				game.ApplyEquipmentChange(() => ChangeElfEquipment(payload, route == "scene.petHandler.takeOffEquip")),
			"scene.petHandler.refinePetElf" or "scene.petHandler.advancePetElf" or
			"scene.petHandler.rebirthPetElf" or "scene.petHandler.freePetElf" =>
				game.ApplyEquipmentChange(() => GrowElf(route, payload)),
			_ => null
		};
	}
}
