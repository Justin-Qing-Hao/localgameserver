package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill1RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill1RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill1";
      }
   }
}

