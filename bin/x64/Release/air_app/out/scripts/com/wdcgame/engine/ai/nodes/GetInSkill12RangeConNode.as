package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill12RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill12RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill12";
      }
   }
}

