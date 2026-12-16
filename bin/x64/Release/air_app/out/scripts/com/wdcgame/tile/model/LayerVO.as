package com.wdcgame.tile.model
{
   import com.wdcgame.utils.StringUtil;
   import com.wdcgame.utils.VoBasic;
   import flash.utils.Dictionary;
   
   public class LayerVO extends VoBasic
   {
      
      public var name:String;
      
      public var width:int;
      
      public var height:int;
      
      public var offsetx:int;
      
      public var offsety:int;
      
      public var type:String;
      
      public var properties:Object;
      
      public var visible:Boolean;
      
      public var opacity:Number;
      
      public var tileWidth:Number;
      
      public var tileHeight:Number;
      
      public var zSort:int;
      
      public function LayerVO()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc4_:String = null;
         super.buildFormXMLAttr(param1);
         properties = new Dictionary();
         for each(var _loc3_:XML in param1.properties.property)
         {
            properties[String(_loc3_.@name)] = String(_loc3_.@value);
            _loc4_ = _loc3_.@type;
            if(StringUtil.trim(_loc4_) != "")
            {
               if(_loc4_ == "float")
               {
                  properties[String(_loc3_.@name)] = Number(_loc3_.@value);
               }
               else if(_loc4_ == "int")
               {
                  properties[String(_loc3_.@name)] = int(_loc3_.@value);
               }
               else if(_loc4_ == "bool")
               {
                  properties[String(_loc3_.@name)] = false;
                  if(_loc3_.@value == "true")
                  {
                     properties[String(_loc3_.@name)] = true;
                  }
               }
            }
         }
         name = param1.@name;
         width = param1.@width;
         height = param1.@height;
         if(param1.attribute("visible"))
         {
            visible = param1.@visible != "0";
         }
         var _loc2_:String = param1.@opacity;
         _loc2_ = StringUtil.trim(_loc2_);
         opacity = _loc2_ == "" ? 1 : Number(_loc2_);
      }
      
      public function Destroy() : void
      {
      }
   }
}

