package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetIsTransformingConNode extends ConditionNode
   {
      
      public function GetIsTransformingConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return input.GetIsTransforming();
      }
   }
}

