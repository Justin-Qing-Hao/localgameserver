package com.wdcgame.engine.ai.nodes
{
   public class GetSkill3CDConNode extends GetSkillCDConNode
   {
      
      public function GetSkill3CDConNode()
      {
         super();
      }
      
      override protected function getActionState() : String
      {
         return "skill3";
      }
   }
}

