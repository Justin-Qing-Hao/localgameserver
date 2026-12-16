package com.wdcgame.utils
{
   import flash.display.DisplayObject;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class TransFormUtils
   {
      
      public function TransFormUtils()
      {
         super();
      }
      
      public static function scale(param1:DisplayObject, param2:Number, param3:Number, param4:Point) : void
      {
         var _loc8_:Matrix = param1.transform.matrix;
         var _loc11_:Number = _loc8_.tx;
         var _loc10_:Number = _loc8_.ty;
         var _loc9_:Rectangle = param1.transform.pixelBounds;
         var _loc7_:Number = 1.4;
         var _loc6_:Number = 1.4;
         _loc8_.a = param2;
         _loc8_.d = param3;
         param1.transform.matrix = _loc8_;
         var _loc5_:Rectangle = param1.transform.pixelBounds;
         _loc8_.tx -= _loc5_.x + _loc5_.width * param4.x - (_loc9_.x + _loc9_.width * param4.x);
         _loc8_.ty -= _loc5_.y + _loc5_.height * param4.y - (_loc9_.y + _loc9_.height * param4.y);
         param1.transform.matrix = _loc8_;
      }
      
      public static function scaleLerp(param1:DisplayObject, param2:Number, param3:Number, param4:Point) : void
      {
         var _loc8_:Matrix = param1.transform.matrix;
         var _loc11_:Number = _loc8_.tx;
         var _loc10_:Number = _loc8_.ty;
         var _loc9_:Rectangle = param1.transform.pixelBounds;
         param2 = MathUtils.lerp(_loc8_.a,param2,0.2);
         param3 = MathUtils.lerp(_loc8_.d,param3,0.2);
         _loc8_.a = param2;
         _loc8_.d = param3;
         param1.transform.matrix = _loc8_;
         var _loc7_:Rectangle = param1.transform.pixelBounds;
         var _loc6_:Number = _loc8_.tx - (_loc7_.x + _loc7_.width * param4.x - (_loc9_.x + _loc9_.width * param4.x));
         var _loc5_:Number = _loc8_.ty - (_loc7_.y + _loc7_.height * param4.y - (_loc9_.y + _loc9_.height * param4.y));
         _loc8_.tx = _loc6_;
         _loc8_.ty = _loc5_;
         param1.transform.matrix = _loc8_;
      }
   }
}

