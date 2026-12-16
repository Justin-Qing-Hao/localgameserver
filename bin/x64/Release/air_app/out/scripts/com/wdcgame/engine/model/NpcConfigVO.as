package com.wdcgame.engine.model
{
   public class NpcConfigVO extends RoleConfigVO
   {
      
      public var type:int;
      
      public var visibleAfterTaskId:int;
      
      public var hideAfterTaskId:int;
      
      public var dungeonId:int;
      
      public function NpcConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
      }
      
      override public function getType() : String
      {
         return "role";
      }
      
      override public function getMoveType() : int
      {
         return 1;
      }
   }
}

