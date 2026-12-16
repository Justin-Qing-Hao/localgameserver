package com.wdcgame.engine.ai.nodes
{
   public class GetSkill1CDConNode extends GetSkillCDConNode
   {
      
      public function GetSkill1CDConNode()
      {
         super();
      }
      
      override protected function getActionState() : String
      {
         return "skill1";
      }
   }
}

