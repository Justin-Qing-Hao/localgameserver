package com.wdcgame.engine.ai.nodes
{
   public class GetSkill4CDConNode extends GetSkillCDConNode
   {
      
      public function GetSkill4CDConNode()
      {
         super();
      }
      
      override protected function getActionState() : String
      {
         return "skill4";
      }
   }
}

