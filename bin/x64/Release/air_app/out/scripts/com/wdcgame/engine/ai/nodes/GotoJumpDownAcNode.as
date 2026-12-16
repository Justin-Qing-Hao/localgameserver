package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   
   public class GotoJumpDownAcNode extends ActionNode
   {
      
      public function GotoJumpDownAcNode()
      {
         super();
      }
      
      override public function enter() : void
      {
         super.enter();
         input.GotoJumpDown();
      }
   }
}

