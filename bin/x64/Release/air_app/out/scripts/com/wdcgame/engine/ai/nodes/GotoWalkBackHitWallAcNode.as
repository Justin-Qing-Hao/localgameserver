package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   
   public class GotoWalkBackHitWallAcNode extends ActionNode
   {
      
      public function GotoWalkBackHitWallAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc1_:Number = this.data.value[0];
         input.GotoWalkBackHitWall(_loc1_);
      }
   }
}

