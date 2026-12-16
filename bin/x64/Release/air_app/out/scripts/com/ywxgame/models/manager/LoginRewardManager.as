package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.managers.DateModelManager;
   import modules.utils.Unify;
   
   public class LoginRewardManager extends Singleton
   {
      
      protected var _day:Number = 0;
      
      protected var _lastGetTime:Number = 0;
      
      protected var _allDay:int = 8;
      
      protected var _activeId:int = 0;
      
      public function LoginRewardManager()
      {
         super();
      }
      
      public static function getIns() : LoginRewardManager
      {
         return Singleton.getIns(LoginRewardManager);
      }
      
      public function initData(param1:Object) : void
      {
         _lastGetTime = _day = 0;
         if(param1)
         {
            if(param1.hasOwnProperty("lastGetTime"))
            {
               _lastGetTime = param1.lastGetTime;
               _day = param1.day;
               _activeId = param1.activeId;
            }
         }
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
      
      public function getDatas(param1:int = 1) : Array
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Array = Unify.vos("LandingReward");
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            if(_loc3_.landingType == param1)
            {
               _loc2_.push(_loc3_);
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc2_,"id");
         return _loc2_;
      }
   }
}

