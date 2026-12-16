package modules.tool.model
{
   import com.ywxgame.models.manager.AchieveManager;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.DanFangManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.GiftBagManager;
   import com.ywxgame.models.manager.GrowthManager;
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.LoginRewardManager;
   import com.ywxgame.models.manager.LoginRewardOtherManager;
   import com.ywxgame.models.manager.LoginRewardOtherUserManager;
   import com.ywxgame.models.manager.LoverDayManager;
   import com.ywxgame.models.manager.MayDayManager;
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import com.ywxgame.models.manager.OldRecordReturnManager;
   import com.ywxgame.models.manager.OnlineRewardManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.PwcManager;
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.RedPacketManager;
   import com.ywxgame.models.manager.RedPointManager;
   import com.ywxgame.models.manager.ShareCountManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import com.ywxgame.models.manager.SignInRewardManager;
   import com.ywxgame.models.manager.SigninMonthManager;
   import com.ywxgame.models.manager.TSManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.ChapterRoleManager;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeActivityVo;
   import models.vo.module.RechargeTehuiVo;
   import models.vo.module.SafeLevVo;
   import models.vo.module.ShopVo;
   import models.vo.module.ToolTopIconVo;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.double11Dog.model.D11DProxy;
   import modules.giftBag.model.GiftBagProxy;
   import modules.jumpOneJump.model.JOJProxy;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.tool.view.ToolTopView;
   import modules.utils.TimeTextManager;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   import modules.utils.time.TimeText;
   import modules.wishPool.model.WishPoolProxy;
   
   public class ToolTopEffect
   {
      
      private var mainPanel:MovieClip;
      
      private var top:ToolTopView;
      
      public var topIcons:Array;
      
      public function ToolTopEffect(param1:ToolTopView)
      {
         super();
         top = param1;
         mainPanel = top.getMainPanel();
      }
      
      public function checkSafeLev() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:SafeLevVo = null;
         var _loc1_:DisplayObject = null;
         if(RecordUserManager.getIns().safeLev == 2)
         {
            _loc2_ = Unify.vos("SafeLev");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               _loc1_ = mainPanel[_loc3_.content];
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               _loc4_++;
            }
         }
      }
      
      public function updateLight() : void
      {
         var _loc30_:Object = null;
         var _loc29_:Array = null;
         var _loc34_:int = 0;
         var _loc10_:RechargeActivityVo = null;
         var _loc14_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc20_:Array = null;
         var _loc8_:String = null;
         var _loc32_:Array = null;
         var _loc27_:int = 0;
         var _loc3_:RechargeTehuiVo = null;
         var _loc25_:ShopVo = null;
         var _loc35_:int = 0;
         var _loc36_:int = 0;
         var _loc2_:Object = null;
         var _loc9_:Boolean = false;
         var _loc22_:ActivityVo = null;
         var _loc23_:Boolean = false;
         var _loc24_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc11_:int = 0;
         var _loc38_:Boolean = false;
         var _loc26_:int = 0;
         var _loc31_:int = 0;
         var _loc19_:Boolean = false;
         var _loc28_:Object = null;
         var _loc39_:int = 0;
         var _loc40_:int = 0;
         var _loc18_:Boolean = false;
         var _loc13_:Object = null;
         var _loc1_:String = null;
         var _loc16_:Boolean = false;
         Unify.showTime(0);
         this.checkSafeLev();
         var _loc17_:Array = [];
         var _loc15_:String = "btn_7tdl";
         var _loc12_:SimpleButton = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(LoginRewardManager.getIns().todayIsGetReward == false)
            {
               top.addEffect(_loc15_);
            }
            else if(LoginRewardManager.getIns().allIsGetReward)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "oldPlayerReturn";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(OldPlayerReturnManager.getIns().todayIsGetReward == false)
            {
               top.addEffect(_loc15_);
            }
            else if(OldPlayerReturnManager.getIns().allIsGetReward)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "oldRecord";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(OldRecordReturnManager.getIns().hasReward)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "btn_czlb";
         _loc12_ = this.getBtnByName(_loc15_);
         var _loc21_:int = CommonConfig.firstRecharge;
         var _loc5_:Object = RechargeManager.getIns().getDataById(_loc21_);
         if(_loc5_)
         {
            if(_loc5_.status == 1)
            {
               top.addEffect(_loc15_);
            }
            else if(_loc5_.status == 2)
            {
               if(_loc12_.visible)
               {
                  _loc17_.push({
                     "name":_loc15_,
                     "value":false
                  });
               }
            }
         }
         _loc15_ = "total5";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc29_ = CommonConfig.totalRecharge.split(";");
            _loc34_ = 0;
            while(_loc34_ < _loc29_.length)
            {
               _loc10_ = ItemVoManager.getIns().getConfigVoById(_loc29_[_loc34_],"RechargeActivity") as RechargeActivityVo;
               if(_loc10_)
               {
                  if(_loc10_.type > 100)
                  {
                     if(ActivityManager.getIns().getRewardNum(_loc10_.type) == -1)
                     {
                        top.addEffect(_loc15_);
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = RechargeManager.getIns().getDataById(_loc10_.id);
                     if(_loc5_ && _loc5_.status == 1)
                     {
                        top.addEffect(_loc15_);
                        break;
                     }
                  }
               }
               _loc34_++;
            }
         }
         _loc15_ = "rechargeThank";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc14_ = RechargeManager.getIns().canGetRechargeReward;
            _loc6_ = RechargeManager.getIns().totayCanGetLadingReward;
            if(_loc14_ || _loc6_)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "rechargeTehui";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc20_ = Unify.vos("RechargeTehui");
            _loc8_ = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
            _loc32_ = [];
            _loc34_ = 0;
            while(_loc34_ < _loc20_.length)
            {
               _loc3_ = _loc20_[_loc34_];
               if(_loc3_.date.indexOf(_loc8_) >= 0)
               {
                  _loc25_ = Unify.vo(_loc3_.haohuaShopId,"Shop");
                  _loc35_ = RechargeManager.getIns().haohuaPoint;
                  if(_loc35_ >= Number(_loc25_.consume_count))
                  {
                     _loc36_ = ShopMallManager.getIns().getShopLimitNumById(_loc25_.id);
                     if(_loc36_ == 0)
                     {
                        top.addEffect(_loc15_);
                     }
                  }
                  break;
               }
               _loc34_++;
            }
         }
         _loc15_ = "btn_czhk";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc29_ = CommonConfig.singleRecharge.split(";");
            _loc34_ = 0;
            while(_loc34_ < _loc29_.length)
            {
               _loc2_ = RechargeManager.getIns().getData();
               _loc10_ = ItemVoManager.getIns().getConfigVoById(_loc29_[_loc34_],"RechargeActivity") as RechargeActivityVo;
               for(var _loc33_:String in _loc2_)
               {
                  _loc30_ = _loc2_[_loc33_];
                  if(_loc30_.activityId == _loc10_.id)
                  {
                     if(_loc30_.status == 1)
                     {
                        _loc9_ = true;
                        break;
                     }
                  }
               }
               if(_loc9_)
               {
                  top.addEffect(_loc15_);
                  break;
               }
               _loc34_++;
            }
         }
         _loc15_ = "btn_zqbb";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc22_ = ItemVoManager.getIns().getConfigVoById(MidConfigConst.activityId,"Activity") as ActivityVo;
            _loc23_ = DateModelManager.getIns().isTimeWithin(_loc22_.shelfTime,_loc22_.underTime);
            if(_loc23_)
            {
               _loc24_ = BagModelManager.getIns().getUseItemNumById(MidConfigConst.midAutumnPropId) >= MidConfigConst.midAutumnPropNum;
               _loc4_ = MidConfigConst.midAutumnDayNum - EveryDaySetting.getIns().boCakeCnt > 0;
               if(_loc24_ || _loc4_)
               {
                  top.addEffect(_loc15_);
               }
            }
         }
         _loc15_ = "midAutumnPt";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc24_ = BagModelManager.getIns().getUseItemNumById(MidConfigConst.midAutumnPropId) >= MidConfigConst.midAutumnPropNum;
            _loc4_ = MidConfigConst.midAutumnDayNum - EveryDaySetting.getIns().puzzleCnt > 0;
            if(_loc24_ || _loc4_)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "midAutumnMc";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc24_ = BagModelManager.getIns().getUseItemNumById(MidConfigConst.midAutumnPropId) >= MidConfigConst.midAutumnPropNum;
            _loc4_ = MidConfigConst.midAutumnDayNum - EveryDaySetting.getIns().boCakeCnt > 0;
            if(_loc24_ || _loc4_)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "signinReward";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(SignInRewardManager.getIns().haveRemaind)
            {
               top.addEffect(_loc15_);
            }
            else if(SignInRewardManager.getIns().isGetAllReward)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "child_day";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc11_ = CommonConfig.landingRewardOtherUser;
            _loc38_ = Boolean(ActivityManager.getIns().getDataOtherById(_loc11_));
            _loc26_ = LoginRewardOtherUserManager.getIns().allDay;
            _loc31_ = LoginRewardOtherUserManager.getIns().childMoney;
            if(_loc31_ >= _loc26_)
            {
               if(_loc38_ == false)
               {
                  top.addEffect(_loc15_);
               }
            }
            else
            {
               _loc19_ = LoginRewardOtherUserManager.getIns().todayIsGetReward;
               if(!_loc19_)
               {
                  top.addEffect(_loc15_);
               }
            }
            if(_loc38_)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         var _loc37_:Array = ["newYear","login_three","montherDay"];
         _loc34_ = 0;
         while(_loc34_ < _loc37_.length)
         {
            _loc15_ = _loc37_[_loc34_];
            _loc12_ = this.getBtnByName(_loc15_);
            if(_loc12_ && _loc12_.visible)
            {
               if(LoginRewardOtherManager.getIns().todayIsGetReward == false)
               {
                  top.addEffect(_loc15_);
               }
               else if(LoginRewardOtherManager.getIns().allIsGetReward)
               {
                  _loc17_.push({
                     "name":_loc15_,
                     "value":false
                  });
               }
            }
            _loc34_++;
         }
         _loc15_ = "thank_day";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(LoginRewardOtherManager.getIns().todayIsGetReward == false)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "maxYear_1";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(LoginRewardOtherUserManager.getIns().todayIsGetReward == false)
            {
               top.addEffect(_loc15_);
            }
            if(LoginRewardOtherUserManager.getIns().allIsGetReward)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "maxYear_2";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc36_ = RechargeManager.getIns().isRechargeGiveGem;
            addRemoveLightRemoveBtn(_loc17_,_loc15_,_loc36_);
         }
         _loc15_ = "rechargeYuanbao";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc36_ = RechargeManager.getIns().isRechargeGiveGem;
            if(_loc36_ > 0)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "rechargeYuanbao2";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc36_ = RechargeManager.getIns().canGetYuanbao2;
            if(_loc36_ > 0)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "rechargeDraw";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc36_ = RechargeManager.getIns().rechargeDrawRed;
            addRemoveLightRemoveBtn(_loc17_,_loc15_,_loc36_);
         }
         _loc15_ = "growth";
         top.removeEffect(_loc15_);
         if(TaskManager.getIns().checkLivenessIsComplete())
         {
            top.addEffect(_loc15_);
         }
         if(JudgmentManager.getIns().checkIsHasGrowthGitf())
         {
            top.addEffect(_loc15_);
         }
         _loc15_ = "union";
         top.removeEffect(_loc15_);
         if(UnionManager.getIns().hasUnion)
         {
            if(UnionManager.getIns().leagueDevote)
            {
               if(!UnionManager.getIns().leagueDevote.hasOwnProperty(1))
               {
                  top.addEffect(_loc15_);
               }
            }
            if(UnionManager.getIns().bossCopyStatus == -1 && EveryWeekSetting.getIns().leagueBossCopyCnt == 0)
            {
               top.addEffect(_loc15_);
            }
            else if(UnionManager.getIns().bossCopyStatus == 0)
            {
               top.addEffect(_loc15_);
            }
            else if(UnionManager.getIns().unionWarRed)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "monthCard";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc28_ = JudgmentManager.getIns().checkYuanbaoData();
            _loc39_ = int(_loc28_.canCount);
            _loc40_ = int(_loc28_.getCount);
            if(_loc39_ - _loc40_ > 0)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "newPlayerTask";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(TaskManager.getIns().checkNewPlayerIsComplete())
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "cloudLadder";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(CloudLadderProxy.isGetAllReward)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
            else if(CloudLadderProxy.isCanGetReward)
            {
               top.addEffect(_loc15_);
            }
            else if(CloudLadderProxy.hasFreeNum)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "jumpOneJump";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(JOJProxy.remain > 0)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "giftBag";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(GiftBagProxy.hasGet)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "springGift";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(GiftBagProxy.hasSpringGift)
            {
               top.addEffect(_loc15_);
            }
            else
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "duanWuGift";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(GiftBagProxy.hasDuanWuGift)
            {
               top.addEffect(_loc15_);
            }
            else
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "zm5Year3";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(GiftBagManager.getIns().hasZm5Year3Reward || GiftBagManager.getIns().hasZm5Year3Prop)
            {
               top.addEffect(_loc15_);
            }
            else if(GiftBagManager.getIns().getAllZm5Year3Reward)
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "helpFight";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(GiftBagProxy.hasHelpFightGift)
            {
               top.addEffect(_loc15_);
            }
            else
            {
               top.removeEffect(_loc15_);
            }
         }
         _loc15_ = "xiaoFeiDeYuanBao";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(RedPointManager.xiaoFeiDeYuanBao)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "nationalDay";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(SignInRewardManager.getIns().nationalDayHasEffect)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "dailyTask";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(DailyTaskManager.getIns().hasReward)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "game45";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(TaskManager.getIns().checkGame45TaskComplete())
            {
               top.addEffect(_loc15_);
            }
         }
         if(D11DProxy.doubleDogVo)
         {
            _loc15_ = "double11Dog__1";
            _loc12_ = this.getBtnByName(_loc15_);
            if(_loc12_ && _loc12_.visible)
            {
               if(D11DProxy.hasRemain)
               {
                  top.addEffect(_loc15_);
               }
               else if(D11DProxy.canGetMoney)
               {
                  top.addEffect(_loc15_);
               }
            }
         }
         _loc15_ = "wishPool";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(WishPoolProxy.hasMyPrevReward)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "aprilfool";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(EveryDaySetting.getIns().welfare.hasOwnProperty("1") == false)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "btn_hd";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(ActivityManager.getIns().activityRedPoint)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "onlineReward";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(OnlineRewardManager.getIns().hasRed)
            {
               top.addEffect(_loc15_);
            }
            else if(OnlineRewardManager.getIns().currTask == null)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "holidayWelfare";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(HWManager.getIns().hasRewardRed || HWManager.getIns().hasMoneyRed)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "antiAddiction";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            _loc18_ = ActivityManager.getIns().getRewardNum(54) > 0;
            top.addEffect(_loc15_);
            if(_loc18_)
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "loverDayReward";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            top.addEffect(_loc15_);
            if(LoverDayManager.getIns().isGetLandReward)
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "loverDay";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_)
         {
            if(_loc12_.visible)
            {
               if(LoverDayManager.getIns().isGetLandReward == false)
               {
                  _loc17_.push({
                     "name":_loc15_,
                     "value":false
                  });
               }
               else if(LoverDayManager.getIns().redPoint)
               {
                  top.addEffect(_loc15_);
               }
            }
            else if(LoverDayManager.getIns().hasTime)
            {
               if(LoverDayManager.getIns().isGetLandReward)
               {
                  _loc17_.push({
                     "name":_loc15_,
                     "value":true
                  });
               }
            }
         }
         _loc15_ = "teacherStudent";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(TSManager.getIns().hasWarn)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "redPacket";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(RedPacketManager.getIns().hasGet)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "redPacket__2";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(RedPacketManager.getIns().hasGet)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "newPlayerBuff";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            top.addEffect(_loc15_);
         }
         _loc15_ = "petElfLottery";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(PetHorseManager.getIns().canPetElfLotterWish)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "levelBag";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(GiftBagManager.getIns().hasLevelBagReward)
            {
               top.addEffect(_loc15_);
            }
            else if(GiftBagManager.getIns().levelBagGetAllReward)
            {
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "signinMonth";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(SigninMonthManager.getIns().canGetReward)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "everyDayRecharge";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(RechargeManager.getIns().canGetEveryDay)
            {
               top.addEffect(_loc15_);
            }
            else if(RechargeManager.getIns().getAllEveryDay)
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "danFang";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(DanFangManager.getIns().checkReward)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "chapterRole";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(!ChapterRoleManager.getIns().hasGetAllReward)
            {
               if(ChapterRoleManager.getIns().getRed().isRed || ChapterRoleManager.getIns().energy > 0)
               {
                  top.addEffect(_loc15_);
               }
            }
         }
         _loc15_ = "campAgainst";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(ActivityManager.getIns().campRed)
            {
               top.addEffect(_loc15_);
            }
            if(ActivityManager.getIns().noReward)
            {
               top.removeEffect(_loc15_);
               _loc17_.push({
                  "name":_loc15_,
                  "value":false
               });
            }
         }
         _loc15_ = "speedDevelop";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(ActivityManager.getIns().speedDevelopRed.length > 0)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "petWorldCup";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(PwcManager.getIns().isApplyTime)
            {
               top.addEffect(_loc15_,2);
            }
         }
         else
         {
            top.removeEffect(_loc15_);
         }
         _loc15_ = "treeWater";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(TaskManager.getIns().checkTreeWaterIsComplete())
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "relicTreasure";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(TaskManager.getIns().checkRelicIsComplete())
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "achieve";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(AchieveManager.getIns().checkRedPoint())
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "greetCard";
         _loc12_ = this.getBtnByName(_loc15_);
         if(_loc12_ && _loc12_.visible)
         {
            if(EveryDaySetting.getIns().greetCard2Cnt == 0)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "rechargeThank3";
         TimeTextManager.getIns().removeTimeText(_loc15_);
         if(btnHasVisible(_loc15_))
         {
            _loc13_ = RechargeManager.getIns().getLastDay();
            if(_loc13_.time > 0)
            {
               this.setShowTime(_loc15_,_loc13_.time);
            }
            if(RedPointManager.rechargeThank3)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "whiteDragonTask";
         _loc34_ = 1;
         while(_loc34_ < 10)
         {
            _loc1_ = _loc15_ + "__" + _loc34_;
            top.removeEffect(_loc1_);
            TimeTextManager.getIns().removeTimeText(_loc1_);
            _loc34_++;
         }
         var _loc7_:String = _loc15_ + "__" + Unify.getRoleFrame(Unify.player.p1.charId);
         if(btnHasVisible(_loc7_))
         {
            _loc13_ = JudgmentManager.getIns().getWhiteDragonLastDay();
            if(_loc13_.time > 0)
            {
               this.setShowTime(_loc7_,_loc13_.time);
            }
            if(RedPointManager.whiteDragonTask)
            {
               top.addEffect(_loc7_);
            }
         }
         _loc15_ = "landingReward15";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.landingReward15)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "cyclicTrial";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.cyclicTrial)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "minYearTogether";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.minYearTogether)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "maxYearTogether";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.maxYearTogether)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "threeHit";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.threeHit)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "newRoleVote";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.newRoleVote)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "jieQiActivity";
         if(btnHasVisible(_loc15_))
         {
            if(RedPointManager.jieQiActivity)
            {
               top.addEffect(_loc15_);
            }
         }
         _loc15_ = "growthChallenge";
         if(btnHasVisible(_loc15_))
         {
            if(GrowthManager.getIns().redPoint)
            {
               top.addEffect(_loc15_);
            }
         }
         this.checkTongtianRiver();
         this.checkPvpMatch();
         this.checkConfig();
         _loc15_ = "mayDay";
         _loc12_ = this.mainPanel[_loc15_];
         if(_loc12_ && _loc12_.visible)
         {
            _loc18_ = MayDayManager.getIns().hasReward();
            _loc18_ = _loc18_ ? true : MayDayManager.getIns().canGetRankReward();
            _loc16_ = MayDayManager.getIns().hasCntTimeOk;
            if(_loc18_ || _loc16_)
            {
               top.addEffect(_loc15_);
            }
         }
         if(_loc17_.length > 0)
         {
            top.buttonShowHideBtns(_loc17_);
         }
         Unify.showTime(1,"-----------红点时间：");
      }
      
      private function addRemoveLightRemoveBtn(param1:Array, param2:String, param3:int) : void
      {
         if(param3 > 0)
         {
            top.addEffect(param2);
         }
         else if(param3 == 0)
         {
            top.removeEffect(param2);
         }
         else if(param3 < 0)
         {
            param1.push({
               "name":param2,
               "value":false
            });
         }
      }
      
      private function btnHasVisible(param1:String) : Boolean
      {
         var _loc2_:SimpleButton = this.getBtnByName(param1);
         return _loc2_ && _loc2_.visible;
      }
      
      private function checkPvpMatch() : void
      {
         var _loc2_:String = "pvpMatch";
         var _loc1_:SimpleButton = this.getBtnByName(_loc2_);
         var _loc3_:Object = ToolManager.openTimeData(_loc2_);
         if(!(_loc1_.visible && _loc3_.isOpen))
         {
            if(_loc1_.visible)
            {
               top.buttonShowHide(_loc2_,false);
            }
         }
      }
      
      private function setShowTime(param1:String, param2:Number, param3:int = 3) : void
      {
         var btn:SimpleButton;
         var txtTime:TimeText;
         var name:String = param1;
         var time:Number = param2;
         var showNum:int = param3;
         var txtName:String = "time_" + name;
         if(top.getChildByName(txtName))
         {
            top.removeChild(top.getChildByName(txtName));
         }
         if(time > 0)
         {
            btn = this.getBtnByName(name);
            txtTime = TimeTextManager.getIns().createTimeText(name,time,16777215,14,"center");
            txtTime.onlyShowTime = true;
            txtTime.text.x = btn.x + btn.width / 2;
            txtTime.text.y = btn.y + btn.height;
            txtTime.text.autoSize = "center";
            txtTime.text.name = txtName;
            Unify.addGlowFilter(txtTime.text,0);
            top.addChild(txtTime.text);
            txtTime.showNum = showNum;
            txtTime.setTime();
            txtTime.timeOverFun = function():void
            {
               TimeTextManager.getIns().removeTimeText(name);
            };
         }
      }
      
      private function checkTongtianRiver() : void
      {
         var removeTime:* = function():void
         {
            if(txtTime && txtTime.text)
            {
               if(top.contains(txtTime.text))
               {
                  top.removeChild(txtTime.text);
               }
            }
            TimeTextManager.getIns().removeTimeText(name);
            TimeFactory.getIns().removeTime(name);
         };
         var name:String = "tongtianRiver";
         var btn:SimpleButton = this.getBtnByName(name);
         var o:Object = ToolManager.openTimeData(name);
         var hasTime:Boolean = Boolean(TimeFactory.getIns().getContentTime(name));
         var txtTime:TimeText = TimeTextManager.getIns().getTimeText(name);
         if(!(btn.visible && o.isOpen))
         {
            if(btn.visible)
            {
               top.buttonShowHide(name,false);
               removeTime();
            }
         }
         if(hasTime && btn.visible == false)
         {
            removeTime();
         }
      }
      
      private function getBtnByName(param1:String) : SimpleButton
      {
         var _loc2_:SimpleButton = mainPanel[param1];
         top.removeEffect(param1);
         return _loc2_;
      }
      
      private function checkConfig() : void
      {
         var vo:ToolTopIconVo;
         var name:String;
         var remain:int;
         var checkLight:* = function(param1:String, param2:int):void
         {
            var _loc3_:SimpleButton = mainPanel.getChildByName(param1) as SimpleButton;
            top.removeEffect(param1);
            if(_loc3_ && _loc3_.visible)
            {
               if(param2 > 0)
               {
                  top.addEffect(param1);
               }
            }
         };
         var i:int = 0;
         while(i < topIcons.length)
         {
            vo = topIcons[i];
            name = vo.content;
            if(vo.freeName != "-1")
            {
               remain = vo.freeNum - EveryDaySetting.getIns()[vo.freeName];
               checkLight(name,remain);
            }
            else if(vo.dungeonId != -1)
            {
               remain = ItemVoManager.getIns().getFightNumRemain(vo.dungeonId);
               checkLight(name,remain);
            }
            else if(vo.dungeonHelperType != -1)
            {
               remain = ItemVoManager.getIns().getDungeonHelperNumRemain(vo.dungeonHelperType);
               checkLight(name,remain);
            }
            else if(vo.treasureShareId != -1)
            {
               remain = ShareCountManager.boxById(vo.treasureShareId);
               checkLight(name,remain);
            }
            i = i + 1;
         }
      }
   }
}

