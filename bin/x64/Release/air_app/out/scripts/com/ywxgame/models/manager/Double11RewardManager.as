package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class Double11RewardManager extends LoginRewardManager
   {
      
      public function Double11RewardManager()
      {
         super();
         _allDay = 30;
      }
      
      public static function getIns() : Double11RewardManager
      {
         return Singleton.getIns(Double11RewardManager);
      }
   }
}

