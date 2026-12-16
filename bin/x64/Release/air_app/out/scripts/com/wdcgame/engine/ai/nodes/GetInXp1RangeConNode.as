package com.wdcgame.engine.ai.nodes
{
   public class GetInXp1RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInXp1RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skillXp1";
      }
   }
}

