package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetNoAttackingConNode extends ConditionNode
   {
      
      public function GetNoAttackingConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetIsInAttackIng() == false;
         AIDebug.Log("GetNoAttackingConNode=" + _loc1_,input.GetCurrentActionState());
         return _loc1_;
      }
   }
}

