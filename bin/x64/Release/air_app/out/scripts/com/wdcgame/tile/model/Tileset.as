package com.wdcgame.tile.model
{
   import com.wdcgame.utils.VoBasic;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class Tileset extends VoBasic
   {
      
      public var firstgid:int;
      
      public var name:String;
      
      public var tilewidth:Number;
      
      public var tileheight:Number;
      
      public var image:String;
      
      public var imageWidth:Number;
      
      public var imageHeight:Number;
      
      public var spacing:int;
      
      public var margin:int;
      
      public var tileoffsetX:int;
      
      public var tileoffsetY:int;
      
      public var path:String;
      
      public var tiles:Vector.<TileVO>;
      
      public var bitmapData:BitmapData;
      
      public var tileBiitmapDatas:Dictionary;
      
      public function Tileset()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc2_:TileVO = null;
         super.buildFormXMLAttr(param1);
         image = param1.image.@source;
         imageWidth = Number(param1.image.@width);
         imageHeight = Number(param1.image.@height);
         tileoffsetX = param1.tileoffset.@x;
         tileoffsetY = param1.tileoffset.@y;
         tiles = new Vector.<TileVO>();
         for each(var _loc3_:XML in param1.tile)
         {
            _loc2_ = new TileVO();
            _loc2_.buildFormXML(_loc3_);
            tiles.push(_loc2_);
         }
      }
      
      public function getBitmapData(param1:int) : BitmapData
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:BitmapData = null;
         var _loc2_:Rectangle = null;
         var _loc4_:ByteArray = null;
         if(!tileBiitmapDatas)
         {
            tileBiitmapDatas = new Dictionary();
            _loc3_ = firstgid;
            _loc7_ = 0;
            while(_loc7_ < imageHeight / tileheight)
            {
               _loc5_ = 0;
               while(_loc5_ < imageWidth / tilewidth)
               {
                  _loc6_ = new BitmapData(tilewidth,tileheight,true,0);
                  _loc2_ = new Rectangle(_loc5_ * tilewidth,_loc7_ * tileheight,tilewidth,tileheight);
                  if(_loc2_.x + _loc2_.width > imageWidth)
                  {
                     _loc2_.width = imageWidth - _loc2_.x;
                  }
                  if(_loc2_.y + _loc2_.height > imageHeight)
                  {
                     _loc2_.height = imageHeight - _loc2_.y;
                  }
                  _loc4_ = bitmapData.getPixels(_loc2_);
                  _loc4_.position = 0;
                  _loc6_.setPixels(new Rectangle(0,0,_loc2_.width,_loc2_.height),_loc4_);
                  tileBiitmapDatas[_loc3_] = _loc6_;
                  _loc3_++;
                  _loc5_++;
               }
               _loc7_++;
            }
         }
         return tileBiitmapDatas[param1];
      }
      
      public function getXY(param1:int) : Point
      {
         var _loc11_:Point = null;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = firstgid;
         var _loc6_:int = imageHeight / tileheight;
         var _loc5_:int = imageWidth / tilewidth;
         var _loc2_:Array = [];
         var _loc9_:int = firstgid;
         _loc10_ = 0;
         while(_loc10_ < _loc6_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc11_ = new Point();
               _loc11_.x = _loc8_;
               _loc11_.y = _loc10_;
               _loc2_[_loc9_] = _loc11_;
               _loc9_++;
               _loc8_++;
            }
            _loc10_++;
         }
         var _loc3_:int = int(_loc2_[param1].x);
         var _loc4_:int = int(_loc2_[param1].y);
         return new Point(_loc3_ * tilewidth,_loc4_ * tileheight);
      }
      
      public function contain(param1:int) : Boolean
      {
         var _loc2_:int = imageHeight / tileheight * (imageWidth / tilewidth) + firstgid;
         if(param1 < _loc2_ && param1 >= firstgid)
         {
            return true;
         }
         return false;
      }
      
      public function getTileById(param1:int) : TileVO
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < tiles.length)
         {
            if(tiles[_loc2_].id == param1)
            {
               return tiles[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

