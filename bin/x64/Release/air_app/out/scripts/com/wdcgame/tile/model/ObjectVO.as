package com.wdcgame.tile.model
{
   import com.wdcgame.utils.StringUtil;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class ObjectVO extends VoBasic
   {
      
      public var polygonPoints:Vector.<Vector2D>;
      
      public var name:String;
      
      public var type:String;
      
      public var x:int;
      
      public var y:int;
      
      public var width:int;
      
      public var height:int;
      
      public var rotation:Number = 0;
      
      public var properties:Dictionary;
      
      public var ellipse:Boolean;
      
      public var polygon:Boolean;
      
      public var createAtInit:Boolean;
      
      public var layer:String;
      
      public function ObjectVO()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Vector2D = null;
         super.buildFormXMLAttr(param1);
         properties = new Dictionary();
         for each(var _loc8_:XML in param1.properties.property)
         {
            properties[String(_loc8_.@name)] = String(_loc8_.@value);
            _loc7_ = _loc8_.@type;
            if(StringUtil.trim(_loc7_) != "")
            {
               if(_loc7_ == "float")
               {
                  properties[String(_loc8_.@name)] = Number(_loc8_.@value);
               }
               else if(_loc7_ == "int")
               {
                  properties[String(_loc8_.@name)] = int(_loc8_.@value);
               }
               else if(_loc7_ == "bool")
               {
                  properties[String(_loc8_.@name)] = false;
                  if(_loc8_.@value == "true")
                  {
                     properties[String(_loc8_.@name)] = true;
                  }
               }
            }
            if(_loc8_.@type != "")
            {
            }
         }
         ellipse = param1.hasOwnProperty("ellipse");
         polygon = param1.hasOwnProperty("polygon");
         if(polygon)
         {
            _loc4_ = param1.polygon.@points;
            _loc5_ = _loc4_.split(" ");
            this.polygonPoints = new Vector.<Vector2D>();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc3_ = _loc5_[_loc6_].split(",");
               _loc2_ = new Vector2D(_loc3_[0],_loc3_[1]);
               polygonPoints.push(_loc2_);
               _loc6_++;
            }
         }
         if(this.properties.hasOwnProperty("createAtInit"))
         {
            this.createAtInit = this.properties.createAtInit;
         }
         else
         {
            this.createAtInit = true;
         }
         this.layer = this.properties["layer"];
      }
      
      public function getBodyRec() : Rectangle
      {
         return new Rectangle(x + width / 2,this.y + height / 2,this.width,this.height);
      }
      
      public function getCenter() : Vector2D
      {
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:int = 0;
         var _loc1_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc5_:Number = NaN;
         if(polygon)
         {
            _loc6_ = 99999;
            _loc3_ = -99999;
            _loc7_ = 99999;
            _loc4_ = -99999;
            _loc8_ = 0;
            while(_loc8_ < polygonPoints.length)
            {
               _loc1_ = polygonPoints[_loc8_];
               if(_loc1_.x < _loc6_)
               {
                  _loc6_ = _loc1_.x;
               }
               if(_loc1_.x > _loc3_)
               {
                  _loc3_ = _loc1_.x;
               }
               if(_loc1_.y < _loc7_)
               {
                  _loc7_ = _loc1_.y;
               }
               if(_loc1_.y > _loc4_)
               {
                  _loc4_ = _loc1_.y;
               }
               _loc8_++;
            }
            _loc2_ = _loc3_ - _loc6_;
            _loc5_ = _loc4_ - _loc7_;
         }
         return new Vector2D(x + width / 2,this.y + height / 2);
      }
   }
}

