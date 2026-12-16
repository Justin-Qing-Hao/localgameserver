package com.wdcgame.engine.ai.behaviors.node
{
   import com.wdcgame.engine.ai.behaviors.interfaceclass.IConditionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class ConditionNode extends BaseNode implements IConditionNode
   {
      
      public function ConditionNode()
      {
         super();
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
         var _loc2_:Boolean = checkCondition();
         returnResultToParent(_loc2_);
         onExecute(_loc2_);
      }
      
      protected function onExecute(param1:Boolean) : void
      {
      }
      
      override public function checkCondition() : Boolean
      {
         return super.checkCondition();
      }
   }
}

