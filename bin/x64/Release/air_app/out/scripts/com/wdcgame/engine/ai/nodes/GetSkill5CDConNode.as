package com.wdcgame.engine.ai.nodes
{
   public class GetSkill5CDConNode extends GetSkillCDConNode
   {
      
      public function GetSkill5CDConNode()
      {
         super();
      }
      
      override protected function getActionState() : String
      {
         return "skill5";
      }
   }
}

