package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill5RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill5RangeConNode()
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

