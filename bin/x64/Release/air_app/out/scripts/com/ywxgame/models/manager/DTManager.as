package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import localfix.LocalDemonTowerUI;
   
   public class DTManager extends Singleton
   {
      
      public var currLayer:int = 1;
      
      public var maxLayer:int = 0;
      
      public var currId:int = 1;
      
      public var maxId:int = 1;
      
      public var towerIds:Array;
      
      public var count:int = 5;
      
      private var _addCnt:int = 0;
      
      public function DTManager()
      {
         super();
      }
      
      public static function getIns() : DTManager
      {
         return Singleton.getIns(DTManager);
      }
      
      public function get addCnt() : int
      {
         return _addCnt;
      }
      
      public function set addCnt(param1:int) : void
      {
         _addCnt = param1;
      }
      
      public function initData(param1:Object) : void
      {
         param1 = LocalDemonTowerUI.normalize(param1);
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1.hasOwnProperty("demonTower"))
         {
            _loc4_ = param1.demonTower;
            if(_loc4_.hasOwnProperty("cur"))
            {
               towerIds = _loc4_.cur.towerIds;
               currId = _loc4_.cur.layer;
               _loc3_ = int(_loc4_.cur.layer) - 1;
               _loc2_ = 1;
               currLayer = _loc3_ * 10 + _loc2_;
               if(_loc4_.hasOwnProperty("bestRecord"))
               {
                  _loc3_ = int(_loc4_.bestRecord.layer) - 1;
                  _loc2_ = int(_loc4_.bestRecord.index);
                  _loc2_ = _loc2_ > 0 ? _loc2_ : 0;
                  maxLayer = _loc3_ * 10 + _loc2_;
                  maxId = _loc4_.bestRecord.layer;
                  if(_loc4_.bestRecord.index >= 0)
                  {
                     maxLayer = maxLayer + 1;
                  }
               }
               if(_loc4_.hasOwnProperty("count"))
               {
                  count = int(_loc4_.count);
               }
            }
         }
      }
      
      public function updateCurrId(param1:int) : void
      {
         currId += param1;
      }
      
      public function removeData() : void
      {
         currLayer = 1;
         maxLayer = 0;
         currId = 1;
         maxId = 1;
         towerIds = null;
         count = 5;
      }
   }
}

