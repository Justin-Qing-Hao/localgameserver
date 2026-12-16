package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.DailyTaskHelperVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class DailyTaskManager extends Singleton
   {
      
      public var day:int = 0;
      
      public var dailyTaskMoney:Number = 0;
      
      public var lastSignInTime:Number = 0;
      
      public var reward:Object = {};
      
      private var startTime:Number = 0;
      
      private var data:Object;
      
      private var dailyTaskExp:Number = 0;
      
      private var totalExp:int = 600;
      
      public function DailyTaskManager()
      {
         super();
      }
      
      public static function getIns() : DailyTaskManager
      {
         return Singleton.getIns(DailyTaskManager);
      }
      
      public function initData(param1:Object) : void
      {
         this.data = param1;
         this.setData("day");
         this.setData("dailyTaskExp");
         this.setData("dailyTaskMoney");
         this.setData("lastSignInTime");
         this.setData("reward");
         this.setData("startTime");
         if(lastSignInTime > 0)
         {
            if(remainTime > DateModelManager.getIns().oneDayMillisecond)
            {
               day = 0;
            }
         }
      }
      
      private function get remainTime() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Date = new Date(GameData.serverTime);
         _loc2_.setHours(0,0,0,0);
         return _loc2_.getTime() - lastSignInTime;
      }
      
      protected function setData(param1:String) : void
      {
         if(data && data.hasOwnProperty(param1))
         {
            this[param1] = data[param1];
         }
         else if(param1 == "reward")
         {
            this[param1] = {};
         }
         else
         {
            this[param1] = 0;
         }
      }
      
      public function get helpVo() : DailyTaskHelperVo
      {
         var _loc1_:Object = ItemVoManager.getIns().getConfigVoById(CommonConfig.dailyTaskSpecial,"DailyTaskHelper");
         return _loc1_ as DailyTaskHelperVo;
      }
      
      public function updateDailyTaskMoney(param1:int) : void
      {
         dailyTaskMoney += param1;
      }
      
      public function get expProgress() : Number
      {
         return dailyTaskExp / totalExp;
      }
      
      public function get expString() : String
      {
         return dailyTaskExp + "/" + totalExp;
      }
      
      public function get exp() : int
      {
         return dailyTaskExp;
      }
      
      public function addExp(param1:int) : void
      {
         dailyTaskExp += param1;
      }
      
      public function get canSigin() : Boolean
      {
         if(lastSignInTime > 0)
         {
            return remainTime >= 0;
         }
         return true;
      }
      
      public function get siginRewards() : Array
      {
         var _loc1_:int = canSigin ? Math.min(180,day + 1) : day;
         var _loc2_:Object = ItemVoManager.getIns().getConfigVoById(_loc1_,"DailyTaskSignIn");
         return String(_loc2_.count).split(",");
      }
      
      public function get fashionIds() : Array
      {
         var _loc2_:Array = helpVo.fashionId.split(";");
         var _loc1_:String = _loc2_[Unify.getRoleFrame(UserModelManager.getIns().playerUserVo1.charId) - 1];
         return _loc1_.split(",");
      }
      
      public function get overTime() : Number
      {
         var _loc1_:Number = startTime + helpVo.continueTime * DateModelManager.getIns().oneDayMillisecond;
         return DateModelManager.getIns().getNighttime(_loc1_);
      }
      
      public function get hasReward() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTaskReward");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(exp >= _loc2_.id)
            {
               if(reward[_loc2_.id] == null)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         if(canSigin)
         {
            return true;
         }
         return TaskManager.getIns().checkDailyComplete();
      }
   }
}

