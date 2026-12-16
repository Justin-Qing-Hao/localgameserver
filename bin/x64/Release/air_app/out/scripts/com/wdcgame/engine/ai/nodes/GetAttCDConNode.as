package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.ai.vo.BehaviorConfigVO;
   import com.wdcgame.engine.core.GameFrame;
   
   public class GetAttCDConNode extends ConditionNode
   {
      
      private var _cd:Number;
      
      private var _totalTime:Number;
      
      public function GetAttCDConNode()
      {
         super();
      }
      
      public function set cd(param1:Number) : void
      {
         _cd = param1;
      }
      
      override public function set data(param1:BehaviorConfigVO) : void
      {
         super.data = param1;
         _totalTime = data.value[0];
         _cd = 0;
      }
      
      override public function enter() : void
      {
         super.enter();
      }
      
      override protected function onExecute(param1:Boolean) : void
      {
         super.onExecute(param1);
         if(param1)
         {
            _cd = GameFrame.time;
         }
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_cd == 0)
         {
            _loc1_ = true;
         }
         if(!_loc1_)
         {
            _loc1_ = GameFrame.time - _cd > _totalTime;
         }
         AIDebug.Log("冷却_" + _totalTime,_loc1_,GameFrame.time);
         return _loc1_;
      }
   }
}

