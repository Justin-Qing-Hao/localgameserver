package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetNoEnemyOnViewConNode extends ConditionNode
   {
      
      public function GetNoEnemyOnViewConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetEnemyManOnView() == false;
         AIDebug.Log("没人在视野GetNoEnemyOnViewConNode=" + _loc1_);
         return _loc1_;
      }
   }
}

