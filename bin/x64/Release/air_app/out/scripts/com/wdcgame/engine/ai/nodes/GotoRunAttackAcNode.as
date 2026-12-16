package com.wdcgame.engine.ai.nodes
{
   public class GotoRunAttackAcNode extends GotoSkill1AcNode
   {
      
      public function GotoRunAttackAcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "runAttack";
      }
   }
}

