package com.wdcgame.utils
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class VoBasic
   {
      
      public static var ClassDescribes:Dictionary = new Dictionary();
      
      protected var thisOb:Object;
      
      private var _className:String;
      
      public function VoBasic()
      {
         super();
         _className = getQualifiedClassName(this);
         if(ClassDescribes[_className])
         {
            thisOb = ClassDescribes[_className];
         }
         else
         {
            thisOb = DescribeClass.describe_flash(this);
            ClassDescribes[_className] = thisOb;
         }
      }
      
      public function updateFromObject(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            if(thisOb.hasOwnProperty(_loc2_))
            {
               buildField(_loc2_,param1[_loc2_]);
            }
         }
      }
      
      public function buildFromObject(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            if(thisOb.hasOwnProperty(_loc2_))
            {
               buildField(_loc2_,param1[_loc2_]);
            }
         }
      }
      
      public function buildFormXMLAttr(param1:XML) : void
      {
         for(var _loc2_:String in thisOb)
         {
            try
            {
               this[_loc2_] = param1.@[_loc2_];
            }
            catch(err:Error)
            {
            }
         }
      }
      
      public function buildFormXML(param1:XML) : void
      {
         var _loc3_:String = null;
         for(var _loc2_:String in thisOb)
         {
            _loc3_ = param1[_loc2_].text();
            buildField(_loc2_,_loc3_);
         }
      }
      
      protected function buildField(param1:String, param2:*) : void
      {
         var _loc10_:Array = null;
         var _loc6_:RegExp = null;
         var _loc5_:Array = null;
         var _loc9_:Boolean = false;
         var _loc11_:int = 0;
         var _loc8_:Point = null;
         var _loc3_:Vector3D = null;
         var _loc4_:ByteArray = null;
         if(param2 == null)
         {
            return;
         }
         if(typeof param2 == "string")
         {
            if(StringUtil.isWhitespace(param2))
            {
               _loc10_ = null;
            }
            else
            {
               _loc10_ = String(param2).split(";");
            }
         }
         else if(thisOb[param1] != "int")
         {
            _loc10_ = String(param2).split(",");
         }
         if(thisOb[param1] == "Array")
         {
            if(param2 == "")
            {
               this[param1] = null;
            }
            else
            {
               this[param1] = _loc10_;
            }
         }
         else if(thisOb[param1] == "int")
         {
            this[param1] = int(param2);
         }
         else if(thisOb[param1] == "Boolean")
         {
            if(param2 == "true" || Number(param2) > 0)
            {
               this[param1] = true;
            }
            else
            {
               this[param1] = false;
            }
         }
         else if(thisOb[param1] != "flash.utils::Dictionary")
         {
            if(String(thisOb[param1]).indexOf("__AS3__.vec::Vector.<") != -1)
            {
               _loc6_ = /<(.*)>/;
               _loc5_ = _loc6_.exec(String(thisOb[param1]));
               _loc9_ = false;
               if(_loc5_[1] == "int")
               {
                  this[param1] = new Vector.<int>();
                  _loc9_ = true;
               }
               else if(_loc5_[1] == "uint")
               {
                  this[param1] = new Vector.<uint>();
                  _loc9_ = true;
               }
               else if(_loc5_[1] == "String")
               {
                  this[param1] = new Vector.<String>();
                  _loc9_ = true;
               }
               else if(_loc5_[1] == "Number")
               {
                  this[param1] = new Vector.<Number>();
                  _loc9_ = true;
               }
               else if(_loc5_[1] == "flash.geom::Point")
               {
                  this[param1] = new Vector.<Point>();
                  _loc11_ = 0;
                  while(_loc11_ < _loc10_.length)
                  {
                     _loc8_ = new Point(_loc10_[_loc11_],_loc10_[_loc11_ + 1]);
                     this[param1].push(_loc8_);
                     _loc11_ += 2;
                  }
               }
               if(_loc9_)
               {
                  for each(var _loc7_ in _loc10_)
                  {
                     this[param1].push(_loc7_);
                  }
               }
            }
            else if(thisOb[param1] == "flash.geom::Point")
            {
               if(_loc10_)
               {
                  this[param1] = new Point(_loc10_[0],_loc10_[1]);
               }
            }
            else if(thisOb[param1] == "flash.geom::Rectangle")
            {
               if(_loc10_)
               {
                  this[param1] = new Rectangle(Number(_loc10_[0]),Number(_loc10_[1]),Number(_loc10_[2]),Number(_loc10_[3]));
               }
            }
            else if(thisOb[param1] == "flash.geom::Vector3D")
            {
               _loc10_ = param2.split(";");
               if(_loc10_.length > 0 && param2 != "")
               {
                  _loc3_ = new Vector3D();
                  _loc3_.x = _loc10_[0];
                  _loc3_.y = _loc10_[1];
                  _loc3_.z = _loc10_[2];
                  this[param1] = _loc3_;
               }
            }
            else if(thisOb[param1] == "Object")
            {
               _loc4_ = new ByteArray();
               _loc4_.writeObject(param2);
               _loc4_.position = 0;
               this[param1] = _loc4_.readObject();
               _loc4_.clear();
            }
            else
            {
               try
               {
                  this[param1] = param2;
               }
               catch(err:Error)
               {
                  this[param1] = null;
               }
            }
         }
      }
      
      public function buildFromCSV(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            buildField(param1[_loc3_],param2[_loc3_]);
            _loc3_++;
         }
      }
      
      public function cloneToObject() : Object
      {
         var _loc1_:Object = {};
         for(var _loc2_:String in thisOb)
         {
            _loc1_[_loc2_] = this[_loc2_];
         }
         return _loc1_;
      }
      
      public function toString() : String
      {
         var _loc1_:String = "{";
         for(var _loc2_:String in thisOb)
         {
            _loc1_ += "|" + _loc2_ + ":" + this[_loc2_];
         }
         return _loc1_ + "}";
      }
   }
}

