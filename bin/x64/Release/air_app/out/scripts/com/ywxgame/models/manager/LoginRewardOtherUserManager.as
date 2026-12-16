package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   
   public class LoginRewardOtherUserManager extends Singleton
   {
      
      protected var _day:Number = 0;
      
      protected var _lastGetTime:Number = 0;
      
      protected var _allDay:int;
      
      public var childMoney:int = 0;
      
      public function LoginRewardOtherUserManager()
      {
         super();
      }
      
      public static function getIns() : LoginRewardOtherUserManager
      {
         return Singleton.getIns(LoginRewardOtherUserManager);
      }
      
      public function initData(param1:Object) : void
      {
         _lastGetTime = 0;
         _day = 0;
         childMoney = 0;
         _allDay = CommonConfig.landingRewardOtherUserTotal;
         if(param1)
         {
            if(param1.hasOwnProperty("lastGetTime"))
            {
               _lastGetTime = param1.lastGetTime;
               _day = param1.day;
            }
            if(param1.hasOwnProperty("childMoney"))
            {
               childMoney = param1.childMoney;
            }
         }
      }
      
      public function addChildMoney(param1:int) : void
      {
         childMoney += param1;
      }
      
      public function get lastGetTime() : Number
      {
         return _lastGetTime;
      }
      
      public function get day() : Number
      {
         return _day;
      }
      
      public function get allDay() : Number
      {
         return _allDay;
      }
      
      public function get todayIsGetReward() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().getMonthDateNum(lastGetTime);
         var _loc3_:int = DateModelManager.getIns().getMonthDateNum(GameData.serverTime);
         var _loc4_:Boolean = _loc2_ == _loc3_;
         var _loc1_:Boolean = day == allDay;
         return _loc4_ || _loc1_;
      }
      
      public function get allIsGetReward() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().getMonthDateNum(GameData.serverTime);
         return day == allDay;
      }
   }
}

