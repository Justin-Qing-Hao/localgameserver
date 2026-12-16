package com.wdcgame.engine.ai.nodes
{
   public class GotoSkill2AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkill2AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "skill2";
      }
   }
}

