package com.wdcgame.engine.ai.nodes
{
   public class GetHasSkill5ConNode extends GetHasSkill
   {
      
      public function GetHasSkill5ConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill5";
      }
   }
}

