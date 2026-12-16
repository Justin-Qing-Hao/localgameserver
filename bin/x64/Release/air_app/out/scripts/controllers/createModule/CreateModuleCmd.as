package controllers.createModule
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Expo;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetManager;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.StoveManager;
   import controllers.ClickRoleHead;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.ModuleManager;
   import models.proxys.ModuleInitDataProxy;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.BasicModule;
   import modules.achieve.AchieveMediator;
   import modules.activity.ActivityMediator;
   import modules.activityAlone.ActivityAloneMediator;
   import modules.addFriend.AddFriendMediator;
   import modules.antiAddiction.AntiAddictionMediator;
   import modules.aprilfool.AprilfoolMediator;
   import modules.arena.ArenaMediator;
   import modules.arenaPet.ArenaPetMediator;
   import modules.backpack.BackpackMediator;
   import modules.battleEntry.BattleEntryMediator;
   import modules.blackMarket.BlackMarketMediator;
   import modules.campAgainst.CampAgainstMediator;
   import modules.cardFightRank.CardFightRankMediator;
   import modules.cardHouse.CardHouseMediator;
   import modules.catchFishMonster.CatchFishMonsterMediator;
   import modules.changeStrong.ChangeStrongMediator;
   import modules.chapterRole.ChapterRoleMediator;
   import modules.chatPrivate.ChatPrivateMediator;
   import modules.cheerGm.CheerGmMediator;
   import modules.cloudLadder.CloudLadderMediator;
   import modules.collect.CollectMediator;
   import modules.createRole.CreateRoleMediator;
   import modules.createTeam.CreateTeamMediator;
   import modules.cyclicTrial.CyclicTrialMediator;
   import modules.dailyTask.DailyTaskMediator;
   import modules.danFang.DanFangMediator;
   import modules.demonTower.DemonTowerMediator;
   import modules.double11.Double11Mediator;
   import modules.double11Dog.Double11DogMediator;
   import modules.dragonBoat.DragonBoatMediator;
   import modules.fairy.FairyMediator;
   import modules.fairySend.FairySendMediator;
   import modules.fashion.FashionMediator;
   import modules.footBall.FootBallMediator;
   import modules.forest.ForestMediator;
   import modules.formations.FormationsMediator;
   import modules.freeMaze.FreeMazeMediator;
   import modules.fuLuShou.FuLuShouMediator;
   import modules.game45.Game45Mediator;
   import modules.gameEnter.GameEnterMediator;
   import modules.gameHelp.GameHelpMediator;
   import modules.gameHighJump.GameHighJumpMediator;
   import modules.garden.GardenMediator;
   import modules.gemResolve.GemResolveMediator;
   import modules.giftBag.GiftBagMediator;
   import modules.greetCard.GreetCardMediator;
   import modules.growth.GrowthMediator;
   import modules.growthChallenge.GrowthChallengeMediator;
   import modules.guide.GuideMediator;
   import modules.hallowmas.HallowmasMediator;
   import modules.halo.HaloMediator;
   import modules.heartMedical.HeartMedicalMediator;
   import modules.helpTip.HelpTipMediator;
   import modules.holidayWelfare.HolidayWelfareMediator;
   import modules.jieQiActivity.JieQiActivityMediator;
   import modules.jobRank.JobRankMediator;
   import modules.jumpOneJump.JumpOneJumpMediator;
   import modules.keyboardSet.KeyboardSetMediator;
   import modules.landingReward15.LandingReward15Mediator;
   import modules.levelBag.LevelBagMediator;
   import modules.loginReward.LoginRewardMediator;
   import modules.loverDay.LoverDayMediator;
   import modules.magicWeapon.MagicWeaponMediator;
   import modules.mail.MailMediator;
   import modules.mall.MallMediator;
   import modules.mallYuanbao.MallYuanbaoMediator;
   import modules.maxYearTogether.MaxYearTogetherMediator;
   import modules.mayDay.MayDayMediator;
   import modules.midAutumn.MidAutumnMediator;
   import modules.midAutumnMc.MidAutumnMcMediator;
   import modules.midAutumnPt.MidAutumnPtMediator;
   import modules.minYearTogether.MinYearTogetherMediator;
   import modules.moduleNotice.ModuleNoticeMediator;
   import modules.monsterCard.MonsterCardMediator;
   import modules.monsterCardLottery.MonsterCardLotteryMediator;
   import modules.monthCard.MonthCardMediator;
   import modules.morePresonPk.MorePresonPkMediator;
   import modules.nationalDay.NationalDayMediator;
   import modules.newPlayerBuff.NewPlayerBuffMediator;
   import modules.newPlayerTask.NewPlayerTaskMediator;
   import modules.newRoleVote.NewRoleVoteMediator;
   import modules.nineTower.NineTowerMediator;
   import modules.npcTalk.NpcTalkMediator;
   import modules.oldPlayerReturn.OldPlayerReturnMediator;
   import modules.oldRecordReturn.OldRecordReturnMediator;
   import modules.onlineReward.OnlineRewardMediator;
   import modules.person.PersonMediator;
   import modules.personalShow.PersonalShowMediator;
   import modules.petBadge.PetBadgeMediator;
   import modules.petElf.PetElfMediator;
   import modules.petElfLottery.PetElfLotteryMediator;
   import modules.petEquip.PetEquipMediator;
   import modules.petHorse.PetHorseMediator;
   import modules.petQualityUp.PetQualityUpMediator;
   import modules.petTower.PetTowerMediator;
   import modules.petWar.PetWarMediator;
   import modules.petWorldCup.PetWorldCupMediator;
   import modules.propExchange.PropExchangeMediator;
   import modules.pvp2Match.Pvp2MatchMediator;
   import modules.pvpMatch.PvpMatchMediator;
   import modules.pvpPlayer.PvpPlayerMediator;
   import modules.recharge.RechargeMediator;
   import modules.rechargeSmall.RechargeSmallMediator;
   import modules.rechargeThank.RechargeThankMediator;
   import modules.rechargeThank2.RechargeThank2Mediator;
   import modules.rechargeThank3.RechargeThank3Mediator;
   import modules.redPacket.RedPacketMediator;
   import modules.refine.RefineMediator;
   import modules.relicTreasure.RelicTreasureMediator;
   import modules.reportMessage.ReportMessageMediator;
   import modules.secondPassword.SecondPasswordMediator;
   import modules.secretSkill.SecretSkillMediator;
   import modules.shop.ShopMediator;
   import modules.shopAlone.ShopAloneMediator;
   import modules.shopMore.ShopMoreMediator;
   import modules.signinMonth.SigninMonthMediator;
   import modules.signinReward.SigninRewardMediator;
   import modules.skill.SkillMediator;
   import modules.social.SocialMediator;
   import modules.speedDevelop.SpeedDevelopMediator;
   import modules.starMaze.StarMazeMediator;
   import modules.starSeal.StarSealMediator;
   import modules.stove.StoveMediator;
   import modules.superWarehouse.SuperWarehouseMediator;
   import modules.sweep.SweepMediator;
   import modules.systemSet.SystemSetMediator;
   import modules.task.TaskMediator;
   import modules.teacherDay.TeacherDayMediator;
   import modules.teacherStudent.TeacherStudentMediator;
   import modules.teamThree.TeamThreeMediator;
   import modules.tenFight.TenFightMediator;
   import modules.tenYama.TenYamaMediator;
   import modules.threeHit.ThreeHitMediator;
   import modules.timeBoat.TimeBoatMediator;
   import modules.title.TitleMediator;
   import modules.tongtianRiver.TongtianRiverMediator;
   import modules.treeKing.TreeKingMediator;
   import modules.treeWater.TreeWaterMediator;
   import modules.union.UnionMediator;
   import modules.unionBoss.UnionBossMediator;
   import modules.unionWar.UnionWarMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.vip.VipMediator;
   import modules.vote.VoteMediator;
   import modules.wardRobe.WardRobeMediator;
   import modules.warehouse.WarehouseMediator;
   import modules.weaponSpirit.WeaponSpiritMediator;
   import modules.whiteDragonTask.WhiteDragonTaskMediator;
   import modules.wing.WingMediator;
   import modules.wishPool.WishPoolMediator;
   import modules.worldBoss.WorldBossMediator;
   import modules.yuanXiao.YuanXiaoMediator;
   import org.moon.basic.BasicUI;
   import org.puremvc.as3.interfaces.INotification;
   import platforms.Platrom870;
   
   public class CreateModuleCmd extends ModuleCommand
   {
      
      public static const DELAY_TIME:String = "delayTime";
      
      public static const REMOVE:String = "remove";
      
      private static var isLoad:Boolean;
      
      private var module:BasicModule;
      
      private var mediator:BasicMediator;
      
      private var assetName:String;
      
      private var className:String;
      
      private var initData:Object = {};
      
      private var proxy:ModuleInitDataProxy;
      
      private var mask:Sprite;
      
      public function CreateModuleCmd()
      {
         initClass();
         super();
      }
      
      private function initClass() : void
      {
         GameEnterMediator;
         CreateRoleMediator;
         BackpackMediator;
         BattleEntryMediator;
         RefineMediator;
         HeartMedicalMediator;
         SkillMediator;
         KeyboardSetMediator;
         TaskMediator;
         CreateTeamMediator;
         ActivityMediator;
         StoveMediator;
         MagicWeaponMediator;
         ShopMediator;
         NpcTalkMediator;
         PetHorseMediator;
         SystemSetMediator;
         GrowthMediator;
         StarSealMediator;
         GameHelpMediator;
         NineTowerMediator;
         MallMediator;
         LoginRewardMediator;
         MailMediator;
         GuideMediator;
         RechargeMediator;
         UnionMediator;
         FashionMediator;
         FuLuShouMediator;
         TitleMediator;
         VipMediator;
         PetEquipMediator;
         ForestMediator;
         MidAutumnMediator;
         TimeBoatMediator;
         BlackMarketMediator;
         PersonMediator;
         SocialMediator;
         Double11Mediator;
         TenYamaMediator;
         ArenaMediator;
         ChatPrivateMediator;
         AddFriendMediator;
         JobRankMediator;
         GemResolveMediator;
         ActivityAloneMediator;
         CardHouseMediator;
         CardFightRankMediator;
         ArenaPetMediator;
         WingMediator;
         TreeKingMediator;
         SigninRewardMediator;
         YuanXiaoMediator;
         GardenMediator;
         UnionBossMediator;
         AprilfoolMediator;
         PetQualityUpMediator;
         MayDayMediator;
         MonthCardMediator;
         MallYuanbaoMediator;
         PvpMatchMediator;
         FairyMediator;
         DragonBoatMediator;
         SweepMediator;
         NewPlayerTaskMediator;
         CloudLadderMediator;
         StarMazeMediator;
         JumpOneJumpMediator;
         GiftBagMediator;
         TeacherDayMediator;
         WarehouseMediator;
         NationalDayMediator;
         OldPlayerReturnMediator;
         GameHighJumpMediator;
         DailyTaskMediator;
         HallowmasMediator;
         Double11DogMediator;
         WishPoolMediator;
         FreeMazeMediator;
         PetTowerMediator;
         PvpPlayerMediator;
         CheerGmMediator;
         CollectMediator;
         MonsterCardMediator;
         PersonalShowMediator;
         MonsterCardLotteryMediator;
         TongtianRiverMediator;
         OnlineRewardMediator;
         DemonTowerMediator;
         HolidayWelfareMediator;
         ModuleNoticeMediator;
         SecondPasswordMediator;
         AntiAddictionMediator;
         TeacherStudentMediator;
         MorePresonPkMediator;
         WorldBossMediator;
         FormationsMediator;
         WardRobeMediator;
         Pvp2MatchMediator;
         LoverDayMediator;
         TeamThreeMediator;
         MidAutumnPtMediator;
         PetWorldCupMediator;
         OldRecordReturnMediator;
         PetBadgeMediator;
         HaloMediator;
         TenFightMediator;
         RedPacketMediator;
         RechargeThankMediator;
         RechargeThank2Mediator;
         SecretSkillMediator;
         Game45Mediator;
         ChangeStrongMediator;
         FairySendMediator;
         MidAutumnMcMediator;
         ShopMoreMediator;
         NewPlayerBuffMediator;
         PetElfMediator;
         PetElfLotteryMediator;
         LevelBagMediator;
         GreetCardMediator;
         ReportMessageMediator;
         DanFangMediator;
         SigninMonthMediator;
         FootBallMediator;
         CampAgainstMediator;
         ChapterRoleMediator;
         SuperWarehouseMediator;
         SpeedDevelopMediator;
         AchieveMediator;
         TreeWaterMediator;
         RelicTreasureMediator;
         RechargeThank3Mediator;
         ShopAloneMediator;
         PropExchangeMediator;
         WhiteDragonTaskMediator;
         HelpTipMediator;
         LandingReward15Mediator;
         CatchFishMonsterMediator;
         CyclicTrialMediator;
         UnionWarMediator;
         PetWarMediator;
         MinYearTogetherMediator;
         ThreeHitMediator;
         NewRoleVoteMediator;
         JieQiActivityMediator;
         WeaponSpiritMediator;
         GrowthChallengeMediator;
         VoteMediator;
         MaxYearTogetherMediator;
         RechargeSmallMediator;
      }
      
      private function setMask() : void
      {
         if(mask == null)
         {
            mask = BasicUI.getRect(940,590);
            mask.alpha = 0;
            addChild(mask);
         }
         else
         {
            removeChild(mask);
            mask = null;
            if(GameFrame && GameFrame.current)
            {
               if(openModulePause(assetName))
               {
                  CommandModelManager.pause();
               }
            }
         }
      }
      
      private function openModulePause(param1:String) : Boolean
      {
         if(param1 == "social")
         {
            return false;
         }
         if(param1 == "secondPassword")
         {
            return false;
         }
         if(param1 == "reportMessage")
         {
            return false;
         }
         return true;
      }
      
      override public function execute(param1:INotification) : void
      {
         var notification:INotification = param1;
         "CMD_CREATE_MODULE";
         initData.localData = notification.getBody();
         assetName = notification.getType();
         Unify.log("--------------加载模块------------ " + assetName);
         if(facade.hasMediator(assetName))
         {
            Unify.log("----此模块已经开启无法双开---");
            return;
         }
         if(checkIsOk)
         {
            if(initData.localData && initData.localData.hasOwnProperty("delayTime"))
            {
               setTimeout(openModule,initData.localData["delayTime"]);
            }
            else
            {
               openModule();
            }
         }
         else
         {
            setTimeout(function():void
            {
               facade.sendNotification("CMD_CLOSE_MODULE");
            },20);
         }
      }
      
      private function get checkIsOk() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:GameObject = null;
         var _loc3_:Boolean = true;
         switch(assetName)
         {
            case "stove":
               _loc1_ = CommonConfig.composeLevelMax > StoveManager.getIns().level ? CommonConfig.composeLevelMax : StoveManager.getIns().level;
               _loc3_ = ItemVoManager.getIns().hasConfigVoById(_loc1_,"ComposeLevel");
               break;
            case "demonTower":
               _loc1_ = CommonConfig.dungeonTowerMax > DTManager.getIns().currId ? CommonConfig.dungeonTowerMax : DTManager.getIns().currId;
               _loc3_ = ItemVoManager.getIns().hasConfigVoById(_loc1_,"DemonTowerChallenge");
         }
         if(_loc3_ == false)
         {
            CreateComponent.createAutoWarnBar("",3,668);
         }
         else
         {
            switch(assetName)
            {
               case "backpack":
               case "wing":
                  _loc2_ = ClickRoleHead.userVo.userId;
                  _loc4_ = GameFrame.battleModelManager.getPlayerByUserId(_loc2_,1);
                  if(_loc4_ && _loc4_.tags.indexOf("horse") > -1)
                  {
                     _loc3_ = false;
                     if(_loc4_.tags.indexOf("heti") > -1)
                     {
                        CreateComponent.createAutoWarnBar("",3,1002);
                     }
                     else
                     {
                        CreateComponent.createAutoWarnBar("坐骑状态不可打开");
                     }
                  }
            }
         }
         return _loc3_;
      }
      
      private function openModule() : void
      {
         facade.sendNotification(Const.MODULE_START_ADD,assetName);
         className = Unify.LetterChange(assetName.substr(0,1),1) + assetName.substr(1);
         if(facade.hasMediator(assetName) == false && isLoad == false)
         {
            isLoad = true;
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName(assetName),"swf",onLoadComplete,onProgree);
         }
         var _loc1_:int = int(GameData.countOpenModuleData[assetName] || 0);
         _loc1_++;
         GameData.countOpenModuleData[assetName] = _loc1_;
         Platrom870.getIns().openModule(assetName);
      }
      
      protected function onLoadComplete(... rest) : void
      {
         var _loc2_:Class = null;
         var _loc3_:Class = null;
         this.removeChild(load);
         load = null;
         isLoad = false;
         _loc2_ = Unify.getClassByName("modules." + assetName + "." + className + "Module");
         _loc3_ = Unify.getClassByName("modules." + assetName + "." + className + "Mediator");
         module = new _loc2_();
         mediator = new _loc3_(assetName,module);
         facade.registerMediator(mediator);
         addChild(module);
         ModuleManager.getIns().add(mediator);
         if(isHasEffect(assetName))
         {
            requestData();
         }
         if(isSetTopLayer(assetName))
         {
            getTopLayer().addChild(module);
         }
         facade.sendNotification(Const.MODULE_COMPLETE_ADD,assetName);
      }
      
      private function isHasEffect(param1:String) : Boolean
      {
         var _loc2_:String = param1;
         if("gameEnter" !== _loc2_)
         {
            return true;
         }
         return false;
      }
      
      private function isSetTopLayer(param1:String) : Boolean
      {
         var _loc2_:String = param1;
         if("guide" !== _loc2_)
         {
            return false;
         }
         return true;
      }
      
      private function requestData() : void
      {
         setMask();
         module.alpha = 0.1;
         module.scaleX = module.scaleY = 0.4;
         module.x = 940 - module.width >> 1;
         module.y = 590 - module.height >> 1;
         proxy = facade.retrieveProxy("ModuleInitDataProxy") as ModuleInitDataProxy;
         proxy.backFun = backFunction;
         proxy.execute(assetName);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:Number = 0.5;
         initData.serverData = param1;
         mediator.setInitData(initData);
         TweenLite.to(module,_loc2_,{
            "x":0,
            "y":0,
            "alpha":1,
            "scaleX":1,
            "scaleY":1,
            "onComplete":setMask,
            "ease":Expo.easeOut
         });
      }
   }
}

