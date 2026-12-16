package com.wdcgame.engine.ai.nodes
{
   public class GetInJumpAttackRangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInJumpAttackRangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "jumpAttack";
      }
   }
}

