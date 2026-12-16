package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill7RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill7RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill7";
      }
   }
}

