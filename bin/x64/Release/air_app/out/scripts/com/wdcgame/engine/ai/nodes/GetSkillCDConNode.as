package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.ai.vo.BehaviorConfigVO;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class GetSkillCDConNode extends ConditionNode
   {
      
      private var _cd:Number;
      
      private var _totalTime:Number;
      
      public function GetSkillCDConNode()
      {
         super();
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
      }
      
      override public function set data(param1:BehaviorConfigVO) : void
      {
         super.data = param1;
         _totalTime = data.value[0];
         _cd = 0;
      }
      
      override public function checkCondition() : Boolean
      {
         return input.getSkillCurrentCd(getActionState()) <= 0;
      }
      
      protected function getActionState() : String
      {
         return null;
      }
   }
}

