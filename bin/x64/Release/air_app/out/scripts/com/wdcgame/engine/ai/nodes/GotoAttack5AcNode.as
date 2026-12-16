package com.wdcgame.engine.ai.nodes
{
   public class GotoAttack5AcNode extends GotoSkill1AcNode
   {
      
      public function GotoAttack5AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _ac = "attack5";
      }
   }
}

