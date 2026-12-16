package com.wdcgame.engine.ai.nodes
{
   public class GetHasSkill3ConNode extends GetHasSkill
   {
      
      public function GetHasSkill3ConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill3";
      }
   }
}

