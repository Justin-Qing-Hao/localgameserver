package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill2RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill2RangeConNode()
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

