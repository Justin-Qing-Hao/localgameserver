package com.wdcgame.engine.ai.nodes
{
   public class GetAoyiSkillCDConNode extends GetSkillCDConNode
   {
      
      public function GetAoyiSkillCDConNode()
      {
         super();
      }
      
      override protected function getActionState() : String
      {
         return "aoyiSkill";
      }
   }
}

