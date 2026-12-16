package com.wdcgame.engine.ai.nodes
{
   public class GetNoInAttack5RangeConNode extends GetInAttack5RangeConNode
   {
      
      public function GetNoInAttack5RangeConNode()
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

