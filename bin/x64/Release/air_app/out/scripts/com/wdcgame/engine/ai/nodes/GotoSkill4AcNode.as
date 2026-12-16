package com.wdcgame.engine.ai.nodes
{
   public class GotoSkill4AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkill4AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "skill4";
      }
   }
}

