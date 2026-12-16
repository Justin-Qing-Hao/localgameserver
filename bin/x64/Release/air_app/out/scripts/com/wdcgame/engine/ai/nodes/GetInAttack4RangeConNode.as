package com.wdcgame.engine.ai.nodes
{
   public class GetInAttack4RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInAttack4RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "attack4";
      }
   }
}

