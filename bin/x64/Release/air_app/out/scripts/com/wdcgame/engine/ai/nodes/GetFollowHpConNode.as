package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class GetFollowHpConNode extends ConditionNode
   {
      
      public function GetFollowHpConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc2_:IAIUnit = input.getFollowEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.GetHpPer();
            if(_loc3_ > data.value[0] && _loc3_ <= data.value[1])
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
   }
}

