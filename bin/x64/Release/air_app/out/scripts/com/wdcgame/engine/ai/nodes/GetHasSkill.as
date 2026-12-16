package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   
   public class GetHasSkill extends ConditionNode
   {
      
      protected var _actionName:String;
      
      public function GetHasSkill()
      {
         super();
         initActionName();
      }
      
      protected function initActionName() : void
      {
         _actionName = "skill1";
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = input.GetHasSkill(_actionName);
         AIDebug.Log("GetHasSkill=" + this.nodeName + "=" + _loc1_);
         return _loc1_;
      }
   }
}

