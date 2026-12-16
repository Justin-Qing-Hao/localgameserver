package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.utils.Vector2D;
   
   public class GotoDirectionAcNode extends ActionNode
   {
      
      public function GotoDirectionAcNode()
      {
         super();
      }
      
      override public function enter() : void
      {
         var _loc2_:Vector2D = null;
         var _loc3_:IAIUnit = null;
         super.enter();
         var _loc1_:Vector.<IAIUnit> = input.GetManInAttackRangeView("attack1");
         if(_loc1_.length > 0)
         {
            _loc3_ = _loc1_[0];
            _loc2_ = _loc3_.GetPosition().subtract(this.input.GetPosition());
            _loc2_.normalize();
            input.GoToDirection(_loc2_);
         }
      }
   }
}

