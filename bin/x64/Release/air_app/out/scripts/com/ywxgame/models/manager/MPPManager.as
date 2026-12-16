package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class MPPManager extends Singleton
   {
      
      private var data:Object = {};
      
      public function MPPManager()
      {
         super();
      }
      
      public static function getIns() : MPPManager
      {
         return Singleton.getIns(MPPManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         this.clear();
         _loc3_ = 0;
         while(_loc3_ < param1.list.length)
         {
            _loc2_ = param1.list[_loc3_];
            this.pushRoom(_loc2_);
            _loc3_++;
         }
      }
      
      public function pushRoom(param1:Object) : void
      {
         data[param1.roomId] = param1;
      }
      
      public function getRoom(param1:String) : Object
      {
         return data[param1];
      }
      
      public function getFightData(param1:String) : Object
      {
         var _loc3_:Array = null;
         var _loc8_:Array = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc6_:int = 0;
         var _loc4_:Object = data[param1];
         if(_loc4_ != null)
         {
            _loc3_ = new Array(null,null,null,null);
            _loc8_ = _loc4_.players;
            _loc5_ = _loc4_.seating;
            _loc7_ = 0;
            while(_loc7_ < _loc8_.length)
            {
               _loc2_ = _loc8_[_loc7_];
               if(_loc2_)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.length)
                  {
                     if(_loc2_.playerId == _loc5_[_loc6_])
                     {
                        _loc3_[_loc6_] = _loc2_;
                     }
                     _loc6_++;
                  }
               }
               _loc7_++;
            }
            _loc4_["players"] = _loc3_;
         }
         return _loc4_;
      }
      
      public function clear() : void
      {
         data = {};
      }
      
      public function get list() : Object
      {
         return data;
      }
   }
}

