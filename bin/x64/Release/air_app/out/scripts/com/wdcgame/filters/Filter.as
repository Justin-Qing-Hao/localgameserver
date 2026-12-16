package com.wdcgame.filters
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.BevelFilter;
   import flash.filters.BitmapFilter;
   import flash.filters.BlurFilter;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.ConvolutionFilter;
   import flash.filters.DisplacementMapFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Filter
   {
      
      private static var sourceBitmap:Bitmap;
      
      private static var returnBitmapData:BitmapData;
      
      private static var tempMovieClip:MovieClip;
      
      public static const grayFilter:ColorMatrixFilter = new ColorMatrixFilter([0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0,0,0,1,0]);
      
      public static const unwarMapItemFilter:ColorMatrixFilter = new ColorMatrixFilter([1.2799999713897705,0,0,0,-17.779998779296875,0,1.2799999713897705,0,0,-17.779998779296875,0,0,1.2799999713897705,0,-17.779998779296875,0,0,0,1,0]);
      
      public function Filter()
      {
         super();
      }
      
      public static function invert(param1:BitmapData) : BitmapData
      {
         sourceBitmap = new Bitmap(param1);
         tempMovieClip = new MovieClip();
         tempMovieClip.addChild(sourceBitmap);
         var _loc2_:Sprite = new Sprite();
         _loc2_.graphics.lineStyle(0,0,100);
         _loc2_.graphics.moveTo(0,0);
         _loc2_.graphics.beginFill(0);
         _loc2_.graphics.lineTo(sourceBitmap.width,0);
         _loc2_.graphics.lineTo(sourceBitmap.width,sourceBitmap.height);
         _loc2_.graphics.lineTo(0,sourceBitmap.height);
         _loc2_.graphics.lineTo(0,0);
         _loc2_.graphics.endFill();
         _loc2_.blendMode = "invert";
         tempMovieClip.addChild(_loc2_);
         returnBitmapData = new BitmapData(tempMovieClip.width,tempMovieClip.height,true,16777215);
         returnBitmapData.draw(tempMovieClip);
         tempMovieClip.removeChild(_loc2_);
         tempMovieClip.removeChild(sourceBitmap);
         _loc2_ = null;
         return returnBitmapData;
      }
      
      public static function grayBitmapdata(param1:BitmapData) : BitmapData
      {
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [getGrayFilter()];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function getGrayFilter() : ColorMatrixFilter
      {
         var _loc2_:Array = [0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0,0,0,1,0];
         return new ColorMatrixFilter(_loc2_);
      }
      
      public static function embossFilter(param1:BitmapData, param2:uint = 315) : BitmapData
      {
         var _loc7_:Number = param2 * 3.141592653589793 / 180;
         var _loc9_:Number = 0.7853981633974483;
         var _loc8_:Boolean = false;
         var _loc3_:Number = 16711680;
         var _loc11_:Number = 256;
         var _loc12_:Number = 128;
         var _loc14_:Boolean = false;
         var _loc4_:Array = [Math.cos(_loc7_ + _loc9_) * 256,Math.cos(_loc7_ + 2 * _loc9_) * 256,Math.cos(_loc7_ + 3 * _loc9_) * 256,Math.cos(_loc7_) * 256,0,Math.cos(_loc7_ + 4 * _loc9_) * 256,Math.cos(_loc7_ - _loc9_) * 256,Math.cos(_loc7_ - 2 * _loc9_) * 256,Math.cos(_loc7_ - 3 * _loc9_) * 256];
         var _loc10_:Number = 3;
         var _loc5_:Number = 3;
         var _loc13_:ConvolutionFilter = new ConvolutionFilter(_loc10_,_loc5_,_loc4_,_loc4_.length,_loc12_,_loc14_,_loc8_,_loc3_,_loc11_);
         var _loc6_:Array = [];
         _loc6_.push(_loc13_);
         _loc6_.push(getGrayFilter());
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = _loc6_;
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function blurFilter(param1:BitmapData, param2:Number = 5, param3:Number = 5) : BitmapData
      {
         var _loc4_:BlurFilter = new BlurFilter(param2,param3,3);
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc4_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function sharpenFilter(param1:BitmapData, param2:Number = 0.7) : BitmapData
      {
         var _loc3_:Array = [0,0,0,0,0,0,0,0,0];
         _loc3_[1] = _loc3_[3] = _loc3_[5] = _loc3_[7] = -param2;
         _loc3_[4] = 1 + param2 * 4;
         var _loc4_:ConvolutionFilter = new ConvolutionFilter(3,3,_loc3_);
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc4_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function raiseFilter(param1:BitmapData, param2:* = 5, param3:* = 45) : BitmapData
      {
         var _loc6_:Number = 13421772;
         var _loc8_:Number = 0.8;
         var _loc12_:Number = 8421504;
         var _loc10_:Number = 0.8;
         var _loc4_:Number = 5;
         var _loc5_:Number = 5;
         var _loc7_:Number = 5;
         var _loc13_:Number = 3;
         var _loc11_:String = "inner";
         var _loc9_:Boolean = false;
         var _loc14_:BevelFilter = new BevelFilter(param2,param3,_loc6_,_loc8_,_loc12_,_loc10_,_loc4_,_loc5_,_loc7_,_loc13_,_loc11_,_loc9_);
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc14_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function oldPictureFilter(param1:BitmapData) : BitmapData
      {
         var _loc3_:ColorMatrixFilter = getGrayFilter();
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc3_];
         param1 = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         param1.draw(sourceBitmap);
         var _loc2_:Array = [];
         _loc2_ = _loc2_.concat([0.94,0,0,0,0]);
         _loc2_ = _loc2_.concat([0,0.9,0,0,0]);
         _loc2_ = _loc2_.concat([0,0,0.8,0,0]);
         _loc2_ = _loc2_.concat([0,0,0,0.8,0]);
         _loc3_ = new ColorMatrixFilter(_loc2_);
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc3_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function noiseFilter(param1:BitmapData, param2:Number = 128) : BitmapData
      {
         var _loc6_:uint = 0;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         returnBitmapData = param1.clone();
         _loc8_ = 0;
         while(_loc8_ < param1.height)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.width)
            {
               _loc9_ = int(Math.random() * param2 * 2) - param2;
               _loc6_ = param1.getPixel(_loc7_,_loc8_);
               _loc5_ = (_loc6_ & 0xFF0000) >> 16;
               _loc3_ = (_loc6_ & 0xFF00) >> 8;
               _loc4_ = _loc6_ & 0xFF;
               _loc5_ = _loc5_ + _loc9_ < 0 ? 0 : (_loc5_ + _loc9_ > 255 ? 255 : _loc5_ + _loc9_);
               _loc3_ = _loc3_ + _loc9_ < 0 ? 0 : (_loc3_ + _loc9_ > 255 ? 255 : _loc3_ + _loc9_);
               _loc4_ = _loc4_ + _loc9_ < 0 ? 0 : (_loc4_ + _loc9_ > 255 ? 255 : _loc4_ + _loc9_);
               returnBitmapData.setPixel(_loc7_,_loc8_,_loc5_ * 65536 + _loc3_ * 256 + _loc4_);
               _loc7_++;
            }
            _loc8_++;
         }
         return returnBitmapData;
      }
      
      public static function sketchFilter(param1:BitmapData, param2:Number = 30) : BitmapData
      {
         var _loc4_:uint = 0;
         var _loc3_:uint = 0;
         var _loc5_:uint = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:ColorMatrixFilter = getGrayFilter();
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc7_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         _loc8_ = 0;
         while(_loc8_ < param1.height - 1)
         {
            _loc6_ = 0;
            while(_loc6_ < param1.width - 1)
            {
               _loc5_ = param1.getPixel(_loc6_,_loc8_);
               _loc4_ = uint((_loc5_ & 0xFF0000) >> 16);
               _loc5_ = param1.getPixel(_loc6_ + 1,_loc8_ + 1);
               _loc3_ = uint((_loc5_ & 0xFF0000) >> 16);
               if(Math.abs(_loc4_ - _loc3_) >= param2)
               {
                  returnBitmapData.setPixel(_loc6_,_loc8_,2236962);
               }
               else
               {
                  returnBitmapData.setPixel(_loc6_,_loc8_,16777215);
               }
               _loc6_++;
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < param1.height)
         {
            returnBitmapData.setPixel(param1.width - 1,_loc8_,16777215);
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < param1.width)
         {
            returnBitmapData.setPixel(_loc8_,param1.height - 1,16777215);
            _loc8_++;
         }
         return returnBitmapData;
      }
      
      public static function waterColorFilter(param1:BitmapData, param2:Number = 5, param3:Number = 5) : BitmapData
      {
         var _loc7_:Number = 1;
         var _loc8_:Number = 1;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:BitmapData = new BitmapData(param1.width,param1.height,true,16777215);
         _loc6_.perlinNoise(3,3,1,1,false,true,1,false);
         sourceBitmap = new Bitmap(param1);
         var _loc9_:DisplacementMapFilter = new DisplacementMapFilter(_loc6_,new Point(0,0),_loc7_,_loc8_,param2,param3,"color",_loc4_,_loc5_);
         sourceBitmap.filters = [_loc9_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function diffuseFilter(param1:BitmapData, param2:Number = 5, param3:Number = 5) : BitmapData
      {
         var _loc7_:Number = 1;
         var _loc8_:Number = 1;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:BitmapData = new BitmapData(param1.width,param1.height,true,16777215);
         _loc6_.noise(888888);
         sourceBitmap = new Bitmap(param1);
         var _loc9_:DisplacementMapFilter = new DisplacementMapFilter(_loc6_,new Point(0,0),_loc7_,_loc8_,param2,param3,"color",_loc4_,_loc5_);
         sourceBitmap.filters = [_loc9_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function spherizeFilter(param1:BitmapData) : BitmapData
      {
         var _loc14_:Number = NaN;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc9_:Number = NaN;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc16_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc3_:int = param1.width / 2;
         var _loc2_:int = param1.height / 2;
         var _loc11_:int = _loc3_ > _loc2_ ? _loc3_ : _loc2_;
         returnBitmapData = param1.clone();
         _loc10_ = 0;
         while(_loc10_ < param1.height - 1)
         {
            _loc8_ = 0;
            while(_loc8_ < param1.width - 1)
            {
               _loc7_ = _loc8_ - _loc3_;
               _loc6_ = _loc10_ - _loc2_;
               _loc9_ = Math.atan2(_loc6_,_loc7_);
               _loc14_ = (_loc7_ * _loc7_ + _loc6_ * _loc6_) / _loc11_;
               _loc16_ = int(_loc14_ * Math.cos(_loc9_)) + _loc3_;
               _loc15_ = int(_loc14_ * Math.sin(_loc9_)) + _loc2_;
               if(_loc16_ < 0)
               {
                  _loc16_ = 0;
               }
               if(_loc16_ >= param1.width)
               {
                  _loc16_ = param1.width - 1;
               }
               if(_loc15_ < 0)
               {
                  _loc15_ = 0;
               }
               if(_loc15_ >= param1.height)
               {
                  _loc15_ = param1.height - 1;
               }
               _loc12_ = param1.getPixel(_loc16_,_loc15_);
               _loc13_ = uint((_loc12_ & 0xFF0000) >> 16);
               _loc4_ = uint((_loc12_ & 0xFF00) >> 8);
               _loc5_ = uint(_loc12_ & 0xFF);
               returnBitmapData.setPixel(_loc8_,_loc10_,_loc13_ * 65536 + _loc4_ * 256 + _loc5_);
               _loc8_++;
            }
            _loc10_++;
         }
         return returnBitmapData;
      }
      
      public static function pinchFilter(param1:BitmapData, param2:Number = 16) : BitmapData
      {
         var _loc14_:Number = NaN;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc10_:Number = NaN;
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc16_:int = 0;
         var _loc15_:int = 0;
         var _loc4_:int = param1.width / 2;
         var _loc3_:int = param1.height / 2;
         returnBitmapData = param1.clone();
         _loc11_ = 0;
         while(_loc11_ < param1.height - 1)
         {
            _loc9_ = 0;
            while(_loc9_ < param1.width - 1)
            {
               _loc8_ = _loc9_ - _loc4_;
               _loc7_ = _loc11_ - _loc3_;
               _loc10_ = Math.atan2(_loc7_,_loc8_);
               _loc14_ = Math.sqrt(_loc8_ * _loc8_ + _loc7_ * _loc7_);
               _loc14_ = Math.sqrt(_loc14_) * param2;
               _loc16_ = int(_loc14_ * Math.cos(_loc10_)) + _loc4_;
               _loc15_ = int(_loc14_ * Math.sin(_loc10_)) + _loc3_;
               if(_loc16_ < 0)
               {
                  _loc16_ = 0;
               }
               if(_loc16_ >= param1.width)
               {
                  _loc16_ = param1.width - 1;
               }
               if(_loc15_ < 0)
               {
                  _loc15_ = 0;
               }
               if(_loc15_ >= param1.height)
               {
                  _loc15_ = param1.height - 1;
               }
               _loc12_ = param1.getPixel(_loc16_,_loc15_);
               _loc13_ = uint((_loc12_ & 0xFF0000) >> 16);
               _loc5_ = uint((_loc12_ & 0xFF00) >> 8);
               _loc6_ = uint(_loc12_ & 0xFF);
               returnBitmapData.setPixel(_loc9_,_loc11_,_loc13_ * 65536 + _loc5_ * 256 + _loc6_);
               _loc9_++;
            }
            _loc11_++;
         }
         return returnBitmapData;
      }
      
      public static function lightingFilter(param1:BitmapData, param2:Number = 128, param3:Number = 0.5, param4:Number = 0.5, param5:Number = 0) : BitmapData
      {
         var _loc14_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc13_:* = undefined;
         var _loc12_:int = undefined;
         var _loc11_:* = undefined;
         var _loc16_:* = undefined;
         var _loc17_:* = undefined;
         var _loc7_:int = param1.width * param3;
         var _loc6_:int = param1.height * param4;
         if(param5 == 0)
         {
            param5 = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
         }
         if(param5 == 0)
         {
            param5 = Math.sqrt(param1.width * param1.width / 4 + param1.height * param1.height / 4);
         }
         var _loc15_:int = param5;
         var _loc10_:Number = param5 * param5;
         returnBitmapData = param1.clone();
         _loc16_ = 0;
         while(_loc16_ < param1.height)
         {
            _loc17_ = 0;
            while(_loc17_ < param1.width)
            {
               _loc11_ = (_loc17_ - _loc7_) * (_loc17_ - _loc7_) + (_loc16_ - _loc6_) * (_loc16_ - _loc6_);
               if(_loc11_ < _loc10_)
               {
                  _loc14_ = param1.getPixel(_loc17_,_loc16_);
                  param5 = (_loc14_ & 0xFF0000) >> 16;
                  _loc8_ = (_loc14_ & 0xFF00) >> 8;
                  _loc9_ = _loc14_ & 0xFF;
                  _loc13_ = Math.sqrt(_loc11_);
                  _loc12_ = param2 * (_loc15_ - _loc13_) / _loc15_;
                  param5 = param5 + _loc12_ > 255 ? 255 : param5 + _loc12_;
                  _loc8_ = _loc8_ + _loc12_ > 255 ? 255 : _loc8_ + _loc12_;
                  _loc9_ = _loc9_ + _loc12_ > 255 ? 255 : _loc9_ + _loc12_;
                  returnBitmapData.setPixel(_loc17_,_loc16_,param5 * 65536 + _loc8_ * 256 + _loc9_);
               }
               _loc17_++;
            }
            _loc16_++;
         }
         return returnBitmapData;
      }
      
      public static function mosaicFilter(param1:BitmapData, param2:Number = 6) : *
      {
         var _loc8_:* = undefined;
         var _loc5_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc7_:int = undefined;
         var _loc13_:int = undefined;
         var _loc15_:int = undefined;
         var _loc14_:* = undefined;
         var _loc16_:* = undefined;
         var _loc17_:* = undefined;
         var _loc6_:* = undefined;
         var _loc9_:* = undefined;
         returnBitmapData = param1.clone();
         _loc16_ = 0;
         while(_loc16_ < param1.height)
         {
            _loc17_ = 0;
            while(_loc17_ < param1.width)
            {
               _loc14_ = 0;
               _loc8_ = 0;
               _loc5_ = 0;
               _loc10_ = 0;
               _loc6_ = 0;
               while(_loc6_ < param2)
               {
                  _loc9_ = 0;
                  while(_loc9_ < param2)
                  {
                     if(_loc17_ + _loc9_ < param1.width && _loc16_ + _loc6_ < param1.height)
                     {
                        _loc11_ = param1.getPixel(_loc17_ + _loc9_,_loc16_ + _loc6_);
                        _loc12_ = (_loc11_ & 0xFF0000) >> 16;
                        _loc3_ = (_loc11_ & 0xFF00) >> 8;
                        _loc4_ = _loc11_ & 0xFF;
                        _loc14_ += _loc12_;
                        _loc8_ += _loc3_;
                        _loc5_ += _loc4_;
                        _loc10_++;
                     }
                     _loc9_++;
                  }
                  _loc6_++;
               }
               _loc7_ = _loc14_ / _loc10_;
               _loc13_ = _loc8_ / _loc10_;
               _loc15_ = _loc5_ / _loc10_;
               _loc6_ = 0;
               while(_loc6_ < param2)
               {
                  _loc9_ = 0;
                  while(_loc9_ < param2)
                  {
                     if(_loc17_ + _loc9_ < param1.width && _loc16_ + _loc6_ < param1.height)
                     {
                        returnBitmapData.setPixel(_loc17_ + _loc9_,_loc16_ + _loc6_,_loc7_ * 65536 + _loc13_ * 256 + _loc15_);
                     }
                     _loc9_++;
                  }
                  _loc6_++;
               }
               _loc17_ += param2;
            }
            _loc16_ += param2;
         }
         return returnBitmapData;
      }
      
      public static function oilPaintingFilter(param1:BitmapData, param2:Number = 1, param3:Number = 32) : *
      {
         var _loc19_:* = undefined;
         var _loc23_:* = undefined;
         var _loc13_:* = undefined;
         var _loc16_:* = undefined;
         var _loc18_:* = undefined;
         var _loc22_:* = undefined;
         var _loc7_:BitmapData = null;
         var _loc24_:* = undefined;
         var _loc9_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc27_:* = undefined;
         var _loc28_:* = undefined;
         var _loc21_:* = undefined;
         var _loc20_:* = undefined;
         var _loc6_:int = undefined;
         var _loc5_:* = undefined;
         var _loc8_:* = undefined;
         var _loc15_:Number = param3 + 1;
         var _loc17_:Array = [];
         var _loc14_:Array = [];
         var _loc25_:Array = [];
         var _loc10_:Array = [];
         var _loc4_:Array = [];
         var _loc26_:ColorMatrixFilter = getGrayFilter();
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc26_];
         _loc7_ = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         _loc7_.draw(sourceBitmap);
         returnBitmapData = _loc7_.clone();
         _loc27_ = 0;
         while(_loc27_ < param1.height)
         {
            _loc12_ = _loc27_ - param2;
            _loc24_ = _loc27_ + param2 + 1;
            if(_loc12_ < 0)
            {
               _loc12_ = 0;
            }
            if(_loc24_ >= param1.height)
            {
               _loc24_ = param1.height - 1;
            }
            _loc28_ = 0;
            while(_loc28_ < param1.width)
            {
               _loc9_ = _loc28_ - param2;
               _loc11_ = _loc28_ + param2 + 1;
               if(_loc9_ < 0)
               {
                  _loc9_ = 0;
               }
               if(_loc11_ >= param1.width)
               {
                  _loc11_ = param1.width;
               }
               _loc21_ = 0;
               while(_loc21_ < _loc15_)
               {
                  _loc17_[_loc21_] = 0;
                  _loc14_[_loc21_] = 0;
                  _loc25_[_loc21_] = 0;
                  _loc10_[_loc21_] = 0;
                  _loc4_[_loc21_] = 0;
                  _loc21_++;
               }
               _loc20_ = _loc12_;
               while(_loc20_ < _loc24_)
               {
                  _loc21_ = _loc9_;
                  while(_loc21_ < _loc11_)
                  {
                     _loc22_ = _loc7_.getPixel(_loc21_,_loc20_);
                     _loc19_ = (_loc22_ & 0xFF0000) >> 16;
                     _loc22_ = param1.getPixel32(_loc21_,_loc20_);
                     _loc18_ = _loc22_ >> 24 & 0xFF;
                     _loc23_ = _loc22_ >> 16 & 0xFF;
                     _loc13_ = _loc22_ >> 8 & 0xFF;
                     _loc16_ = _loc22_ & 0xFF;
                     _loc6_ = param3 * _loc19_ / 255;
                     _loc17_[_loc6_]++;
                     _loc14_[_loc6_] += _loc23_;
                     _loc25_[_loc6_] += _loc13_;
                     _loc10_[_loc6_] += _loc16_;
                     _loc4_[_loc6_] += _loc18_;
                     _loc21_++;
                  }
                  _loc20_++;
               }
               _loc5_ = 0;
               _loc8_ = _loc17_[0];
               _loc21_ = 1;
               while(_loc21_ < _loc15_)
               {
                  if(_loc17_[_loc21_] > _loc8_)
                  {
                     _loc5_ = _loc21_;
                     _loc8_ = _loc17_[_loc21_];
                  }
                  _loc21_++;
               }
               _loc18_ = int(_loc4_[_loc5_] / _loc8_);
               _loc23_ = int(_loc14_[_loc5_] / _loc8_);
               _loc13_ = int(_loc25_[_loc5_] / _loc8_);
               _loc16_ = int(_loc10_[_loc5_] / _loc8_);
               returnBitmapData.setPixel32(_loc28_,_loc27_,_loc18_ * 16777216 + _loc23_ * 65536 + _loc13_ * 256 + _loc16_);
               _loc28_++;
            }
            _loc27_++;
         }
         return returnBitmapData;
      }
      
      public static function thresholdFilter(param1:BitmapData, param2:uint = 128) : *
      {
         var _loc6_:BitmapData = new BitmapData(param1.width,param1.height,true,4278190080);
         var _loc7_:Point = new Point(0,0);
         var _loc8_:Rectangle = new Rectangle(0,0,param1.width,param1.height);
         param2 = param2 < 0 ? 0 : (param2 > 255 ? 255 : param2);
         var _loc5_:uint = 4278189825 + param2 * 65535 + param2 * 255 + param2;
         var _loc4_:Number = 16777215;
         var _loc3_:Number = 4294967295;
         _loc6_.threshold(param1,_loc8_,_loc7_,">",_loc5_,_loc4_,_loc3_,false);
         return _loc6_;
      }
      
      public static function saturation(param1:BitmapData, param2:Number = 1, param3:Number = 1, param4:Number = 1) : *
      {
         var _loc5_:Array = [];
         _loc5_ = _loc5_.concat([param2,0,0,0,0]);
         _loc5_ = _loc5_.concat([0,param3,0,0,0]);
         _loc5_ = _loc5_.concat([0,0,param4,0,0]);
         _loc5_ = _loc5_.concat([0,0,0,1,0]);
         var _loc6_:BitmapFilter = new ColorMatrixFilter(_loc5_);
         sourceBitmap = new Bitmap(param1);
         sourceBitmap.filters = [_loc6_];
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(sourceBitmap);
         return returnBitmapData;
      }
      
      public static function colorTrans(param1:BitmapData, param2:Number = 0, param3:Number = 0, param4:Number = 0) : *
      {
         var _loc7_:ColorTransform = new ColorTransform();
         _loc7_.redOffset = param2;
         _loc7_.greenOffset = param3;
         _loc7_.blueOffset = param4;
         sourceBitmap = new Bitmap(param1);
         var _loc6_:* = new Sprite();
         _loc6_.addChild(sourceBitmap);
         var _loc5_:* = new Sprite();
         _loc5_.addChild(_loc6_);
         _loc6_.transform.colorTransform = _loc7_;
         returnBitmapData = new BitmapData(sourceBitmap.width,sourceBitmap.height,true,16777215);
         returnBitmapData.draw(_loc5_);
         _loc5_ = null;
         _loc6_ = null;
         sourceBitmap = null;
         return returnBitmapData;
      }
   }
}

