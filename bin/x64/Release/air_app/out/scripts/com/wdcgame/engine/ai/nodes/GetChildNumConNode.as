package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.ai.vo.BehaviorConfigVO;
   
   public class GetChildNumConNode extends ConditionNode
   {
      
      public function GetChildNumConNode()
      {
         super();
      }
      
      override public function set data(param1:BehaviorConfigVO) : void
      {
         super.data = param1;
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:int = input.GetChildNum();
         return _loc2_ >= data.value[0] && _loc2_ <= data.value[1];
      }
   }
}

