package com.wdcgame.engine.ai.nodes
{
   public class GetInAttack3RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInAttack3RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "attack3";
      }
   }
}

