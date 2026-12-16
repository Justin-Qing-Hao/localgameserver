package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetPowerFullConNode extends ConditionNode
   {
      
      public function GetPowerFullConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = input.GetPowerFull();
         AIDebug.Log("GetPowerFullConNode",_loc1_);
         return _loc1_;
      }
   }
}

