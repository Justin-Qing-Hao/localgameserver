package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class GetInAttackRangeConNode extends ConditionNode
   {
      
      protected var _actionName:String;
      
      public function GetInAttackRangeConNode()
      {
         super();
         initActionName();
      }
      
      protected function initActionName() : void
      {
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Vector.<IAIUnit> = input.GetManInAttackRangeView(_actionName);
         if(_loc1_.length > 0)
         {
            _loc2_ = true;
         }
         AIDebug.Log("有人在攻击范围内=" + this.nodeName + "=" + _loc2_);
         return _loc2_;
      }
   }
}

