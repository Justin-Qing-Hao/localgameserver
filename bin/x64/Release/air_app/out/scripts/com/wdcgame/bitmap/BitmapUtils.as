package com.wdcgame.bitmap
{
   import com.wdcgame.engine.display.FrameData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapUtils
   {
      
      private static var Black:BitmapData = new BitmapData(2,2,false,0);
      
      public function BitmapUtils()
      {
         super();
      }
      
      public static function createBlackBitmap() : Bitmap
      {
         return new Bitmap(Black);
      }
      
      public static function buildRows(param1:BitmapData, param2:Rectangle) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc3_:Array = new Array(Math.ceil(param1.width / param2.width));
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            param2.x = _loc5_ * param2.width;
            _loc4_ = new BitmapData(param2.width,param2.height,true,0);
            _loc4_.copyPixels(param1,param2,new Point());
            _loc3_[_loc5_] = new Bitmap(_loc4_,"auto",true);
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function buildCols(param1:BitmapData, param2:Rectangle) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc3_:Array = new Array(Math.ceil(param1.height / param2.height));
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            param2.y = _loc5_ * param2.height;
            _loc4_ = new BitmapData(param2.width,param2.height,true,0);
            _loc4_.copyPixels(param1,param2,new Point());
            _loc3_[_loc5_] = _loc4_;
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function buildRowCol(param1:BitmapData, param2:int, param3:int, param4:Rectangle = null) : Array
      {
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:BitmapData = null;
         var _loc6_:Array = [];
         var _loc5_:Rectangle = new Rectangle();
         _loc5_.width = param1.width / param2;
         _loc5_.height = param1.height / param3;
         if(param4)
         {
            _loc5_ = param4;
         }
         _loc9_ = 0;
         while(_loc9_ < param3)
         {
            _loc5_.y = _loc9_ * _loc5_.height;
            _loc8_ = 0;
            while(_loc8_ < param2)
            {
               _loc5_.x = _loc8_ * _loc5_.width;
               _loc7_ = new BitmapData(_loc5_.width,_loc5_.height,true,0);
               _loc7_.copyPixels(param1,_loc5_,new Point());
               _loc6_.push(_loc7_);
               _loc8_++;
            }
            _loc9_++;
         }
         return _loc6_;
      }
      
      public static function drawMcToBitmapdatas(param1:MovieClip, param2:Boolean, param3:Boolean, param4:Number, param5:Number) : Array
      {
         var _loc17_:BitmapData = null;
         var _loc9_:Rectangle = null;
         var _loc14_:Matrix = null;
         var _loc16_:int = 0;
         var _loc6_:* = null;
         var _loc8_:int = 0;
         var _loc10_:Array = [];
         var _loc15_:int = param1.totalFrames;
         var _loc11_:Rectangle = new Rectangle();
         var _loc12_:Sprite = new Sprite();
         _loc12_.addChild(param1);
         param1.scaleX = param4;
         param1.scaleY = param5;
         var _loc7_:Vector.<Rectangle> = new Vector.<Rectangle>();
         _loc16_ = 0;
         while(_loc16_ < _loc15_)
         {
            param1.gotoAndStop(_loc16_ + 1);
            _loc9_ = _loc12_.getBounds(_loc12_);
            _loc9_.x = int(_loc9_.x);
            _loc9_.y = int(_loc9_.y);
            _loc9_.left = int(_loc9_.left);
            _loc9_.right = int(_loc9_.right);
            if(_loc16_ == 0)
            {
               _loc11_ = _loc9_.clone();
            }
            else
            {
               if(_loc9_.left < _loc11_.left)
               {
                  _loc11_.left = _loc9_.left;
               }
               if(_loc9_.right > _loc11_.right)
               {
                  _loc11_.right = _loc9_.right;
               }
               if(_loc9_.top < _loc11_.top)
               {
                  _loc11_.top = _loc9_.top;
               }
               if(_loc9_.bottom > _loc11_.bottom)
               {
                  _loc11_.bottom = _loc9_.bottom;
               }
            }
            _loc7_.push(_loc9_);
            _loc16_++;
         }
         var _loc13_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc15_)
         {
            param1.gotoAndStop(_loc8_ + 1);
            _loc9_ = _loc7_[_loc8_];
            if(param2 == false)
            {
               _loc11_ = _loc9_;
            }
            _loc13_.push(_loc11_);
            _loc14_ = new Matrix();
            _loc14_.tx = -_loc11_.left;
            _loc14_.ty = -_loc11_.top;
            if(_loc11_.width == 0)
            {
               _loc11_.width = 1;
            }
            if(_loc11_.height == 0)
            {
               _loc11_.height = 1;
            }
            _loc17_ = new BitmapData(_loc11_.width,_loc11_.height,true,0);
            _loc17_.draw(_loc12_,_loc14_,null,null,null,false);
            _loc10_.push(_loc17_);
            _loc8_++;
         }
         if(param3)
         {
            _loc10_ = clearSameKeyFrame(_loc10_);
         }
         return [_loc10_,_loc13_];
      }
      
      private static function clearSameKeyFrame(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc2_:BitmapData = null;
         var _loc5_:Object = null;
         var _loc3_:String = null;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc2_ = param1[_loc6_ + 1];
            if(_loc2_)
            {
               _loc5_ = _loc4_.compare(_loc2_);
               _loc3_ = typeof _loc5_;
               if(_loc3_ == "number" && _loc5_ == 0)
               {
                  _loc2_.dispose();
                  param1[_loc6_ + 1] = _loc4_;
               }
            }
            _loc6_++;
         }
         return param1;
      }
      
      public static function mattingPNG(param1:BitmapData) : BitmapData
      {
         var _loc2_:Rectangle = param1.getColorBoundsRect(4278190080,0,false);
         var _loc3_:BitmapData = new BitmapData(_loc2_.width,_loc2_.height);
         _loc3_.copyPixels(param1,_loc2_,new Point());
         param1.dispose();
         return _loc3_;
      }
      
      public static function drawMcByFrameDatas(param1:Vector.<FrameData>, param2:MovieClip) : void
      {
         var _loc7_:BitmapData = null;
         var _loc8_:int = 0;
         var _loc6_:FrameData = null;
         var _loc5_:Matrix = null;
         var _loc3_:Array = [];
         var _loc4_:Sprite = new Sprite();
         _loc4_.addChild(param2);
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc6_ = param1[_loc8_];
            if(!(!_loc6_.bounds || _loc6_.bounds.width == 0 && _loc6_.bounds.height == 0))
            {
               param2.gotoAndStop(_loc6_.frame);
               _loc5_ = new Matrix();
               _loc5_.tx = -_loc6_.bounds.left;
               _loc5_.ty = -_loc6_.bounds.top;
               _loc7_ = new BitmapData(_loc6_.bounds.width,_loc6_.bounds.height,true,0);
               _loc7_.draw(_loc4_,_loc5_,null,null,null,false);
               _loc3_.push(_loc7_);
               _loc6_.bd = _loc7_;
            }
            _loc8_++;
         }
      }
   }
}

