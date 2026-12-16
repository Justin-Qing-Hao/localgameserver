package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetNoWaitConNode extends ConditionNode
   {
      
      public function GetNoWaitConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetNoWaiting() == true;
         AIDebug.Log(this.nodeName + "=" + _loc1_);
         return _loc1_;
      }
   }
}

