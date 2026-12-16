package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.OldPlayerReturnVo;
   
   public class OldPlayerReturnManager extends Singleton
   {
      
      private var time:Number = 0;
      
      private var offlineDay:Number;
      
      private var reward:Number;
      
      private var lastGetTime:Number;
      
      private var _day:Number = 0;
      
      private var _allDay:int = 7;
      
      private var vo:OldPlayerReturnVo;
      
      public function OldPlayerReturnManager()
      {
         super();
      }
      
      public static function getIns() : OldPlayerReturnManager
      {
         return Singleton.getIns(OldPlayerReturnManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = null;
         vo = ItemVoManager.getIns().getConfigVoById(1,"OldPlayerReturn") as OldPlayerReturnVo;
         if(param1.hasOwnProperty("oldPlayerReturn"))
         {
            _loc2_ = param1.oldPlayerReturn;
            _day = _loc2_.day || 0;
            lastGetTime = _loc2_.lastGetTime || 0;
            offlineDay = _loc2_.offlineDay || 0;
            time = _loc2_.time || 0;
            reward = _loc2_.reward || 0;
         }
      }
      
      public function get leaveDay() : Number
      {
         return offlineDay;
      }
      
      public function get day() : Number
      {
         return _day;
      }
      
      public function get startTime() : Number
      {
         return time;
      }
      
      public function get endTime() : Number
      {
         var _loc2_:Number = returnVo.continueTime;
         _loc2_ *= DateModelManager.getIns().oneDayMillisecond;
         return startTime + _loc2_;
      }
      
      public function get rewardTime() : Number
      {
         return reward;
      }
      
      public function get returnVo() : OldPlayerReturnVo
      {
         return vo;
      }
      
      public function get isOldPlayer() : Boolean
      {
         return offlineDay >= vo.offlineTime;
      }
      
      public function get isAutoReward() : Boolean
      {
         if(isOldPlayer)
         {
            if(endTime - GameData.serverTime > 0)
            {
               if(reward == 0)
               {
                  return true;
               }
            }
         }
         return false;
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
         var _loc1_:Boolean = _day == allDay;
         return _loc4_ || _loc1_;
      }
      
      public function get allIsGetReward() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().getMonthDateNum(GameData.serverTime);
         return _day == allDay;
      }
   }
}

