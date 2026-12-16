package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetCanSkillByYunXuanConNode extends ConditionNode
   {
      
      public function GetCanSkillByYunXuanConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return input.GetCanSkillByYunXuan;
      }
   }
}

