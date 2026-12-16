package com.wdcgame.engine.ai.nodes
{
   public class GetInAttack5RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInAttack5RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "attack5";
      }
   }
}

