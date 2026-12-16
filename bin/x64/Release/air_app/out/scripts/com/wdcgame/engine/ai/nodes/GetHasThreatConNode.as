package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetHasThreatConNode extends ConditionNode
   {
      
      public function GetHasThreatConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetHatred() == true;
         AIDebug.Log(this.nodeName + "=" + _loc1_);
         return _loc1_;
      }
   }
}

