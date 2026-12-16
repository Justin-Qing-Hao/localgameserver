package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.vo.module.WorldBossHelperVo;
   import modules.utils.Unify;
   import modules.worldBoss.model.ServerBossVo;
   
   public class WBManager extends Singleton
   {
      
      public var helpVo:WorldBossHelperVo;
      
      public var roomDatas:Array = [];
      
      private var count:int = 5;
      
      public function WBManager()
      {
         super();
      }
      
      public static function getIns() : WBManager
      {
         return Singleton.getIns(WBManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = null;
         if(param1.hasOwnProperty("worldBoss"))
         {
            _loc2_ = param1.worldBoss;
            if(_loc2_.hasOwnProperty("count"))
            {
               count = int(_loc2_.count);
            }
            if(helpVo == null)
            {
               helpVo = Unify.vo(1,"WorldBossHelper") as WorldBossHelperVo;
            }
         }
      }
      
      public function setRoomData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ServerBossVo = null;
         roomDatas = [];
         if(param1.hasOwnProperty("rooms"))
         {
            _loc3_ = 0;
            while(_loc3_ < param1.rooms.length)
            {
               _loc2_ = new ServerBossVo(param1.rooms[_loc3_]);
               roomDatas.push(_loc2_);
               _loc3_++;
            }
         }
      }
      
      public function updateCount(param1:Object) : void
      {
         count = param1.count;
      }
      
      public function get hasCount() : Boolean
      {
         return count > 0;
      }
      
      public function get hasCountMax() : Boolean
      {
         return count == helpVo.challengeNumMax;
      }
      
      public function get remain() : String
      {
         return count + "/" + helpVo.challengeNumMax;
      }
      
      public function get currCount() : int
      {
         return count;
      }
      
      public function get maxCount() : int
      {
         return helpVo.challengeNumMax;
      }
      
      public function getTimeNameById(param1:int) : String
      {
         return "worldBoss_" + param1;
      }
   }
}

