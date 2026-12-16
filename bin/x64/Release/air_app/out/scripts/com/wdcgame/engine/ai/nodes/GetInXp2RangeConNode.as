package com.wdcgame.engine.ai.nodes
{
   public class GetInXp2RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInXp2RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skillXp2";
      }
   }
}

