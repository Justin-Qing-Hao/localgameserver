package controllers.scene
{
   import com.wdcgame.utils.BrowserInfo;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.CardHouseManager;
   import com.ywxgame.models.manager.CheerGmManager;
   import com.ywxgame.models.manager.CollectManager;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.DanFangManager;
   import com.ywxgame.models.manager.Double11RewardManager;
   import com.ywxgame.models.manager.EveryDayActivity;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.FormationsManager;
   import com.ywxgame.models.manager.Game45Manager;
   import com.ywxgame.models.manager.GiftBagManager;
   import com.ywxgame.models.manager.GrowthManager;
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.HeartMedicalManager;
   import com.ywxgame.models.manager.LR15Manager;
   import com.ywxgame.models.manager.LoginRewardManager;
   import com.ywxgame.models.manager.LoginRewardOtherManager;
   import com.ywxgame.models.manager.LoginRewardOtherUserManager;
   import com.ywxgame.models.manager.LoverDayManager;
   import com.ywxgame.models.manager.MCardManager;
   import com.ywxgame.models.manager.MaxYearManager;
   import com.ywxgame.models.manager.MayDayManager;
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import com.ywxgame.models.manager.OldRecordReturnManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.PetTowerManager;
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.manager.PwcManager;
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.RedPacketManager;
   import com.ywxgame.models.manager.SeverStoreManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import com.ywxgame.models.manager.SignInRewardManager;
   import com.ywxgame.models.manager.SigninMonthManager;
   import com.ywxgame.models.manager.SocialManager;
   import com.ywxgame.models.manager.StoveManager;
   import com.ywxgame.models.manager.TSManager;
   import com.ywxgame.models.manager.TTRManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.manager.WBManager;
   import com.ywxgame.models.manager.WardRobeManager;
   import com.ywxgame.models.vo.RecordUserVo;
   import controllers.ClickRoleHead;
   import flash.utils.getTimer;
   import localfix.LocalTopPolicy;
   import localfix.RecordEntryWatch;
   import models.GameData;
   import models.constants.Const;
   import models.managers.ChapterRoleManager;
   import models.managers.DateModelManager;
   import models.managers.MusicManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.GameDataSystemData;
   import models.vo.RequestVO;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.fairySend.model.FSendManager;
   import modules.monthCard.model.MonthCardProxy;
   import modules.oldRecordReturn.model.OldRecordReturnProxy;
   import modules.personalShow.model.PSDataManager;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import modules.systemSet.model.SystemVo;
   import modules.timeBoat.model.TimeBoatProxy;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EnterRecordCmd extends SimpleCommand
   {
      
      public function EnterRecordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         RecordEntryWatch.start(param1.getBody().index,facade);
         var _loc4_:int = 0;
         var _loc2_:Number = getTimer();
         SimpleTextLog.getIns().log2("EnterRecordCmd 获取到了存档数据",_loc2_);
         facade.sendNotification("cmdRemoveData");
         var _loc5_:RecordUserVo = param1.getBody() as RecordUserVo;
         RecordUserManager.getIns().currentRecordVo = _loc5_;
         _loc4_ = _loc5_.index;
         UserModelManager.getIns().lastRecordIndex = _loc4_;
         var _loc3_:RequestVO = new RequestVO("connector.entryHandler.entry",{
            "index":_loc4_,
            "userAgent":BrowserInfo.info
         });
         RecordEntryWatch.bind(_loc3_,onBack);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onBack(param1:Object) : void
      {
         RecordEntryWatch.stage("读取角色资料");
         var _loc2_:Number = getTimer();
         if(param1.info.name is String)
         {
            RecordUserManager.getIns().setUseName(String(param1.info.name));
         }
         GameData.serverTime = param1.info.serverTime;
         GameData.gmLevel = param1.info.gmLevel;
         DateModelManager.getIns().initServerSyncTime(GameData.serverTime);
         SimpleTextLog.getIns().log("ENTRY_STEP_00");
         var _loc3_:int = int(param1.info.sceneId);
         RecordUserManager.getIns().currentRecordVo.sceneId = _loc3_;
         RecordEntryWatch.stage("初始化角色和技能");
         ClickRoleHead.userVoSetNull();
         MCardManager.getIns().initData(param1.info);
         facade.sendNotification("cmdStartGame",param1);
         SimpleTextLog.getIns().log("ENTRY_STEP_10_START_GAME");
         SocialManager.getIns().initData(param1.info.socialSetting);
         SocialManager.getIns().matchTown = param1.info.matchTown;
         TaskManager.getIns().newPlayerStartTime = param1.info.newPlayerStartTime;
         RecordEntryWatch.stage("读取背包、装备和培养属性");
         BagModelManager.getIns().initData(param1.info.bag);
         SimpleTextLog.getIns().log("ENTRY_STEP_20_BAG");
         RecordEntryWatch.stage("读取心法和任务");
         HeartMedicalManager.getIns().initData(param1.info);
         SeverStoreManager.getIns().initData(param1.info.clientStore);
         TaskManager.getIns().initData(param1.info);
         SimpleTextLog.getIns().log("ENTRY_STEP_30_TASK");
         RecordEntryWatch.stage("读取活动、商城和宠物");
         ActivityManager.getIns().initData(param1.info);
         ActivityManager.getIns().initDataOther(param1.info.activityOther);
         StoveManager.getIns().initData(param1.info.compose);
         DanFangManager.getIns().initData(param1.info.stove);
         ShopMallManager.getIns().initData(param1.info);
         PetHorseManager.getIns().initData(param1.info);
         SimpleTextLog.getIns().log("ENTRY_STEP_40_PET");
         RecordEntryWatch.stage("读取登录奖励和 VIP");
         LoginRewardManager.getIns().initData(param1.info.landingReward);
         LoginRewardOtherManager.getIns().initData(param1.info.landingRewardOther);
         LoginRewardOtherUserManager.getIns().initData(param1.info.landingRewardOtherUser);
         SignInRewardManager.getIns().initData(param1.info.calendarSignIn);
         SignInRewardManager.getIns().initNationalDayData(param1.info.nationalSignIn);
         Double11RewardManager.getIns().initData(param1.info.double11LandingReward);
         RechargeManager.getIns().initData(param1.info);
         UnionManager.getIns().initData(param1.info);
         BuffSceneManager.getIns().initData(param1.info.buffs);
         VipModelManager.getIns().initData(param1.info.vip);
         VipModelManager.getIns().setVipCount(param1.info);
         SimpleTextLog.getIns().log("ENTRY_STEP_50_VIP");
         RecordEntryWatch.stage("读取礼包和日常活动");
         GiftBagManager.getIns().initData(param1.info);
         EveryDaySetting.getIns().initData(param1.info);
         EveryDayActivity.getIns().initData(param1.info);
         EveryWeekSetting.getIns().initData(param1.info);
         CardHouseManager.getIns().initData(param1.info);
         PvpMatchManager.getIns().initData(param1.info);
         ChapterRoleManager.getIns().initData(param1.info);
         CheerGmManager.getIns().initPerson(param1.info);
         OldPlayerReturnManager.getIns().initData(param1.info);
         OldRecordReturnManager.getIns().initData(param1.info);
         DailyTaskManager.getIns().initData(param1.info.dailyTaskSpecial);
         SimpleTextLog.getIns().log("ENTRY_STEP_60_DAILY");
         RecordEntryWatch.stage("读取关卡和阵法");
         MonthCardProxy.monthCardData = param1.info.monthCard;
         CloudLadderProxy.cloudLadder = param1.info.cloudLadder;
         TimeBoatProxy.energyOfflineDay = param1.info.energyOfflineDay;
         RelicTreasureProxy.relicTreasure = param1.info.relicTreasure;
         PetTowerManager.getIns().initData(param1.info);
         CollectManager.getIns().initData(param1.info);
         TTRManager.getIns().initData(param1.info);
         HWManager.getIns().initData(param1.info);
         GrowthManager.getIns().initData(param1.info);
         DTManager.getIns().initData(param1.info);
         WBManager.getIns().initData(param1.info);
         FormationsManager.getIns().initData(param1.info);
         SimpleTextLog.getIns().log("ENTRY_STEP_70_FORMATION");
         RecordEntryWatch.stage("读取衣柜和角色外观");
         WardRobeManager.getIns().initData(param1.info);
         LoverDayManager.getIns().initData(param1.info);
         TSManager.getIns().setTeacherUid(param1.info.masterUid);
         TSManager.getIns().setTeacherMoneyReward(param1.info.teacherMoneyReward);
         MayDayManager.getIns().initData(param1.info);
         FightPowerManager.getIns().p1CurrentFight = param1.info.power;
         PwcManager.getIns().updateData(param1.info);
         HaloManager.getIns().initData(param1.info);
         SimpleTextLog.getIns().log("ENTRY_STEP_80_HALO");
         RecordEntryWatch.stage("读取其余角色状态");
         RedPacketManager.getIns().initData(param1.info);
         Game45Manager.getIns().initData(param1.info);
         FSendManager.getIns().initData(param1.info);
         SigninMonthManager.getIns().initData(param1.info);
         PSDataManager.getIns().setMyHideList(param1.info);
         LR15Manager.getIns().initData(param1.info);
         MaxYearManager.getIns().initData({});
         SimpleTextLog.getIns().log("ENTRY_STEP_90_INIT_DONE");
         RecordEntryWatch.stage("进入地图");
         facade.sendNotification("UPDATE_TASK_NAVIGATE");
         facade.sendNotification("CMD_START_REQUEST_DATA");
         SimpleTextLog.getIns().log("ENTRY_STEP_91_REQUEST_DATA");
         facade.sendNotification(Const.NF_START_GAME);
         SimpleTextLog.getIns().log("ENTRY_STEP_92_START_NOTIFY");
         facade.sendNotification(Const.NF_HIDE_LOADING_WAIT);
         SimpleTextLog.getIns().log("ENTRY_STEP_93_HIDE_WAIT");
         RecordEntryWatch.stage("初始化地图后的任务");
         facade.sendNotification("CMD_ONLINE_TASK");
         CreateComponent.closeAutoWarnBar();
         facade.sendNotification(Const.CMD_FASHION_SUIT,2);
         facade.sendNotification("CMD_LEVEL_TASK_CHANGE");
         facade.sendNotification("CHECK_MODULE_NOTICE");
         facade.sendNotification("CMD_SECOND_PASSWORD",null,"reset");
         DateModelManager.getIns().setTimeoutRequest();
         SimpleTextLog.getIns().log("ENTRY_STEP_94_TIMER");
         DateModelManager.getIns().setTimeOnline();
         FightPowerManager.getIns().getFightPower(null);
         if(LocalTopPolicy.allowed("petWorldCup"))
         {
            var _loc4_:PetWorldCupProxy = new PetWorldCupProxy();
            _loc4_.getConfig({});
         }
         var _loc6_:OldRecordReturnProxy = new OldRecordReturnProxy();
         _loc6_.requestAll({});
         this.setGameSound();
         SimpleTextLog.getIns().log("ENTRY_STEP_95_SOUND");
         RecordEntryWatch.stage("完成技能初始化");
         var _loc5_:int = SeverStoreManager.getIns().getIsJoin();
         if(_loc5_ > 0)
         {
            if(_loc5_ == 1)
            {
               UserModelManager.getIns().playerUserVo1.isNotJoinBattle = true;
            }
            else if(_loc5_ == 2)
            {
               UserModelManager.getIns().playerUserVo2.isNotJoinBattle = true;
            }
         }
         facade.sendNotification("CMD_INIT_SKILL_LEVEL");
         SimpleTextLog.getIns().log("ENTRY_STEP_99_COMPLETE");
      }
      
      private function setGameSound() : void
      {
         MusicManager.getIns().loadBgMenu();
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         facade.sendNotification(Const.CMD_GAME_QUALITY_CHANGE,_loc1_.gameQuality);
         facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,_loc1_.gameSound);
         if(_loc1_.gameSound == 1)
         {
            facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,2,String(_loc1_.soundEffect));
            facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,3,String(_loc1_.soundBackground));
            facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,4,String(_loc1_.soundHit));
         }
      }
   }
}

