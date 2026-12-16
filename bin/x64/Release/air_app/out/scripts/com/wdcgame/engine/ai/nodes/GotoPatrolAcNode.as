package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.core.GameFrame;
   
   public class GotoPatrolAcNode extends ActionNode
   {
      
      public function GotoPatrolAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function enter() : void
      {
         var _loc1_:Number = NaN;
         super.enter();
         if(this.data.value && this.data.value.length > 0)
         {
            if(this.data.value.length > 1)
            {
               _loc1_ = GameFrame.battleModelManager.getRandom("initWalkTime1") * (this.data.value[1] - this.data.value[0]) + this.data.value[0];
            }
            else
            {
               _loc1_ = this.data.value[0];
            }
         }
         else
         {
            _loc1_ = GameFrame.battleModelManager.getRandom("initWalkTime1") * 2 + 1;
         }
         input.GotoPatrol(_loc1_);
      }
   }
}

