package com.wdcgame.engine.ai.nodes
{
   public class GotoAttack1AcNode extends GotoSkill1AcNode
   {
      
      public function GotoAttack1AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "attack1";
      }
   }
}

