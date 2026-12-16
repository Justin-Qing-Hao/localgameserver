package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import flash.geom.Point;
   
   public class GotoFollowAcNode extends ActionNode
   {
      
      public function GotoFollowAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc2_:IAIUnit = input.getFollowEntity();
         if(!_loc2_)
         {
            this.returnResultToParent(false);
            return;
         }
         var _loc1_:Point = new Point(this.data.value[0],this.data.value[1]);
         input.GotoFollow(_loc2_ as IAIUnit,_loc1_);
      }
   }
}

