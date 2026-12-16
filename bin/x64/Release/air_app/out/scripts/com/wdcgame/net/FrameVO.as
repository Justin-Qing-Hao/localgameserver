package com.wdcgame.net
{
   import com.wdcgame.utils.VoBasic;
   
   public class FrameVO extends VoBasic
   {
      
      public var playerIndex:int;
      
      public var keys:Object;
      
      public var objs:Object;
      
      public var currentFrame:Number;
      
      public var ctime:Number;
      
      public var pv:Number;
      
      public var exitPs:Array = [];
      
      public var pickUp:Boolean;
      
      public var rand:Boolean;
      
      public function FrameVO()
      {
         super();
      }
      
      public function build(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         keys = [];
         currentFrame = param1.currFrame;
         _loc6_ = 0;
         while(_loc6_ < param1.playerOper.length)
         {
            _loc4_ = param1.playerOper[_loc6_];
            _loc3_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.keys.length)
            {
               _loc2_ = int(_loc4_.keys[_loc5_].key);
               _loc3_.push(_loc2_);
               _loc5_++;
            }
            keys[_loc4_.playerIdIndex] = _loc3_;
            _loc6_++;
         }
      }
      
      override public function toString() : String
      {
         var _loc2_:String = "";
         for(var _loc1_:String in keys)
         {
            _loc2_ += _loc1_ + keys[_loc1_][0];
         }
         return _loc2_;
      }
   }
}

