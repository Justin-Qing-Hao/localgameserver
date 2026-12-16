package com.wdcgame.engine.ai.nodes
{
   public class GotoSkill5AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkill5AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "skill5";
      }
   }
}

