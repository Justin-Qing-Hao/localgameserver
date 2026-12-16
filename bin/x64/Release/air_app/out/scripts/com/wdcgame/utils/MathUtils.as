package com.wdcgame.utils
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.error.NullError;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MathUtils
   {
      
      public static var RandSeed:Number;
      
      public function MathUtils()
      {
         super();
      }
      
      public static function decimal(param1:Number, param2:int, param3:Boolean = false) : Number
      {
         var _loc5_:int = Math.pow(10,param2);
         var _loc4_:Number = Math.floor(param1 * _loc5_) / _loc5_;
         if(param3)
         {
            _loc4_ = Math.round(param1 * _loc5_) / _loc5_;
         }
         return _loc4_;
      }
      
      public static function randNum(param1:Number, param2:Number) : Array
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:* = undefined;
         var _loc5_:Number = NaN;
         var _loc3_:int = param2 - param1 + 1;
         var _loc4_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc3_)
         {
            _loc4_[_loc8_] = param2 - _loc8_;
            _loc8_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc6_ = _loc4_[_loc7_];
            _loc5_ = int(GameFrame.battleModelManager.getRandom("randNum") * _loc3_);
            _loc4_[_loc7_] = _loc4_[_loc5_];
            _loc4_[_loc5_] = _loc6_;
            _loc7_++;
         }
         return _loc4_;
      }
      
      public static function drawCurve(param1:Point, param2:Point, param3:int) : Array
      {
         var _loc11_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc12_:int = 0;
         var _loc8_:Point = null;
         var _loc6_:Number = (param2.x - param1.x) / param3;
         var _loc5_:Array = [];
         var _loc7_:Number = (param1.y + param2.y) / 2;
         var _loc4_:Number = (param1.y - param2.y) / 2;
         var _loc9_:Number = 3.141592653589793 / param3;
         _loc12_ = 0;
         while(_loc12_ < param3)
         {
            _loc11_ = param1.x + _loc6_ * _loc12_;
            _loc10_ = _loc7_ + _loc4_ * Math.cos(_loc9_ * _loc12_);
            _loc8_ = new Point(_loc11_,_loc10_);
            _loc5_.push(_loc8_);
            _loc12_++;
         }
         return _loc5_;
      }
      
      public static function hudu2JiaoDu(param1:Number) : Number
      {
         return param1 * 180 / 3.141592653589793;
      }
      
      public static function jiaoDu2Hudu(param1:Number) : Number
      {
         return param1 * 3.141592653589793 / 180;
      }
      
      public static function fengAngle(param1:Number, param2:int, param3:Number) : Array
      {
         var _loc4_:Number = NaN;
         var _loc7_:int = 0;
         var _loc6_:Number = param1 - (param2 - 1) / 2 * param3;
         var _loc5_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < param2)
         {
            _loc4_ = _loc6_ + _loc7_ * param3;
            _loc5_.push(_loc4_);
            _loc7_++;
         }
         return _loc5_;
      }
      
      public static function getRandPointFromRectangle(param1:Rectangle) : Point
      {
         var _loc4_:int = param1.x + GameFrame.battleModelManager.getRandom("getRandPointFromRectangle") * param1.width;
         var _loc3_:int = param1.y + GameFrame.battleModelManager.getRandom("getRandPointFromRectangle") * param1.height;
         return new Point(_loc4_,_loc3_);
      }
      
      public static function lerp(param1:Number, param2:Number, param3:Number, param4:Number = 0.005) : Number
      {
         var _loc5_:Number = (param2 - param1) * param3;
         _loc5_ = _loc5_ + param1;
         if(param3 == 1)
         {
            _loc5_ = param2;
         }
         if(Math.abs(param2 - param1) <= param4)
         {
            _loc5_ = param2;
         }
         return _loc5_;
      }
      
      public static function lerpAngle(param1:Number, param2:Number, param3:Number, param4:Number = 0.005) : Number
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = (param2 - param1) * param3;
         if(param1 < -1.5707963267948966 && param2 > 3.141592653589793 / 2)
         {
            _loc5_ = 3.141592653589793 - param2;
            _loc5_ = _loc5_ + Math.abs(3.141592653589793 + param1);
            _loc6_ = _loc5_ * param3 * -1;
            _loc6_ = _loc6_ + param1;
            if(_loc6_ < -3.141592653589793)
            {
               _loc6_ = getZAngle(_loc6_);
            }
         }
         else if(param2 < -1.5707963267948966 && param1 > 3.141592653589793 / 2)
         {
            _loc5_ = 3.141592653589793 - param1;
            _loc5_ = _loc5_ + Math.abs(3.141592653589793 + param2);
            _loc6_ = _loc5_ * param3 * 1;
            _loc6_ = _loc6_ + param1;
            if(_loc6_ > 3.141592653589793)
            {
               _loc6_ = -3.141592653589793 - (_loc6_ - 3.141592653589793);
            }
         }
         else
         {
            _loc6_ += param1;
         }
         if(param3 == 1)
         {
            _loc6_ = param2;
         }
         if(Math.abs(param2 - param1) <= param4)
         {
            _loc6_ = param2;
         }
         return _loc6_;
      }
      
      public static function getZAngle(param1:Number) : Number
      {
         if(param1 < 0)
         {
            param1 = 2 * 3.141592653589793 + param1;
         }
         return param1;
      }
      
      public static function triangleContain(param1:Vector2D, param2:Vector2D, param3:Vector2D, param4:Vector2D) : Boolean
      {
         var _loc11_:Vector2D = param2.subtract(param1);
         var _loc12_:Vector2D = param3.subtract(param2);
         var _loc6_:Vector2D = param1.subtract(param3);
         var _loc8_:Vector2D = param4.subtract(param1);
         var _loc5_:Number = _loc11_.crossProd(_loc8_);
         var _loc10_:Number = _loc12_.crossProd(param4.subtract(param2));
         var _loc9_:Number = _loc6_.crossProd(param4.subtract(param3));
         return _loc5_ > 0 && _loc10_ > 0 && _loc9_ > 0;
      }
      
      public static function drawTriangleByAngle(param1:Vector2D, param2:Number, param3:int, param4:int) : Vector.<Vector2D>
      {
         var _loc5_:Number = NaN;
         var _loc8_:Number = NaN;
         _loc5_ = Math.sin(param2) * param3;
         _loc8_ = Math.cos(param2) * param3;
         var _loc6_:Vector2D = Vector2D.weak(param3,0).add(param1);
         var _loc7_:Vector2D = Vector2D.weak(param3,-_loc5_).add(param1);
         if(param4 == 2)
         {
            _loc5_ = Math.tan(param2 / 2) * param3;
            _loc6_ = Vector2D.weak(param3,_loc5_).add(param1);
            _loc7_ = Vector2D.weak(param3,-_loc5_).add(param1);
         }
         return new <Vector2D>[Vector2D.weak(0,0).add(param1),_loc7_,_loc6_];
      }
      
      public static function round(param1:Number) : Number
      {
         return Math.round(param1);
      }
      
      public static function getXieBianByAngle(param1:Number, param2:Number) : Number
      {
         return param2 / Math.cos(param1);
      }
      
      public static function betweenDistance(param1:Number, param2:Number, param3:Number = 0.001) : Boolean
      {
         if(Math.abs(param1 - param2) > param3)
         {
            return false;
         }
         return true;
      }
      
      public static function between(param1:Number, param2:Number) : Number
      {
         return param1 + Math.random() * (param2 - param1);
      }
      
      public static function BetweenAngeMaxAMin(param1:Number, param2:Number) : int
      {
         if(param2 < 0)
         {
            if(param1 < 0)
            {
               if(param1 < param2)
               {
                  return -1;
               }
               if(param1 > param2)
               {
                  return 1;
               }
            }
            else if(param1 > 0)
            {
               return 0;
            }
         }
         else if(param2 > 0)
         {
            if(param1 < 0)
            {
               return 0;
            }
            if(param1 > 0)
            {
               if(param1 < param2)
               {
                  return -1;
               }
               if(param1 > param2)
               {
                  return 1;
               }
            }
         }
         return 0;
      }
      
      public static function fromStringToRectange(param1:String, param2:String = ";") : Rectangle
      {
         var _loc3_:Array = param1.split(param2);
         if(_loc3_.length < 4)
         {
            throw new NullError();
         }
         return new Rectangle(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3]);
      }
      
      public static function getRandom(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(isNaN(param1))
         {
            return Math.random();
         }
         _loc3_ = param1;
         _loc2_ = (_loc3_ * 29 + 37) % 1000;
         param1 = _loc2_;
         RandSeed = _loc2_;
         return _loc2_ / 1000;
      }
   }
}

