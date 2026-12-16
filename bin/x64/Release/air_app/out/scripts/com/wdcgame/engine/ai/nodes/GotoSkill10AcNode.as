package com.wdcgame.engine.ai.nodes
{
   public class GotoSkill10AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkill10AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         _ac = "skill10";
      }
   }
}

