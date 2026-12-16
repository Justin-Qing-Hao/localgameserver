package com.wdcgame.engine.ai.nodes
{
   public class GotoAttack4AcNode extends GotoSkill1AcNode
   {
      
      public function GotoAttack4AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _ac = "attack4";
      }
   }
}

