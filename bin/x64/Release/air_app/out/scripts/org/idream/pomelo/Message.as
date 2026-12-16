package org.idream.pomelo
{
   import flash.utils.ByteArray;
   import org.idream.pomelo.interfaces.IMessage;
   
   public class Message implements IMessage
   {
      
      public static const MSG_FLAG_BYTES:int = 1;
      
      public static const MSG_ROUTE_CODE_BYTES:int = 2;
      
      public static const MSG_ID_MAX_BYTES:int = 5;
      
      public static const MSG_ROUTE_LEN_BYTES:int = 1;
      
      public static const MSG_ROUTE_CODE_MAX:int = 65535;
      
      public static const MSG_COMPRESS_ROUTE_MASK:int = 1;
      
      public static const MSG_COMPRESS_GZIP_MASK:int = 1;
      
      public static const MSG_COMPRESS_GZIP_ENCODE_MASK:int = 16;
      
      public static const MSG_TYPE_MASK:int = 7;
      
      public static const TYPE_REQUEST:int = 0;
      
      public static const TYPE_NOTIFY:int = 1;
      
      public static const TYPE_RESPONSE:int = 2;
      
      public static const TYPE_PUSH:int = 3;
      
      public function Message()
      {
         super();
      }
      
      public function encode(param1:uint, param2:String, param3:Object) : ByteArray
      {
         var _loc11_:int = 0;
         var _loc4_:ByteArray = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:Number = NaN;
         var _loc5_:ByteArray = new ByteArray();
         var _loc12_:int = param1 ? 0 : 1;
         var _loc6_:Boolean = Routedic.getID(param2) || param2;
         var _loc7_:ByteArray = Protobuf.encode(param2,param3);
         if(_loc7_ == null)
         {
            _loc7_ = Protocol.strencode(JSON.stringify(param3));
            _loc11_ = int(_loc7_.length);
            if(_loc11_ > 1024)
            {
               _loc4_ = new ByteArray();
               _loc7_.position = 0;
               _loc7_.readBytes(_loc4_);
               _loc4_.position = 0;
               _loc4_.compress("deflate");
               if(_loc11_ > _loc4_.length)
               {
                  _loc7_ = _loc4_;
                  _loc10_ = 16;
               }
               else
               {
                  _loc10_ = 0;
               }
            }
            else
            {
               _loc10_ = 0;
            }
            _loc7_.position = 0;
         }
         _loc5_.writeByte(_loc12_ << 1 | (_loc6_ is String ? 0 : 1) | _loc10_);
         if(param1)
         {
            do
            {
               _loc9_ = param1 % 128;
               _loc8_ = Math.floor(param1 / 128);
               if(_loc8_ != 0)
               {
                  _loc9_ += 128;
               }
               _loc5_.writeByte(_loc9_);
               param1 = _loc8_;
            }
            while(param1 != 0);
         }
         if(_loc6_)
         {
            if(_loc6_ is String)
            {
               _loc5_.writeByte(_loc6_.length & 0xFF);
               _loc5_.writeUTFBytes(_loc6_);
            }
            else
            {
               _loc5_.writeByte(_loc6_ >> 8 & 0xFF);
               _loc5_.writeByte(_loc6_ & 0xFF);
            }
         }
         if(_loc7_)
         {
            _loc5_.writeBytes(_loc7_);
         }
         return _loc5_;
      }
      
      public function decode(param1:ByteArray) : Object
      {
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:* = undefined;
         var _loc7_:int = 0;
         var _loc9_:ByteArray = null;
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc6_:int = _loc4_ & 1;
         var _loc11_:int = _loc4_ >> 1 & 7;
         var _loc2_:int = 0;
         if(_loc11_ === 0 || _loc11_ === 2)
         {
            _loc12_ = 0;
            do
            {
               _loc10_ = int(param1.readUnsignedByte());
               _loc2_ += (_loc10_ & 0x7F) * Math.pow(2,7 * _loc12_);
               _loc12_++;
            }
            while(_loc10_ >= 128);
         }
         if(_loc11_ === 0 || _loc11_ === 1 || _loc11_ === 3)
         {
            if(_loc6_)
            {
               _loc5_ = param1.readUnsignedShort();
            }
            else
            {
               _loc7_ = int(param1.readUnsignedByte());
               _loc5_ = _loc7_ ? param1.readUTFBytes(_loc7_) : "";
            }
         }
         else if(_loc11_ === 2)
         {
            _loc5_ = Pomelo.requests[_loc2_].route;
         }
         if(!_loc2_ && !(_loc5_ is String))
         {
            _loc5_ = Routedic.getName(_loc5_);
         }
         var _loc8_:int = _loc4_ >> 4 & 1;
         if(_loc8_ == true)
         {
            _loc9_ = new ByteArray();
            param1.readBytes(_loc9_);
            _loc9_.position = 0;
            _loc9_.uncompress("deflate");
            param1 = _loc9_;
         }
         var _loc3_:Object = Protobuf.decode(_loc5_,param1) || JSON.parse(Protocol.strdecode(param1));
         return {
            "id":_loc2_,
            "type":_loc11_,
            "route":_loc5_,
            "body":_loc3_
         };
      }
   }
}

