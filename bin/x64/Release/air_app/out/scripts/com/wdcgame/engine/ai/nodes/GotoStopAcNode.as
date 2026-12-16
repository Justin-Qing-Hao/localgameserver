package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.core.GameFrame;
   
   public class GotoStopAcNode extends ActionNode
   {
      
      public function GotoStopAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc1_:Number = this.data.value[0];
         if(this.data.value.length > 1)
         {
            _loc1_ = this.data.value[0] + (this.data.value[1] - this.data.value[0]) * GameFrame.battleModelManager.getRandom("GotoStopAcNode");
         }
         AIDebug.Log("enter: " + _loc1_);
         input.GotoStop(_loc1_);
      }
   }
}

