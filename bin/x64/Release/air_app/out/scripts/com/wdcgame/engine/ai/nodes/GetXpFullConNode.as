package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetXpFullConNode extends ConditionNode
   {
      
      public function GetXpFullConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetXpFull();
         AIDebug.Log("GetXpFullConNode",_loc1_);
         return _loc1_;
      }
   }
}

