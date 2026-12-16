package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.tongtianRiver.TTREscortVo;
   import com.ywxgame.models.vo.tongtianRiver.TTRShipVo;
   import models.GameData;
   import models.vo.module.TongtianRiverShipVo;
   import models.vo.module.TongtianRiverVo;
   import modules.utils.Unify;
   
   public class TTRManager extends Singleton
   {
      
      private var data:Object;
      
      private var riverVo:TongtianRiverVo;
      
      private var escortVo:TTREscortVo;
      
      private var shipVo:TongtianRiverShipVo;
      
      private var ships:Array = [];
      
      public function TTRManager()
      {
         super();
      }
      
      public static function getIns() : TTRManager
      {
         return Singleton.getIns(TTRManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(riverVo == null)
         {
            riverVo = Unify.vo(1,"TongtianRiver") as TongtianRiverVo;
         }
         if(param1.hasOwnProperty("tongtianRiver"))
         {
            data = param1.tongtianRiver;
            if(data.escortData)
            {
               escortVo = new TTREscortVo(data.escortData);
            }
            else
            {
               escortVo = null;
            }
            if(data.shipId)
            {
               shipVo = Unify.vo(data.shipId,"TongtianRiverShip") as TongtianRiverShipVo;
            }
         }
      }
      
      public function setShipsData(param1:Array) : void
      {
         var values:Array = param1;
         ships.length = 0;
         values.forEach(function(param1:*, param2:*, param3:*):void
         {
            var _loc4_:TTRShipVo = new TTRShipVo(param1);
            ships.push(_loc4_);
         });
      }
      
      public function pushShipData(param1:TTRShipVo) : void
      {
         if(ships.indexOf(param1))
         {
            ships.push(param1);
         }
      }
      
      public function removeMyShipData() : void
      {
         ships.forEach(function(param1:*, param2:*, param3:*):void
         {
            if(param1)
            {
               if(param1.uid == GameData.uid)
               {
                  ships.splice(param2,1);
                  return;
               }
            }
         });
      }
      
      public function getHireConsumeId(param1:Number) : int
      {
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:Array = commonVo.hireConsumeId.split(";");
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc2_ = String(_loc7_[_loc6_]).split(",");
            _loc4_ = int(_loc2_[0]);
            _loc3_ = int(_loc2_[1]);
            _loc5_ = param1 - FightPowerManager.getIns().p1CurrentFight;
            if(_loc5_ < _loc4_)
            {
               return _loc3_;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function get shipId() : Number
      {
         return data.shipId;
      }
      
      public function get goodType() : Number
      {
         return data.goodType * 1000;
      }
      
      public function get goodId() : Number
      {
         return goodType + data.goodId;
      }
      
      public function get commonVo() : TongtianRiverVo
      {
         return riverVo;
      }
      
      public function get escortData() : TTREscortVo
      {
         return escortVo;
      }
      
      public function get configShip() : TongtianRiverShipVo
      {
         return shipVo;
      }
      
      public function get allShips() : Array
      {
         return ships;
      }
   }
}

