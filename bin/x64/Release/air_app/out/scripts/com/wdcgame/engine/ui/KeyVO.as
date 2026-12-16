package com.wdcgame.engine.ui
{
   public class KeyVO
   {
      
      private var _code:uint;
      
      public var name:String;
      
      public var current:int;
      
      public var last:int;
      
      private var _pressTimes:Vector.<Number>;
      
      private var _isDouble:Boolean;
      
      public function KeyVO(param1:String, param2:int, param3:int, param4:uint)
      {
         super();
         _code = param4;
         this.name = param1;
         this.current = param2;
         this.last = param3;
      }
      
      public function get isDouble() : Boolean
      {
         var _loc1_:Number = NaN;
         _isDouble = false;
         if(_pressTimes && _pressTimes.length > 1)
         {
            _loc1_ = _pressTimes[_pressTimes.length - 1] - _pressTimes[_pressTimes.length - 2];
            _isDouble = _loc1_ < 0.5 && _loc1_ >= 0;
         }
         return _isDouble;
      }
      
      public function get code() : uint
      {
         return _code;
      }
      
      public function addPressTime(param1:Number) : void
      {
         if(!_pressTimes)
         {
            _pressTimes = new Vector.<Number>();
         }
         _pressTimes.push(param1);
         if(_pressTimes.length > 2)
         {
            _pressTimes.shift();
         }
      }
      
      public function removePressTime() : void
      {
         _pressTimes = null;
      }
   }
}

