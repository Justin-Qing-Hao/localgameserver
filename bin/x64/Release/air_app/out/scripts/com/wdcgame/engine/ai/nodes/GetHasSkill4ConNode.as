package com.wdcgame.engine.ai.nodes
{
   public class GetHasSkill4ConNode extends GetHasSkill
   {
      
      public function GetHasSkill4ConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill4";
      }
   }
}

