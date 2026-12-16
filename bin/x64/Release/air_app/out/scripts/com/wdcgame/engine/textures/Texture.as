package com.wdcgame.engine.textures
{
   import com.wdcgame.bitmap.BitmapUtils;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Texture
   {
      
      private static var _Empty:Texture;
      
      private static var _Empty16X16:Texture;
      
      public var frame:Rectangle;
      
      public var region:Rectangle;
      
      public var pivot:Point;
      
      private var _bd:BitmapData;
      
      public function Texture(param1:BitmapData)
      {
         super();
         _bd = param1;
      }
      
      public static function get Empty() : Texture
      {
         if(!_Empty)
         {
            _Empty = empty(1,1);
         }
         return _Empty;
      }
      
      public static function get Empty16X16() : Texture
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:BitmapData = null;
         var _loc2_:Texture = null;
         if(!_Empty16X16)
         {
            _loc1_ = _loc4_ = 16;
            _loc3_ = new BitmapData(_loc1_,_loc4_,true,0);
            _loc2_ = new Texture(_loc3_);
            _loc2_.frame = new Rectangle(0,0,_loc1_,_loc4_);
            _loc2_.pivot = new Point(_loc2_.frame.x,_loc2_.frame.y);
            _Empty16X16 = empty(_loc1_,_loc4_);
         }
         return _Empty16X16;
      }
      
      public static function drawMcToTextures(param1:MovieClip, param2:Boolean = true, param3:Number = 1, param4:Number = 1) : Vector.<Texture>
      {
         var _loc7_:Texture = null;
         var _loc9_:BitmapData = null;
         var _loc5_:Rectangle = null;
         var _loc10_:int = 0;
         var _loc6_:Vector.<Texture> = new Vector.<Texture>();
         var _loc8_:Array = BitmapUtils.drawMcToBitmapdatas(param1,param2,true,param3,param4);
         _loc10_ = 0;
         while(_loc10_ < _loc8_[0].length)
         {
            _loc9_ = _loc8_[0][_loc10_];
            _loc5_ = _loc8_[1][_loc10_];
            _loc7_ = new Texture(_loc9_);
            _loc7_.frame = _loc5_;
            _loc7_.pivot = new Point(_loc5_.x,_loc5_.y);
            _loc6_.push(_loc7_);
            _loc10_++;
         }
         return _loc6_;
      }
      
      public static function empty(param1:int, param2:int) : Texture
      {
         var _loc4_:BitmapData = new BitmapData(param1,param2,true,0);
         var _loc3_:Texture = new Texture(_loc4_);
         _loc3_.frame = new Rectangle(0,0,param1,param2);
         _loc3_.pivot = new Point(_loc3_.frame.x,_loc3_.frame.y);
         return _loc3_;
      }
      
      public function set bd(param1:BitmapData) : void
      {
         _bd = param1;
      }
      
      public function get bd() : BitmapData
      {
         return _bd;
      }
      
      public function dispose() : void
      {
         if(this.bd)
         {
            this.bd.dispose();
         }
         this._bd = null;
      }
   }
}

