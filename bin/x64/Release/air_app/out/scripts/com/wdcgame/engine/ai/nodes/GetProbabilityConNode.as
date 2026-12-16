package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.core.GameFrame;
   
   public class GetProbabilityConNode extends ConditionNode
   {
      
      public function GetProbabilityConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Number = GameFrame.battleModelManager.getRandom("getProbability");
         if(_loc2_ <= data.value[0])
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
   }
}

