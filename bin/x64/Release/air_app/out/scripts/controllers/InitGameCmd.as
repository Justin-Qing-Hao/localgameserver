package controllers
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.proxy.BuffBuyProxy;
   import com.wdcgame.engine.model.proxy.BuffProxy;
   import com.wdcgame.engine.model.proxy.ChapterRoleProxy;
   import com.wdcgame.engine.model.proxy.DungeonItemProxy;
   import com.wdcgame.engine.model.proxy.DungeonRoleProxy;
   import com.wdcgame.engine.model.proxy.DungeonTryPlayProxy;
   import com.wdcgame.engine.model.proxy.LevelProxy;
   import com.wdcgame.engine.model.proxy.MAIProxy;
   import com.wdcgame.engine.model.proxy.MonsterProxy;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.engine.model.proxy.NpcProxy;
   import com.wdcgame.engine.model.proxy.PvpNameProxy;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.engine.model.proxy.RoleProxy;
   import com.wdcgame.engine.model.proxy.SceneProxy;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.controller.AutoInitModuleDataCmd;
   import com.ywxgame.controller.BattleOverCmd;
   import com.ywxgame.controller.CheckModuleNoticeCmd;
   import com.ywxgame.controller.FashionSuitCmd;
   import com.ywxgame.controller.GotoBattleCheckCmd;
   import com.ywxgame.controller.InitModuleDataCmd;
   import com.ywxgame.controller.InitSkillLevelCmd;
   import com.ywxgame.controller.OnlineTaskCmd;
   import com.ywxgame.controller.PersonAndShowCmd;
   import com.ywxgame.controller.PingRoomCmd;
   import com.ywxgame.controller.SavePasswordCmd;
   import com.ywxgame.controller.SecondPasswordCmd;
   import com.ywxgame.controller.UserLevelAndTaskChangeCmd;
   import com.ywxgame.controller.WantGoWhereCmd;
   import controllers.battle.AddSceneBuffInBattleCmd;
   import controllers.battle.AgainFightCmd;
   import controllers.battle.CatchPetCmd;
   import controllers.battle.CatchPetCompleteCmd;
   import controllers.battle.ClickBattleBottomButton;
   import controllers.battle.CommandFromBattleCmd;
   import controllers.battle.ContinueGameCmd;
   import controllers.battle.CreateResurrectionCmd;
   import controllers.battle.DropItemCmd;
   import controllers.battle.EnterGatewayCmd;
   import controllers.battle.EntityDeadCmd;
   import controllers.battle.FinishNewBattleCompleteCmd;
   import controllers.battle.GameOverCmd;
   import controllers.battle.MissonCompleteCmd;
   import controllers.battle.PickUpDropItemCmd;
   import controllers.battle.RevivePlayerCmd;
   import controllers.battle.StageClearCmd;
   import controllers.battle.TeamRevivePlayerCmd;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import controllers.battle.qc.QCOnServerFrame;
   import controllers.battle.qc.QCReceiveKey;
   import controllers.battle.qc.QCSendKey;
   import controllers.battle.teams.CreateTeamCmd;
   import controllers.battle.teams.CreateTeamOkCmd;
   import controllers.battle.teams.ShowTeamCmd;
   import controllers.battle.teams.TeamCreateCmd;
   import controllers.battle.teams.TeamLoginServerCmd;
   import controllers.battle.teams.TeamOperateCmd;
   import controllers.battle.union.ContinueGameUnionBossCmd;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import controllers.battle.union.UnionBossSendDamageCmd;
   import controllers.battle.union.WorldBossSendDamageCmd;
   import controllers.cbw.CreateCbwEditerCmd;
   import controllers.createModule.CloseModuleCmd;
   import controllers.createModule.CreateChatPrivateCmd;
   import controllers.createModule.CreateEffectCmd;
   import controllers.createModule.CreateGmCmd;
   import controllers.createModule.CreateMatchEntry;
   import controllers.createModule.CreateModuleCmd;
   import controllers.createModule.CreateTextEffectCmd;
   import controllers.createModule.CreateToolCmd;
   import controllers.item.ArrowNextCmd;
   import controllers.item.AutoSetKeyBoardCmd;
   import controllers.item.BuyBattleCountCmd;
   import controllers.item.ChangeEquipmentCmd;
   import controllers.item.ConsumeItemCmd;
   import controllers.item.FastBuyItemCmd;
   import controllers.item.GameOverShowItemCmd;
   import controllers.item.GiveItemCmd;
   import controllers.item.GoFightCmd;
   import controllers.item.PetChangeCmd;
   import controllers.item.PutdownItemCmd;
   import controllers.item.PutonItemCmd;
   import controllers.item.SellItemCmd;
   import controllers.item.SellItemMoreCmd;
   import controllers.item.ShowItemCmd;
   import controllers.item.SocialRenameCmd;
   import controllers.item.StartRequestDataCmd;
   import controllers.item.UpdateItemCom;
   import controllers.item.UseItemCmd;
   import controllers.scene.EnterRecordCmd;
   import controllers.scene.EnterSceneCmd;
   import controllers.scene.SelectCityCmd;
   import controllers.scene.TurnCardCmd;
   import flash.utils.getTimer;
   import models.GameData;
   import models.constants.Const;
   import models.managers.CGModelManager;
   import models.managers.DropModelManager;
   import models.managers.ModelManager;
   import models.proxys.BuffRewardProxy;
   import models.proxys.CardProxy;
   import models.proxys.CommonProxy;
   import models.proxys.DungeonActivityProxy;
   import models.proxys.DungeonGradeProxy;
   import models.proxys.DungeonTowerProxy;
   import models.proxys.FashionEffectsProxy;
   import models.proxys.ItemProxy;
   import models.proxys.LandFormProxy;
   import models.proxys.MazeDungeonProxy;
   import models.proxys.ObjectTypeProxy;
   import models.proxys.PetHetiAttributeProxy;
   import models.proxys.PvpPowerAttributeProxy;
   import models.proxys.SecretSkillConfigProxy;
   import modules.chatPrivate.model.ChatPrivateProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import xingdou.MazeDungeonManager;
   import xingdou.controls.OnDamageXingDouCmd;
   
   public class InitGameCmd extends SimpleCommand
   {
      
      public static var isInit:Boolean;
      
      private var skc:SkillConfigVO;
      
      private var tarr:Array = [];
      
      private var total:int = 0;
      
      private var inter:int;
      
      public function InitGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:XML = null;
         var _loc5_:XML = null;
         var _loc9_:int = 0;
         SimpleTextLog.getIns().log("InitGameCmd");
         facade.registerCommand("cmdSelectServer",SelectServerCmd);
         facade.registerCommand("cmdLoginServer",LoginServerCmd);
         facade.registerCommand("cmdLoginInServer",LoginInCmd);
         facade.registerCommand("cmdEnterRecord",EnterRecordCmd);
         facade.registerCommand("cmdEnterScene",EnterSceneCmd);
         facade.registerCommand("cmdStartGame",StartGameCmd);
         facade.registerCommand("cmdCloseServer",CloseServerCmd);
         facade.registerCommand("cmdRemoveData",RemoveDataCmd);
         facade.registerCommand("CMD_BATTLE_OVER",BattleOverCmd);
         facade.registerCommand("CMD_CREATE_NEW_PLAY_COMPLETE",CreateNewPlayerComplete);
         facade.registerCommand("CMD_FINISH_NEW_BATTLE",FinishNewBattleCompleteCmd);
         facade.registerCommand("CMD_INIT_MODULE_DATA",InitModuleDataCmd);
         facade.registerCommand("CMD_INIT_SKILL_LEVEL",InitSkillLevelCmd);
         facade.registerCommand("CMD_CLOSE_MODULE",CloseModuleCmd);
         facade.registerCommand("CMD_CREATE_MODULE",CreateModuleCmd);
         facade.registerCommand("CreateEffectCmd",CreateEffectCmd);
         facade.registerCommand("CreateTextEffectCmd",CreateTextEffectCmd);
         facade.registerCommand("CMD_CREATE_GM",CreateGmCmd);
         facade.registerCommand("CMD_CREATE_CHAT_PRIVATE",CreateChatPrivateCmd);
         facade.registerCommand(Const.CMD_GAME_QUALITY_CHANGE,GameQualityCmd);
         facade.registerCommand("CMD_CREATE_TOOL",CreateToolCmd);
         facade.registerCommand("CMD_WANT_GO_WHERE",WantGoWhereCmd);
         facade.registerCommand("CMD_GIVE_ITEM",GiveItemCmd);
         facade.registerCommand("CMD_SHOW_ITEM",ShowItemCmd);
         facade.registerCommand("CMD_SHOW_ITEM_GAME_OVER",GameOverShowItemCmd);
         facade.registerCommand("CMD_CONSUME_ITEM",ConsumeItemCmd);
         facade.registerCommand("CMD_PUT_ON_ITEM",PutonItemCmd);
         facade.registerCommand("CMD_PUT_DOWN_ITEM",PutdownItemCmd);
         facade.registerCommand("CMD_SELL_ITEM",SellItemCmd);
         facade.registerCommand("CMD_BUY_BATTLE_COUNT",BuyBattleCountCmd);
         facade.registerCommand("CMD_SELL_MORE_ITEM",SellItemMoreCmd);
         facade.registerCommand("CMD_USE_ITEM",UseItemCmd);
         facade.registerCommand("CMD_UPDATE_ITEM",UpdateItemCom);
         facade.registerCommand("CLICK_ROLE_HEAD",ClickRoleHead);
         facade.registerCommand(Const.CMD_GAME_SOUND_CHANGE,GameSoundCmd);
         facade.registerCommand(Const.CMD_CHANGE_EQUIPMENT,ChangeEquipmentCmd);
         facade.registerCommand("CMD_AGAIN_FIGHT",AgainFightCmd);
         facade.registerCommand("CMD_GO_TO_BATTLE_CHECK",GotoBattleCheckCmd);
         facade.registerCommand("CMD_START_REQUEST_DATA",StartRequestDataCmd);
         facade.registerCommand(Const.CMD_FASHION_SUIT,FashionSuitCmd);
         facade.registerCommand("CMD_AUTO_SET_KEYBOARD",AutoSetKeyBoardCmd);
         facade.registerCommand(Const.CMD_GO_FIGHT,GoFightCmd);
         facade.registerCommand("CMD_FAST_BUY_ITEM",FastBuyItemCmd);
         facade.registerCommand("CMD_INIT_CARD_HOUSE",AutoInitModuleDataCmd);
         facade.registerCommand("CMD_SAVE_BITMAP",SaveBitmapCmd);
         facade.registerCommand("CMD_PET_CHANGE",PetChangeCmd);
         facade.registerCommand("CMD_LEVEL_TASK_CHANGE",UserLevelAndTaskChangeCmd);
         facade.registerCommand("CMD_PING_ROOM",PingRoomCmd);
         facade.registerCommand("CMD_CREATE_MATCH_ENTRY",CreateMatchEntry);
         facade.registerCommand("CHECK_MODULE_NOTICE",CheckModuleNoticeCmd);
         facade.registerCommand("CMD_SECOND_PASSWORD",SecondPasswordCmd);
         facade.registerCommand("CMD_SAVE_PASSWORD",SavePasswordCmd);
         facade.registerCommand("CMD_PERSON_SHOW",PersonAndShowCmd);
         facade.registerCommand("CMD_ARROW_NEXT",ArrowNextCmd);
         facade.registerCommand("CMD_SOCIAL_RENAME",SocialRenameCmd);
         facade.registerCommand("cmdGoToTown",GoToTownCmd);
         facade.registerCommand("cmdGoInTownCity",GoInTownCityCmd);
         facade.registerCommand("CMD_CREATE_TOWN_CITY",CreateTownCityCmd);
         facade.registerCommand("cmdServerPushMessage",ServerPushMessageCmd);
         facade.registerCommand("cmdRequestServer",RequestServerCmd);
         facade.registerCommand("CMD_ONLINE_TASK",OnlineTaskCmd);
         facade.registerCommand(Const.CMD_GO_TO_BATTLE,GoToBattleCmd);
         facade.registerCommand("cmdCreateBattleServer",CreateBattleServerCmd);
         facade.registerCommand("cmdCreatePetPkBattleServer",CreatePetPkBattleServerCmd);
         facade.registerCommand("CMD_LOAD_TEAM_BATTLE_ASSET",LoadTeamBattleAssetCmd);
         facade.registerCommand("CMD_LOAD_PVP_BATTLE_ASSET",LoadPvpBattleAssetCmd);
         facade.registerCommand("CMD_LOAD_BATTLE_ASSET",LoadBattleAssetCmd);
         facade.registerCommand("cmdCreateBattle",CreateBattleCmd);
         facade.registerCommand("CMDenterGateway",EnterGatewayCmd);
         facade.registerCommand("cmdExitBattleServer",ExitBattleServerCmd);
         facade.registerCommand("cmdExitBattle",ExitBattleCmd);
         facade.registerCommand("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",ExitBattleToOtherBattleServerCmd);
         facade.registerCommand("cmdEntityDead",EntityDeadCmd);
         facade.registerCommand("cmdStageClear",StageClearCmd);
         facade.registerCommand("CMD_CONTINUE_GAME",ContinueGameCmd);
         facade.registerCommand("CMD_CONTINUE_GAME_UNION_BOSS",ContinueGameUnionBossCmd);
         facade.registerCommand("CMD_CREATE_RESURRECTION",CreateResurrectionCmd);
         facade.registerCommand("CMD_REVIVE_PLAYER",RevivePlayerCmd);
         facade.registerCommand("CMD_TEAM_REVIVE_PLAYER",TeamRevivePlayerCmd);
         facade.registerCommand("cmdMissionComplete",MissonCompleteCmd);
         facade.registerCommand("cmdDropItem",DropItemCmd);
         facade.registerCommand("cmdPickUpDropItem",PickUpDropItemCmd);
         facade.registerCommand("requestSync",SyncDropCmd);
         facade.registerCommand("requestRuneSync",SyncRuneDropCmd);
         facade.registerCommand("requestTeamThreeSync",SyncTeamThreeDropCmd);
         facade.registerCommand("CMD_TURN_CARD",TurnCardCmd);
         facade.registerCommand("CMD_CLICK_BATTLE_BOTTOM_BUTTON",ClickBattleBottomButton);
         facade.registerCommand("qcSendKey",QCSendKey);
         facade.registerCommand("OnReceive",QCReceiveKey);
         facade.registerCommand("qcOnReceive",QCOnServerFrame);
         facade.registerCommand("CMD_GAMEOVER",GameOverCmd);
         facade.registerCommand("cmdShowTeam",ShowTeamCmd);
         facade.registerCommand("cmdCreateTeam",CreateTeamCmd);
         facade.registerCommand("cmdCreateTeamOk",CreateTeamOkCmd);
         facade.registerCommand("cmdTeamOperate",TeamOperateCmd);
         facade.registerCommand("cmdLoginServerTeam",TeamLoginServerCmd);
         facade.registerCommand("teamCmdCreate",TeamCreateCmd);
         facade.registerCommand("cmdClickNpc",ClickNPcCmd);
         facade.registerCommand("CMD_EnterTownCity",TownCityOperationCmd);
         facade.registerCommand("CMD_SELECT_CITY_DIALOG",SelectCityCmd);
         facade.registerCommand("cmdCatchPet",CatchPetCmd);
         facade.registerCommand("CMD_CATCH_PET_COMPLETE",CatchPetCompleteCmd);
         facade.registerCommand("CMD_CreateCbwEditer",CreateCbwEditerCmd);
         facade.registerCommand("usefirework",UseFireworkCmd);
         facade.registerCommand("playAnimation",PlayAnimationCmd);
         facade.registerCommand("CMD_COMMAND_FROM_BATTLE",CommandFromBattleCmd);
         facade.registerCommand("HAND_UNION_BOSS_BATTLE",HandUnionBossInfoCmd);
         facade.registerCommand("CMD_UNION_BODD_SEND_DAMGE",UnionBossSendDamageCmd);
         facade.registerCommand("CMD_HAND_WROLD_BOSS_BATTLE",HandWorldBossInfoCmd);
         facade.registerCommand("CMD_WORLD_BODD_SEND_DAMGE",WorldBossSendDamageCmd);
         facade.registerCommand("CMD_ADD_SCENE_BUFF_IN_BATTLE",AddSceneBuffInBattleCmd);
         facade.registerCommand("CMD_ON_DAMAGE_XingDou",OnDamageXingDouCmd);
         facade.registerCommand("CMD_PLAY_PVP_VIDEO",PlayPvpVideoCmd);
         facade.registerCommand("CMD_JOIN_BATTLE_PLAYER",JoinBattlePlayerCmd);
         var _loc3_:Number = getTimer();
         var _loc6_:AssetItem = AssetManager.getIns().getAssetByName("config");
         ModelManager.getIns().ResetCg(_loc6_);
         CGModelManager.getIns().add(_loc6_.fzDict);
         if(GameData.isTestLocal || GameData.isDebug)
         {
            facade.registerProxy(new SkillProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Skill.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new SkillProxy(_loc6_.fzDict["Skill"]));
         }
         facade.registerProxy(new SceneProxy(_loc6_.fzDict["Scene"]));
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new LevelProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Dungeon.json")).data.toString()));
            facade.registerProxy(new DungeonGradeProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/DungeonGrade.json")).data.toString()));
            facade.registerProxy(new DungeonTowerProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/DungeonTower.json")).data.toString()));
            facade.registerProxy(new CardProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Card.json")).data.toString()));
            facade.registerProxy(new LandFormProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Landform.json")).data.toString()));
            facade.registerProxy(new PvpPowerAttributeProxy(_loc6_.fzDict["PvpPowerAttribute"]));
            facade.registerProxy(new PetHetiAttributeProxy(_loc6_.fzDict["PetHetiAttribute"]));
            facade.registerProxy(new DungeonActivityProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/DungeonActivity.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new LevelProxy(_loc6_.fzDict["Dungeon"]));
            facade.registerProxy(new DungeonGradeProxy(_loc6_.fzDict["DungeonGrade"]));
            facade.registerProxy(new DungeonActivityProxy(_loc6_.fzDict["DungeonActivity"]));
            facade.registerProxy(new DungeonTowerProxy(_loc6_.fzDict["DungeonTower"]));
            facade.registerProxy(new CardProxy(_loc6_.fzDict["Card"]));
            facade.registerProxy(new LandFormProxy(_loc6_.fzDict["Landform"]));
            facade.registerProxy(new PvpPowerAttributeProxy(_loc6_.fzDict["PvpPowerAttribute"]));
            facade.registerProxy(new PetHetiAttributeProxy(_loc6_.fzDict["PetHetiAttribute"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new RoleProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Role.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new RoleProxy(_loc6_.fzDict["Role"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new DungeonRoleProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/DungeonRole.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new DungeonRoleProxy(_loc6_.fzDict["DungeonRole"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new DungeonTryPlayProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/DungeonTryPlay.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new DungeonTryPlayProxy(_loc6_.fzDict["DungeonTryPlay"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new MonsterProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Monster.json")).data.toString()));
            facade.registerProxy(new MonsterRoleProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/MonsterRole.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new MonsterProxy(_loc6_.fzDict["Monster"]));
            facade.registerProxy(new MonsterRoleProxy(_loc6_.fzDict["MonsterRole"]));
            facade.registerProxy(new ChapterRoleProxy(_loc6_.fzDict["ChapterRole"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new NpcProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Npc.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new NpcProxy(_loc6_.fzDict["Npc"]));
         }
         facade.registerProxy(new PvpNameProxy(_loc6_.fzDict["PvpName"]));
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new ResourceProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Resource.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new ResourceProxy(_loc6_.fzDict["Resource"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new DungeonItemProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/DungeonItem.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new DungeonItemProxy(_loc6_.fzDict["DungeonItem"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new BuffProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Buff.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new BuffProxy(_loc6_.fzDict["Buff"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new BuffBuyProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/BuffBuy.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new BuffBuyProxy(_loc6_.fzDict["BuffBuy"]));
         }
         facade.registerProxy(new ObjectTypeProxy(_loc6_.fzDict["ObjectType"]));
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new CommonProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Common.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new CommonProxy(_loc6_.fzDict["Common"]));
         }
         facade.registerProxy(new BuffRewardProxy(_loc6_.fzDict["BuffReward"]));
         if(GameData.isDebug || GameData.isTestLocal)
         {
         }
         facade.registerProxy(new ItemProxy(_loc6_.fzDict));
         if(ModelManager.getIns().cgVer == 2)
         {
            DropModelManager.getIns().setDrop(_loc6_.fzDict["Drop"]);
         }
         else
         {
            DropModelManager.getIns().setDrop(JSON.parse(_loc6_.fzDict["Drop"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            _loc7_ = new XML(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/MAi.xml")).data);
            _loc5_ = new XML(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/Behavior.xml")).data);
            facade.registerProxy(new MAIProxy(_loc5_,_loc7_));
         }
         else
         {
            facade.registerProxy(new MAIProxy(new XML(_loc6_.fzDict["Behavior"]),_loc6_.fzDict["MAi"]));
         }
         var _loc8_:Array = MazeDungeonManager.mazenames;
         var _loc4_:Object = {};
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            if(_loc8_[_loc9_] == "MazeProp" && GameData.isDebug)
            {
               _loc4_[_loc8_[_loc9_]] = AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/MazeProp.json")).data.toString();
            }
            else
            {
               _loc4_[_loc8_[_loc9_]] = _loc6_.fzDict[_loc8_[_loc9_]];
            }
            _loc9_++;
         }
         facade.registerProxy(new MazeDungeonProxy(_loc4_));
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new SecretSkillConfigProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/SecretSkill.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new SecretSkillConfigProxy(_loc6_.fzDict["SecretSkill"]));
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            facade.registerProxy(new FashionEffectsProxy(AssetManager.getIns().getAsset(AssetsURL.getAssetsUrl("cg/output/FashionEffects.json")).data.toString()));
         }
         else
         {
            facade.registerProxy(new FashionEffectsProxy(_loc6_.fzDict["FashionEffects"]));
         }
         facade.registerProxy(new ChatPrivateProxy());
         var _loc2_:int = getTimer();
         if(!SimpleTextLog.Close)
         {
            trace("initgame2=",getTimer() - _loc3_);
         }
         facade.registerCommand("CMD_CHANGE_EQUIP",ChangeEquipCmd);
      }
      
      private function tttt() : void
      {
         var _loc2_:Number = getTimer();
         if(!this.skc)
         {
            this.skc = SkillProxy.getConfigById(1103100);
         }
         _loc2_ = getTimer();
         var _loc1_:Vector.<SkillParam> = SkillProxy.BuildSKillParam(skc);
         tarr.push(getTimer() - _loc2_);
         total += tarr[tarr.length - 1];
         if(tarr.length == 10)
         {
            trace("initgame2=",total / 10);
            tarr.length = 0;
            total = 0;
         }
      }
   }
}

