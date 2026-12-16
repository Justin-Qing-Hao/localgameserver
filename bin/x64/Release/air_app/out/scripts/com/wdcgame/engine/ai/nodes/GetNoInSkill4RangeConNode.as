package com.wdcgame.engine.ai.nodes
{
   public class GetNoInSkill4RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetNoInSkill4RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "skill4";
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = super.checkCondition();
         return !_loc1_;
      }
   }
}

