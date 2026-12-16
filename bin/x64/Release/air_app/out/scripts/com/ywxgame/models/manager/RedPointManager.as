package com.ywxgame.models.manager
{
   import models.configs.CommonConfig;
   import models.vo.module.ThreeHitHelperVo;
   import modules.jobRank.model.JobRankProxy;
   import modules.minYearTogether.model.MYTProxy;
   import modules.utils.Unify;
   import modules.whiteDragonTask.model.WDTProxy;
   
   public class RedPointManager
   {
      
      public function RedPointManager()
      {
         super();
      }
      
      public static function get whiteDragonTask() : Boolean
      {
         return WDTProxy.help.isBuffTaskCanReward || TaskManager.getIns().checkWhite1IsComplete() || TaskManager.getIns().checkWhite2IsComplete();
      }
      
      public static function get rechargeThank3() : Boolean
      {
         return RechargeManager.getIns().canGetRechargeReward || RechargeManager.getIns().canRewardSuper || RechargeManager.getIns().canRewardConsume(1) || RechargeManager.getIns().midAtuRed;
      }
      
      public static function get xiaoFeiDeYuanBao() : Boolean
      {
         return RechargeManager.getIns().canRewardConsume(2);
      }
      
      public static function get landingReward15() : Boolean
      {
         return LR15Manager.getIns().redPoint;
      }
      
      public static function get jobRank() : Boolean
      {
         return JobRankProxy.getNewRankRewardState() == 1;
      }
      
      public static function get cyclicTrial() : Boolean
      {
         return ActivityManager.getIns().cyclicTrialRedPoint;
      }
      
      public static function get minYearTogether() : Boolean
      {
         return MYTProxy.redPoint1 || MYTProxy.redPoint2 || MYTProxy.redPoint3 || MYTProxy.redPoint4;
      }
      
      public static function get maxYearTogether() : Boolean
      {
         return MaxYearManager.getIns().redPoint;
      }
      
      public static function get threeHit() : Boolean
      {
         var _loc6_:int = 0;
         var _loc1_:Boolean = false;
         var _loc3_:Array = EveryDayActivity.getIns().eliminateAct.reward || [];
         var _loc5_:int = int(EveryDayActivity.getIns().eliminateAct.totalHit);
         var _loc2_:ThreeHitHelperVo = Unify.vo(1,"ThreeHitHelper");
         var _loc4_:Array = _loc2_.killHp.split(";");
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            if(_loc5_ >= _loc4_[_loc6_])
            {
               _loc1_ = _loc3_[_loc6_] != 1;
               if(_loc1_)
               {
                  return true;
               }
            }
            _loc6_++;
         }
         if(!EveryDayActivity.getIns().eliminateAct.count)
         {
            return true;
         }
         return false;
      }
      
      public static function get jieQiActivity() : Boolean
      {
         return !ActivityManager.getIns().getActReward(CommonConfig.jieQiActivityId);
      }
      
      public static function get newRoleVote() : Boolean
      {
         return RecordUserManager.getIns().newRoleVote == 0 && Unify.playerPower >= CommonConfig.volePower;
      }
   }
}

