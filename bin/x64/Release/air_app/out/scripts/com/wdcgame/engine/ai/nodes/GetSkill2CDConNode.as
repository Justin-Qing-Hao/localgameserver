package com.wdcgame.engine.ai.nodes
{
   public class GetSkill2CDConNode extends GetSkillCDConNode
   {
      
      public function GetSkill2CDConNode()
      {
         super();
      }
      
      override protected function getActionState() : String
      {
         return "skill2";
      }
   }
}

