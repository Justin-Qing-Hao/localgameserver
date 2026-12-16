package com.wdcgame.engine.ai.nodes
{
   public class GotoAttack2AcNode extends GotoSkill1AcNode
   {
      
      public function GotoAttack2AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _ac = "attack2";
      }
   }
}

