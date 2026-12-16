package com.wdcgame.engine.ai.nodes
{
   public class GetInRunAttackRangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInRunAttackRangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "runAttack";
      }
   }
}

