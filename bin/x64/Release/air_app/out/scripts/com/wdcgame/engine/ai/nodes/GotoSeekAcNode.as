package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class GotoSeekAcNode extends ActionNode
   {
      
      public function GotoSeekAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc1_:IAIUnit = input.getHatredEntity();
         if(!_loc1_)
         {
            this.stop();
            return;
         }
         input.GotoSeek(_loc1_ as IAIUnit,null);
      }
   }
}

