package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill11RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill11RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill11";
      }
   }
}

