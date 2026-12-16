package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill9RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill9RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill9";
      }
   }
}

