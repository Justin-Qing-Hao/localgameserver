package com.wdcgame.engine.ai.nodes
{
   public class GotoSkillXp1AcNode extends GotoSkill1AcNode
   {
      
      public function GotoSkillXp1AcNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _ac = "skillXp1";
      }
      
      override protected function toAttack() : void
      {
         super.toAttack();
      }
   }
}

