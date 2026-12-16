package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   
   public class GotoWalkBackAcNode extends ActionNode
   {
      
      public function GotoWalkBackAcNode()
      {
         super();
      }
      
      override public function enter() : void
      {
         super.enter();
         var _loc1_:Number = this.data.value[0];
         input.GotoWalkBack(_loc1_);
      }
   }
}

