package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill8RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill8RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill8";
      }
   }
}

