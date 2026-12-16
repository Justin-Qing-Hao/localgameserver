package com.wdcgame.engine.ai.nodes
{
   public class GetHasAoyiSkillConNode extends GetHasSkill
   {
      
      public function GetHasAoyiSkillConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "aoyiSkill";
      }
   }
}

