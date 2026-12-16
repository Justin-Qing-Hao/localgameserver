package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   
   public class GotoWalkByPathNoBackAcNode extends ActionNode
   {
      
      public function GotoWalkByPathNoBackAcNode()
      {
         super();
         this.isCanBreak = true;
      }
      
      override public function enter() : void
      {
         super.enter();
         input.GotoWalkByPathNoBack();
      }
   }
}

