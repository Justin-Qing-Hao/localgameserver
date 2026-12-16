package com.wdcgame.engine.ai.nodes
{
   public class GetNoInAttack4RangeConNode extends GetInAttack4RangeConNode
   {
      
      public function GetNoInAttack4RangeConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = super.checkCondition();
         return !_loc1_;
      }
   }
}

