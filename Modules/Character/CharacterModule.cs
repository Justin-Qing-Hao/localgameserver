using System;
using System.Collections.Generic;
using System.Text.Json.Nodes;

/// <summary>角色、技能和称号。</summary>
internal sealed partial class CharacterModule(GameState game)
{
	internal void Register(Dictionary<string, Func<JsonObject, JsonObject>> routes)
	{
		routes.Add("scene.characterHandler.getPower", _ => game.Power.Response());
		routes.Add("scene.playerHandler.getAtkPoint", _ => game.Power.Response());
		routes.Add("scene.characterHandler.changeJob", payload => SkillLifecycle.ChangeProfession(game, payload));
		routes.Add("scene.characterHandler.setShowTitle", SetShowTitle);
		routes.Add("scene.titleHandler.activeTitle", ActivateTitle);
		routes.Add("scene.equipHandler.activateTitle", ActivateTitle);
		routes.Add("scene.equipHandler.equipTitle1", EquipTitle);
		routes.Add("scene.characterHandler.heartUpgrade", payload => HeartLifecycle.Upgrade(game, payload));
		routes.Add("scene.characterHandler.useMedical", payload => HeartLifecycle.Medical(game, payload));
		routes.Add("scene.characterHandler.resetAllSkill", payload => SkillLifecycle.ResetSkills(game, payload));
		routes.Add("scene.characterHandler.resetJob", payload => SkillLifecycle.ResetProfession(game, payload));
		routes.Add("scene.skillHandler.upgradeSecretSkill", payload => ChangeSecretSkill(payload, true));
		routes.Add("scene.skillHandler.equipSecretSill", payload => ChangeSecretSkill(payload, false));
		routes.Add("scene.skillHandler.skillUpgrade", payload => SkillLifecycle.Upgrade(game, payload));
		routes.Add("scene.playerHandler.setPlayerkeyBoard", payload => ProgressConsistency.SaveKeyboard(game, payload));
	}
}
