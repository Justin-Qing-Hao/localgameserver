package com.wdcgame.utils
{
   public class Random
   {
      
      private var _seed:Number = 1;
      
      public function Random(param1:Number = 0)
      {
         super();
         if(param1 != 0)
         {
            _seed = param1;
         }
      }
      
      public static function Range(param1:Number, param2:Number) : Number
      {
         return param1 + (param2 - param1) * Math.random();
      }
      
      public static function getArrayRand(param1:Array, param2:Number) : Number
      {
         var _loc3_:Number = 0;
         for(var _loc5_:String in param1)
         {
            _loc3_ += Number(param1[Number(_loc5_)]);
         }
         param2 *= _loc3_;
         for(var _loc4_:String in param1)
         {
            if(param2 <= Number(param1[int(_loc4_)]))
            {
               return Number(_loc4_);
            }
            param2 -= Number(param1[_loc4_]);
         }
         return 0;
      }
      
      public function random() : Number
      {
         _seed = _seed * 16807 % 2147483647;
         return _seed / 2147483647;
      }
   }
}

