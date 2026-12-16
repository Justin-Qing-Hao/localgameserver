package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetNoManOnViewConNode extends ConditionNode
   {
      
      public function GetNoManOnViewConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = this.input.GetManOnView() == false;
         AIDebug.Log(this.nodeName + "=" + _loc1_);
         return _loc1_;
      }
   }
}

