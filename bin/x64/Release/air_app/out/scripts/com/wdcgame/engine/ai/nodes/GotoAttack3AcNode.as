package com.wdcgame.engine.ai.nodes
{
   public class GotoAttack3AcNode extends GotoSkill1AcNode
   {
      
      public function GotoAttack3AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _ac = "attack3";
      }
   }
}

