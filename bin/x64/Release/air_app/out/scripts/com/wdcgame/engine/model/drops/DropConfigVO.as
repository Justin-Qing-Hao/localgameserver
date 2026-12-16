package com.wdcgame.engine.model.drops
{
   import com.wdcgame.utils.VoBasic;
   
   public class DropConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var value:Object;
      
      public var describe:String;
      
      public var resourceId:Number;
      
      public var itemId:String;
      
      public function DropConfigVO()
      {
         super();
      }
      
      override public function buildFromCSV(param1:Array, param2:Array) : void
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc3_:Array = null;
         super.buildFromCSV(param1,param2);
         var _loc4_:String = String(value);
         var _loc6_:Array = _loc4_.split(";");
         if(_loc6_.length > 0)
         {
            value = {};
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc5_ = _loc6_[_loc7_];
               _loc3_ = _loc5_.split(":");
               value[_loc3_[0]] = _loc3_[1];
               _loc7_++;
            }
         }
      }
   }
}

