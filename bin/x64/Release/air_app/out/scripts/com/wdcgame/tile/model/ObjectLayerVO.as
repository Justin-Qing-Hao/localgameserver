package com.wdcgame.tile.model
{
   public class ObjectLayerVO extends LayerVO
   {
      
      public var objects:Vector.<ObjectVO>;
      
      public function ObjectLayerVO()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc3_:ObjectVO = null;
         super.buildFormXMLAttr(param1);
         objects = new Vector.<ObjectVO>();
         for each(var _loc2_:XML in param1.object)
         {
            _loc3_ = new ObjectVO();
            _loc3_.buildFormXMLAttr(_loc2_);
            objects.push(_loc3_);
         }
      }
   }
}

