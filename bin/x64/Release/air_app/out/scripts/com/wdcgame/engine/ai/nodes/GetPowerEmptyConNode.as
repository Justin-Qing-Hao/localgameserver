package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetPowerEmptyConNode extends ConditionNode
   {
      
      public function GetPowerEmptyConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = input.GetPowerEmpty();
         AIDebug.Log("GetPowerEmptyConNode",_loc1_);
         return _loc1_;
      }
   }
}

