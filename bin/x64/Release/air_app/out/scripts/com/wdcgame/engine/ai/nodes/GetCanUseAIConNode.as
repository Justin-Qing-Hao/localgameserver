package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetCanUseAIConNode extends ConditionNode
   {
      
      public function GetCanUseAIConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return input.CanAI;
      }
   }
}

