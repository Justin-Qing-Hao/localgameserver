package com.wdcgame.utils
{
   import com.wdcgame.engine.core.GameFrame;
   
   public class ArrayUtils
   {
      
      private static var _res:Array;
      
      private static var _checkStr:String;
      
      public function ArrayUtils()
      {
         super();
      }
      
      public static function filterNoValue(param1:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:* = undefined;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            if(_loc3_)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function filterKeepOne(param1:Array) : Array
      {
         _res = [];
         return param1.filter(filterKeepOneFunc);
      }
      
      private static function filterKeepOneFunc(param1:*, param2:int, param3:Array) : Boolean
      {
         var _loc4_:int = _res.indexOf(param1);
         if(_loc4_ == -1)
         {
            _res.push(param1);
            return true;
         }
         return false;
      }
      
      public static function filterKeepOneInObj(param1:Array, param2:String) : Array
      {
         _res = [];
         _checkStr = param2;
         return param1.filter(filterKeepOneFunc2);
      }
      
      private static function filterKeepOneFunc2(param1:*, param2:int, param3:Array) : Boolean
      {
         var _loc4_:int = _res.indexOf(param1[_checkStr]);
         if(_loc4_ == -1)
         {
            _res.push(param1[_checkStr]);
            return true;
         }
         return false;
      }
      
      public static function randNum(param1:Number, param2:Number, param3:Boolean = false) : Array
      {
         var _loc7_:* = undefined;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:int = param2 - param1 + 1;
         var _loc5_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc5_[_loc9_] = param2 - _loc9_;
            _loc9_++;
         }
         if(_loc5_.length == 2)
         {
            if(GameFrame.battleModelManager.getRandom("randNum") > 0.5)
            {
               _loc7_ = _loc5_[0];
               _loc5_[0] = _loc5_[1];
               _loc5_[1] = _loc7_;
            }
         }
         else
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_)
            {
               _loc7_ = _loc5_[_loc8_];
               _loc6_ = int(GameFrame.battleModelManager.getRandom("randNum") * _loc4_);
               if(param3)
               {
                  GameFrame.battleModelManager.createRandom(NaN);
               }
               _loc5_[_loc8_] = _loc5_[_loc6_];
               _loc5_[_loc6_] = _loc7_;
               _loc8_++;
            }
         }
         return _loc5_;
      }
      
      public static function randArray(param1:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Array = randNum(0,param1.length - 1);
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_.push(param1[_loc3_[_loc4_]]);
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function arrayToNumberMc(param1:Array, param2:Array) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Array = param1.reverse();
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            param2[_loc6_].visible = false;
            _loc6_++;
         }
         var _loc3_:int = 1;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            param2[_loc5_].visible = true;
            _loc3_ = int(_loc4_[_loc5_]) + 1;
            param2[_loc5_].gotoAndStop(_loc3_);
            _loc5_++;
         }
      }
      
      public static function arrayHasOne(param1:Object, param2:Object) : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = param1[_loc6_];
            _loc5_ = 0;
            while(_loc5_ < param2.length)
            {
               _loc4_ = param2[_loc5_];
               if(_loc3_ == _loc4_)
               {
                  return true;
               }
               _loc5_++;
            }
            _loc6_++;
         }
         return false;
      }
   }
}

