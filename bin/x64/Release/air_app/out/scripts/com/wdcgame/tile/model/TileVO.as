package com.wdcgame.tile.model
{
   import com.wdcgame.utils.VoBasic;
   import flash.utils.Dictionary;
   
   public class TileVO extends VoBasic
   {
      
      public var id:int;
      
      public var properties:Dictionary;
      
      public function TileVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         this.id = param1.@id;
         properties = new Dictionary();
         for each(var _loc2_:XML in param1.properties.property)
         {
            properties[String(_loc2_.@name)] = String(_loc2_.@value);
         }
      }
   }
}

