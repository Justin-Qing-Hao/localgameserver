package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ConditionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import flash.geom.Point;
   
   public class GetTelePortConNode extends ConditionNode
   {
      
      public function GetTelePortConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:IAIUnit = input.getFollowEntity();
         if(_loc3_)
         {
            _loc2_ = Math.abs(_loc3_.GetPosition().x - this.input.GetPosition().x);
            _loc1_ = Math.abs(_loc3_.GetPosition().y - this.input.GetPosition().y);
            if(_loc2_ >= data.value[0] || _loc1_ >= data.value[1])
            {
               this.input.gameObject.setPosition(_loc3_.GetPosition().clone());
            }
         }
         return true;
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
         input.GotoTelePort(_loc2_ as IAIUnit,_loc1_);
      }
   }
}

