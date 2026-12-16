package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill3RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill3RangeConNode()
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

