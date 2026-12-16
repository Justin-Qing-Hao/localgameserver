package com.wdcgame.engine.ai.nodes
{
   public class GetNoInAttack3RangeConNode extends GetInAttack3RangeConNode
   {
      
      public function GetNoInAttack3RangeConNode()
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

