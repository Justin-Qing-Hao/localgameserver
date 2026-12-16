package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill4RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill4RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill4";
      }
   }
}

