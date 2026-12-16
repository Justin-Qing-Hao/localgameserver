package com.ywxgame.models.manager
{
   import models.proxys.DungeonGradeProxy;
   import models.vo.module.DungeonTreasureShareVo;
   import modules.utils.Unify;
   
   public class ShareCountManager
   {
      
      public function ShareCountManager()
      {
         super();
      }
      
      public static function get box1() : Number
      {
         return ShareCountManager.openBoxCount(1400100);
      }
      
      public static function get box2() : Number
      {
         return ShareCountManager.openBoxCount(1400200);
      }
      
      public static function get box3() : Number
      {
         return ShareCountManager.openBoxCount(1400300);
      }
      
      public static function boxById(param1:int) : Number
      {
         return ShareCountManager.openBoxCount(param1);
      }
      
      public static function getDunTreShareVoById(param1:int) : DungeonTreasureShareVo
      {
         var _loc2_:int = DungeonGradeProxy.getConfigById(param1).treasureShareId;
         return Unify.vo(param1,"DungeonTreasureShare");
      }
      
      public static function getCountById(param1:int) : Number
      {
         var _loc2_:int = DungeonGradeProxy.getConfigById(param1).treasureShareId;
         return ShareCountManager.openBoxCount(_loc2_);
      }
      
      public static function openBoxCount(param1:int) : int
      {
         var _loc3_:Object = EveryDaySetting.getIns().dungeonTreasure;
         var _loc4_:Object = _loc3_[param1];
         return int(_loc4_ ? _loc4_.remainCnt : 0);
      }
   }
}

