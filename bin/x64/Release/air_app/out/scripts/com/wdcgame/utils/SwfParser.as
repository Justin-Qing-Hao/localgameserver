package com.wdcgame.utils
{
   import flash.display.Sprite;
   import flash.utils.ByteArray;
   
   public class SwfParser extends Sprite
   {
      
      private var _swfByteArray:ByteArray = new ByteArray();
      
      private var _swfSize:int;
      
      private var _frameRate:int;
      
      private var _frameTotal:int;
      
      private var _version:int;
      
      private var _classList:Array;
      
      private var url:String;
      
      public function SwfParser()
      {
         super();
      }
      
      public function SwfSymbolClassParser(param1:ByteArray, param2:String) : void
      {
         this.url = param2;
         var _loc3_:ByteArray = param1;
         var _loc4_:String = _loc3_.readUTFBytes(3);
         _version = _loc3_.readByte();
         var _loc5_:uint = _loc3_.readUnsignedInt();
         _loc3_.position = 8;
         _loc3_.readBytes(_swfByteArray);
         if(_loc4_ == "CWS")
         {
            _swfByteArray.uncompress();
         }
         _swfByteArray.endian = "littleEndian";
         _swfSize = _swfByteArray.readUnsignedByte() >> 3;
         _swfByteArray.position = Math.ceil(_swfSize * 4 / 8 + 5);
         _frameRate = _swfByteArray.readShort() / 256;
         _frameTotal = _swfByteArray.readShort();
      }
      
      public function getSymbolClassLink() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _swfByteArray.endian = "littleEndian";
         while(_swfByteArray.bytesAvailable)
         {
            _loc3_ = _swfByteArray.readShort();
            _loc2_ = _loc3_ >> 6;
            _loc1_ = _loc3_ & 0x3F;
            if(_loc1_ == 63)
            {
               _loc1_ = int(_swfByteArray.readUnsignedInt());
            }
            if(_loc2_ == 76)
            {
               _classList = [];
               try
               {
                  parseSymbolClass(_loc1_);
               }
               catch(error:Error)
               {
                  throw new Error("素材解析出错了=" + url);
               }
            }
            else
            {
               _swfByteArray.position += _loc1_;
            }
         }
         return _classList;
      }
      
      private function parseSymbolClass(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = _swfByteArray.readShort();
         while(_loc5_--)
         {
            _loc3_ = int(_swfByteArray.readUnsignedShort());
            _loc2_ = _swfByteArray.readByte();
            _loc4_ = "";
            while(_loc2_)
            {
               _loc4_ += String.fromCharCode(_loc2_);
               _loc2_ = _swfByteArray.readByte();
            }
            _classList.push(_loc4_);
         }
      }
      
      public function destroy() : void
      {
         _swfByteArray.clear();
         _swfByteArray = null;
      }
   }
}

