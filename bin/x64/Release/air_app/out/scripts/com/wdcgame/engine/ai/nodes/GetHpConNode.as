package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetHpConNode extends ConditionNode
   {
      
      public function GetHpConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Number = input.GetHpPer();
         if(_loc2_ > data.value[0] && _loc2_ <= data.value[1])
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
   }
}

