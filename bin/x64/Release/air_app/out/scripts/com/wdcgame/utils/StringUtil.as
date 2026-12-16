package com.wdcgame.utils
{
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class StringUtil
   {
      
      public static const TAIL:String = "…";
      
      public function StringUtil()
      {
         super();
      }
      
      public static function getFirstA_ZChar(param1:String) : String
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc2_:Array = ["A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"];
         _loc4_ = param1.substr(_loc3_,_loc3_ + 1).toUpperCase();
         while(_loc2_.indexOf(_loc4_) == -1)
         {
            _loc4_ = param1.substr(_loc3_,_loc3_ + 1).toUpperCase();
            _loc3_++;
         }
         return _loc4_;
      }
      
      public static function toUpperCaseFirst(param1:String) : String
      {
         var _loc3_:String = param1.slice(0,1);
         var _loc2_:String = param1.slice(1);
         _loc3_ = _loc3_.toUpperCase();
         return _loc3_ + _loc2_;
      }
      
      public static function toLowerCaseFirst(param1:String) : String
      {
         var _loc3_:String = param1.slice(0,1);
         var _loc2_:String = param1.slice(1);
         _loc3_ = _loc3_.toLowerCase();
         return _loc3_ + _loc2_;
      }
      
      public static function UpperCaseFirstCharAndOtherLowerCase(param1:String) : String
      {
         var _loc2_:String = getFirstA_ZChar(param1);
         return _loc2_ + param1.substr(1,param1.length).toLowerCase();
      }
      
      public static function trim(param1:String) : String
      {
         return rtrim(ltrim(param1));
      }
      
      public static function ltrim(param1:String) : String
      {
         var _loc2_:RegExp = /^\s*/;
         return param1.replace(_loc2_,"");
      }
      
      public static function rtrim(param1:String) : String
      {
         var _loc2_:RegExp = /\s*$/;
         return param1.replace(_loc2_,"");
      }
      
      public static function isEmail(param1:String) : Boolean
      {
         if(param1)
         {
            return trim(param1).match(/\b[\w\.-]+@[\w\.-]+\.\w{2,4}\b/gi).length == 1 ? true : false;
         }
         return false;
      }
      
      public static function isMobileNO(param1:String) : Boolean
      {
         if(param1 && param1.length == 11)
         {
            return param1.match(/\d{11}/).length == 1 ? true : false;
         }
         return false;
      }
      
      public static function trip(param1:String, param2:int, param3:Boolean = true, param4:String = "…") : String
      {
         var _loc5_:String = null;
         if(param1.length > param2)
         {
            _loc5_ = param1.substr(0,param2);
            if(param3)
            {
               _loc5_ += param4;
            }
            return _loc5_;
         }
         return param1;
      }
      
      public static function clearEnterString(param1:String) : String
      {
         if(param1)
         {
            return param1.replace(/\s/g," ");
         }
         return "";
      }
      
      public static function replace(param1:String, param2:String, param3:String) : String
      {
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:String = new String();
         var _loc9_:Boolean = false;
         var _loc7_:Number = param1.length;
         var _loc4_:Number = param2.length;
         _loc8_ = 0;
         for(; _loc8_ < _loc7_; _loc8_++)
         {
            if(param1.charAt(_loc8_) == param2.charAt(0))
            {
               _loc9_ = true;
               _loc6_ = 0;
               while(_loc6_ < _loc4_)
               {
                  if(param1.charAt(_loc8_ + _loc6_) != param2.charAt(_loc6_))
                  {
                     _loc9_ = false;
                     break;
                  }
                  _loc6_++;
               }
               if(_loc9_)
               {
                  _loc5_ += param3;
                  _loc8_ += _loc4_ - 1;
                  continue;
               }
            }
            _loc5_ += param1.charAt(_loc8_);
         }
         return _loc5_;
      }
      
      public static function stringToMatrix(param1:String) : Array
      {
         var _loc3_:RegExp = /[(]([a-z0-9.=,-\s]*)[)]/g;
         var _loc4_:Object = _loc3_.exec(param1);
         var _loc2_:Array = [];
         _loc2_.push(buildMatrixString(_loc4_[1]));
         while(_loc4_)
         {
            _loc4_ = _loc3_.exec(param1);
            if(_loc4_)
            {
               _loc2_.push(buildMatrixString(_loc4_[1]));
            }
         }
         return _loc2_;
      }
      
      public static function stringToPoint(param1:String) : Point
      {
         var _loc2_:Array = param1.split(";");
         return new Point(_loc2_[0],_loc2_[1]);
      }
      
      private static function buildMatrixString(param1:String) : Matrix
      {
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc5_:Array = param1.split(",");
         var _loc6_:Matrix = new Matrix();
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc7_];
            _loc2_ = _loc4_.split("=");
            _loc3_ = _loc2_[0];
            _loc3_ = trim(_loc3_);
            _loc6_[_loc3_] = _loc2_[1];
            _loc7_++;
         }
         return _loc6_;
      }
      
      public static function replaceWords(param1:String = "", ... rest) : String
      {
         var _loc5_:* = undefined;
         var _loc3_:String = "{}";
         var _loc4_:RegExp = new RegExp(_loc3_);
         var _loc6_:int = 0;
         while(_loc4_.test(param1))
         {
            _loc5_ = _loc4_.exec(param1);
            param1 = param1.replace(_loc4_,rest[_loc6_]);
            _loc6_++;
         }
         return param1;
      }
      
      public static function isWhitespace(param1:String) : Boolean
      {
         return trim(param1).length == 0;
      }
   }
}

