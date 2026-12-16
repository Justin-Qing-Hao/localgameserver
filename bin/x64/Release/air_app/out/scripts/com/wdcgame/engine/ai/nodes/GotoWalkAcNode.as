package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   
   public class GotoWalkAcNode extends ActionNode
   {
      
      public function GotoWalkAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function enter() : void
      {
         super.enter();
         input.GoToWalk();
      }
   }
}

