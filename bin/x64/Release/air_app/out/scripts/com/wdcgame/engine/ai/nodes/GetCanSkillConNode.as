package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetCanSkillConNode extends ConditionNode
   {
      
      public function GetCanSkillConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return input.CanSkill;
      }
   }
}

