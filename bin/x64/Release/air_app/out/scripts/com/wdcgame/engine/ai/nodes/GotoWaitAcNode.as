package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.core.GameFrame;
   
   public class GotoWaitAcNode extends ActionNode
   {
      
      public function GotoWaitAcNode()
      {
         super();
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc1_:Number = this.data.value[0];
         if(this.data.value.length > 1)
         {
            _loc1_ = this.data.value[0] + (this.data.value[1] - this.data.value[0]) * GameFrame.battleModelManager.getRandom("GotoWaitAcNode");
         }
         if(_loc1_ == 0)
         {
            _loc1_ = 2147483647;
         }
         if(input.CanAI)
         {
            AIDebug.Log("GotoWaitAcNode time: " + _loc1_);
            input.GotoWait(_loc1_);
         }
      }
   }
}

