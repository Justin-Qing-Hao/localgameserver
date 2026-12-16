package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.managers.DateModelManager;
   import models.vo.module.WorkersRewardVo;
   import modules.mayDay.model.MayDayProxy;
   import modules.utils.ArrayManager;
   import modules.utils.Unify;
   
   public class MayDayManager extends Singleton
   {
      
      public var workersDay:Object = {};
      
      private var reward:Object;
      
      private var rank:Object;
      
      public function MayDayManager()
      {
         super();
      }
      
      public static function getIns() : MayDayManager
      {
         return Singleton.getIns(MayDayManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("workersDay"))
         {
            workersDay = param1.workersDay;
            reward = workersDay.reward || {};
            rank = workersDay.rank || null;
         }
      }
      
      public function get totalScore() : int
      {
         return workersDay.totalScore || 0;
      }
      
      public function getRewardById(param1:*) : Boolean
      {
         return reward[param1];
      }
      
      public function hasReward() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:WorkersRewardVo = null;
         var _loc1_:Array = Unify.vos("WorkersReward");
         _loc1_ = ArrayManager.getIns().getVosByParam(_loc1_,["rewardType"],[1]);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(totalScore >= _loc2_.workersMoney)
            {
               if(getRewardById(_loc2_.id) == false)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function canGetRankReward() : Boolean
      {
         var _loc1_:Boolean = rank == null;
         var _loc3_:int = int(workersDay.totalScore || 0);
         var _loc4_:Boolean = true;
         var _loc2_:Boolean = DateModelManager.getIns().isTimeWithinByActivityId(MayDayProxy.workerDayVo.rankRewardActivityId);
         return _loc1_ && _loc2_ && _loc4_;
      }
      
      public function hasRankReward() : Boolean
      {
         return rank != null;
      }
      
      public function get remain() : int
      {
         return MayDayProxy.workerDayVo.freeNum - EveryDaySetting.getIns().killPestCnt;
      }
      
      public function get hasCntTimeOk() : Boolean
      {
         var _loc1_:Boolean = DateModelManager.getIns().isTimeWithinByActivityId(MayDayProxy.workerDayVo.activityId);
         return remain > 0 && _loc1_;
      }
   }
}

