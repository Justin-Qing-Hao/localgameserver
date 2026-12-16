package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetOnGroundConNode extends ConditionNode
   {
      
      public function GetOnGroundConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return input.GetOnGround;
      }
   }
}

