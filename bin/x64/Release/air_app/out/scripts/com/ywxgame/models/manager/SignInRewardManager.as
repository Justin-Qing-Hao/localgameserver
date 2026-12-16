package com.ywxgame.models.manager
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NationalDayVo;
   import models.vo.module.SignInVo;
   import modules.utils.Unify;
   
   public class SignInRewardManager extends Singleton
   {
      
      protected var _day:Object;
      
      protected var _reward:Object;
      
      protected var data:Object;
      
      protected var nationalSignIn:Object;
      
      public function SignInRewardManager()
      {
         super();
      }
      
      public static function getIns() : SignInRewardManager
      {
         return Singleton.getIns(SignInRewardManager);
      }
      
      public function initData(param1:Object) : void
      {
         SimpleTextLog.getIns().log2("SignInRewardManager-data=",param1);
         if(param1)
         {
            this.data = param1;
            _day = param1.day || {};
            _reward = param1.reward || {};
         }
         else
         {
            _day = {};
            _reward = {};
         }
      }
      
      public function get haveRemaind() : Boolean
      {
         var _loc10_:int = 0;
         var _loc9_:SignInVo = null;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc6_:Array = CommonConfig.signInReward.split(";");
         var _loc7_:Array = CommonConfig.signInTotal.split(";");
         var _loc2_:Array = ItemVoManager.getIns().getSignInVos();
         _loc10_ = 0;
         while(_loc10_ < _loc2_.length)
         {
            _loc9_ = _loc2_[_loc10_];
            if(_loc9_.id == int(_loc5_))
            {
               if(!day.hasOwnProperty(_loc5_))
               {
                  return true;
               }
            }
            _loc10_++;
         }
         var _loc1_:int = 0;
         for(var _loc3_:String in day)
         {
            _loc1_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc6_.length)
         {
            _loc8_ = int(_loc6_[_loc10_]);
            _loc4_ = int(_loc7_[_loc10_]);
            if(_loc1_ >= _loc4_)
            {
               if(!reward.hasOwnProperty(_loc8_))
               {
                  return true;
               }
            }
            _loc10_++;
         }
         return false;
      }
      
      public function get isGetAllReward() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Array = CommonConfig.signInReward.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = int(_loc2_[_loc4_]);
            if(reward && reward.hasOwnProperty(_loc3_))
            {
               _loc1_++;
            }
            _loc4_++;
         }
         return _loc2_.length == _loc1_;
      }
      
      public function get day() : Object
      {
         return _day;
      }
      
      public function get reward() : Object
      {
         return _reward;
      }
      
      public function initNationalDayData(param1:Object) : void
      {
         var _loc2_:RequestProxy = null;
         var _loc3_:NationalDayVo = Unify.vo(1,"NationalDay") as NationalDayVo;
         var _loc4_:ActivityVo = Unify.vo(_loc3_.activityId,"Activity") as ActivityVo;
         if(DateModelManager.getIns().isTimeWithinByObj(_loc4_))
         {
            if(param1)
            {
               this.nationalSignIn = null;
               _loc2_ = new RequestProxy();
               _loc2_.sendMessage("scene.activityHandler.getNationalDaySignInInfo",backNationalDayData);
            }
         }
      }
      
      private function backNationalDayData(param1:Object) : void
      {
         this.nationalDay = param1;
         ApplicationFacade.getInstance().sendNotification("UPDATE_TASK_NAVIGATE");
      }
      
      public function set nationalDay(param1:Object) : void
      {
         this.nationalSignIn = param1;
      }
      
      public function get nationalDayHasEffect() : Boolean
      {
         var _loc4_:Object = null;
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:String = null;
         var _loc5_:Object = null;
         if(nationalSignIn)
         {
            _loc4_ = nationalSignIn.data.reward || {};
            _loc6_ = nationalSignIn.data.day || {};
            _loc3_ = int(nationalSignIn.wish.total);
            _loc2_ = int(nationalSignIn.data.wishCnt || 0);
            _loc1_ = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"NationalDayReward");
            if(_loc5_)
            {
               if(!_loc6_[_loc1_])
               {
                  return true;
               }
            }
            _loc5_ = ItemVoManager.getIns().getConfigVoById(1,"NationalDay");
            if(_loc3_ >= _loc5_.wishAllNum && _loc2_ >= _loc5_.wishPersonalNum)
            {
               if(!_loc4_[_loc5_.rewardId])
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

