package com.wdcgame.engine.ai.nodes
{
   public class GetNoInAttack2RangeConNode extends GetInAttack2RangeConNode
   {
      
      public function GetNoInAttack2RangeConNode()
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

