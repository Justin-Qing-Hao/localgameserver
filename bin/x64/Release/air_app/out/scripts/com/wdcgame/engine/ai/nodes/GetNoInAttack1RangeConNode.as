package com.wdcgame.engine.ai.nodes
{
   public class GetNoInAttack1RangeConNode extends GetInAttack1RangeConNode
   {
      
      public function GetNoInAttack1RangeConNode()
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

