package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill6RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill6RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill6";
      }
   }
}

