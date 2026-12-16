package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetInMagicWeaponRangeConNode extends ConditionNode
   {
      
      public function GetInMagicWeaponRangeConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = input.GetManInMagicWeaponSkill();
         AIDebug.Log("GetInMagicWeaponRange=" + _loc1_);
         return _loc1_;
      }
   }
}

