package com.wdcgame.utils
{
   import flash.display.DisplayObject;
   import flash.geom.ColorTransform;
   
   public class ColorUtils
   {
      
      public function ColorUtils()
      {
         super();
      }
      
      public static function hexToArgb(param1:Number) : Object
      {
         var _loc2_:Object = {};
         _loc2_.alpha = param1 >> 24 & 0xFF;
         _loc2_.red = param1 >> 16 & 0xFF;
         _loc2_.green = param1 >> 8 & 0xFF;
         _loc2_.blue = param1 & 0xFF;
         return _loc2_;
      }
      
      public static function argbToHex(param1:Number, param2:Number, param3:Number, param4:Number) : uint
      {
         return param1 << 24 | param2 << 16 | param3 << 8 | param4;
      }
      
      public static function FillColor(param1:DisplayObject, param2:uint, param3:Number = 0.6) : void
      {
         var _loc5_:ColorTransform = param1.transform.colorTransform;
         _loc5_.color = param2;
         _loc5_.redMultiplier = _loc5_.greenMultiplier = _loc5_.blueMultiplier = 1 - param3;
         var _loc4_:Object = hexToArgb(param2);
         _loc5_.redOffset = _loc4_.red * param3;
         _loc5_.greenOffset = _loc4_.green * param3;
         _loc5_.blueOffset = _loc4_.blue * param3;
         param1.transform.colorTransform = _loc5_;
      }
      
      public static function getColorTransform(param1:uint, param2:Number = 0.6) : ColorTransform
      {
         var _loc4_:ColorTransform = new ColorTransform();
         _loc4_.color = param1;
         _loc4_.redMultiplier = _loc4_.greenMultiplier = _loc4_.blueMultiplier = 1 - param2;
         var _loc3_:Object = hexToArgb(param1);
         _loc4_.redOffset = _loc3_.red * param2;
         _loc4_.greenOffset = _loc3_.green * param2;
         _loc4_.blueOffset = _loc3_.blue * param2;
         return _loc4_;
      }
      
      public static function changeColorto(param1:uint, param2:uint, param3:int) : Array
      {
         var _loc11_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:Array = [];
         var _loc9_:Object = hexToArgb(param1);
         var _loc10_:Object = hexToArgb(param2);
         var _loc7_:uint = param1;
         _loc5_.push(param1);
         _loc11_ = 1;
         while(_loc11_ < param3)
         {
            _loc6_ = _loc10_.red - _loc9_.red;
            _loc6_ = _loc6_ / param3;
            _loc6_ = _loc6_ * _loc11_;
            _loc6_ = _loc9_.red + _loc6_;
            _loc4_ = _loc10_.green - _loc9_.green;
            _loc4_ = _loc4_ / param3;
            _loc4_ = _loc4_ * _loc11_;
            _loc4_ = _loc9_.green + _loc4_;
            _loc8_ = _loc10_.blue - _loc9_.blue;
            _loc8_ = _loc8_ / param3;
            _loc8_ = _loc8_ * _loc11_;
            _loc8_ = _loc9_.blue + _loc8_;
            _loc7_ = argbToHex(1,_loc6_,_loc4_,_loc8_);
            _loc5_.push(_loc7_);
            _loc11_++;
         }
         _loc5_.push(param2);
         return _loc5_;
      }
   }
}

