package com.wdcgame.engine.ai.nodes
{
   public class GetInSkill10RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill10RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill10";
      }
   }
}

