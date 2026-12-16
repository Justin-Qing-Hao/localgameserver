package com.wdcgame.engine.ai.nodes
{
   public class GetHasSkill2ConNode extends GetHasSkill
   {
      
      public function GetHasSkill2ConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill2";
      }
   }
}

