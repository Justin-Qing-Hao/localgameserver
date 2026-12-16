package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetInSeekRangeConNode extends ConditionNode
   {
      
      public function GetInSeekRangeConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = input.GetEnemyManOnView();
         AIDebug.Log(this.nodeName + "=" + _loc1_);
         return _loc1_;
      }
   }
}

