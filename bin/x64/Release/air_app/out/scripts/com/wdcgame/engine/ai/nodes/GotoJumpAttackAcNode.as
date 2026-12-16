package com.wdcgame.engine.ai.nodes
{
   public class GotoJumpAttackAcNode extends GotoSkill1AcNode
   {
      
      public function GotoJumpAttackAcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "jumpAttack";
      }
   }
}

