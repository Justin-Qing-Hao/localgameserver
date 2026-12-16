package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   
   public class GotoUseMagicWeaponAcNode extends ActionNode
   {
      
      public function GotoUseMagicWeaponAcNode()
      {
         super();
      }
      
      override public function enter() : void
      {
         super.enter();
         input.GotoUseMagicWeapon();
         stop();
      }
   }
}

