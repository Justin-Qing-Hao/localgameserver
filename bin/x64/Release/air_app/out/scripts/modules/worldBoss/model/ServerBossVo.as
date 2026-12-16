package modules.worldBoss.model
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.WBManager;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.WorldBossHelperVo;
   
   public class ServerBossVo extends VoBasic
   {
      
      public var bossId:Number;
      
      public var hp:Number;
      
      public var hpMax:Number;
      
      public var endTime:Number;
      
      public var rebirthTime:Number;
      
      public var roomId:String;
      
      public var userCnt:Number;
      
      public function ServerBossVo(param1:Object)
      {
         super();
         this.buildFromObject(param1);
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.boss)
         {
            this.bossId = param1.boss.bossId;
            this.hp = param1.boss.hp;
            this.hpMax = param1.boss.hpMax;
         }
      }
      
      public function get roomIndex() : String
      {
         var _loc2_:int = int(roomId.split("_")[1]);
         return DateModelManager.getIns().numberFormat(_loc2_ + 1);
      }
      
      public function get remainTime() : Number
      {
         return rebirthTime - GameData.serverTime;
      }
      
      public function get hpRatio() : Number
      {
         return hp / hpMax;
      }
      
      public function get roomStatus() : int
      {
         var _loc1_:* = 0;
         var _loc5_:int = 0;
         var _loc3_:WorldBossHelperVo = WBManager.getIns().helpVo;
         var _loc2_:Number = userCnt / _loc3_.roomPeople;
         var _loc4_:int = int(_loc3_.roomStatus.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc2_ < _loc3_.roomStatus[_loc5_])
            {
               _loc1_ = _loc5_;
               break;
            }
            if(_loc2_ == _loc3_.roomStatus[_loc4_ - 1])
            {
               _loc1_ = int(_loc4_ - 1);
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function get roomStatusName() : String
      {
         return WBManager.getIns().helpVo.roomStatusName[roomStatus];
      }
   }
}

