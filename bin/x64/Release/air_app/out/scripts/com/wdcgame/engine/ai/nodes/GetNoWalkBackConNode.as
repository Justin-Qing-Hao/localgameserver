package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetNoWalkBackConNode extends ConditionNode
   {
      
      public function GetNoWalkBackConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetNoWalkBack() == true;
         AIDebug.Log(this.nodeName + "=" + _loc1_);
         return _loc1_;
      }
   }
}

