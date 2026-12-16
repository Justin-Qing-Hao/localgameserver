package com.wdcgame.engine.ai.nodes
{
   public class GotoSkillXp2AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkillXp2AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _ac = "skillXp2";
      }
      
      override protected function toAttack() : void
      {
         super.toAttack();
      }
   }
}

