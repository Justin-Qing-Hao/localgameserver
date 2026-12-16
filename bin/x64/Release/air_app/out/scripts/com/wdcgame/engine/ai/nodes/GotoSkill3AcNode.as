package com.wdcgame.engine.ai.nodes
{
   public class GotoSkill3AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkill3AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "skill3";
      }
   }
}

