package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GotoNextWithHurtConNode extends ConditionNode
   {
      
      public function GotoNextWithHurtConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return input.GetLastHasAttacked();
      }
   }
}

