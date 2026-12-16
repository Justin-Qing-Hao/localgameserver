package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   
   public class GotoAwayAcNode extends ActionNode
   {
      
      public function GotoAwayAcNode()
      {
         super();
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc2_:IAIUnit = input.getHatredEntity();
         if(!_loc2_)
         {
            this.returnResultToParent(false);
            this.stop();
            return;
         }
         var _loc1_:Number = this.data.value[0];
         if(this.data.value.length > 1)
         {
            _loc1_ = this.data.value[0] + (this.data.value[1] - this.data.value[0]) * GameFrame.battleModelManager.getRandom("GotoAwayAcNode");
         }
         if(_loc1_ == 0)
         {
            _loc1_ = 1.7976931348623157e+308;
         }
         input.GotoAway(_loc2_ as IAIUnit,_loc1_);
      }
   }
}

