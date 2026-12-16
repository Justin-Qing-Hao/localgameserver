package com.wdcgame.engine.ai.nodes
{
   import com.wdcgame.engine.ai.behaviors.node.ActionNode;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.utils.Vector2D;
   
   public class GotoJumpAcNode extends ActionNode
   {
      
      public function GotoJumpAcNode()
      {
         super();
      }
      
      override public function execute(param1:IAIUnit) : void
      {
         super.execute(param1);
      }
      
      override public function enter() : void
      {
         super.enter();
         updateManDir();
         input.GotoJump();
      }
      
      protected function updateManDir() : void
      {
         var _loc3_:IAIUnit = null;
         var _loc2_:Vector2D = input.GetDirection();
         var _loc1_:Vector.<IAIUnit> = new Vector.<IAIUnit>();
         if(_loc1_.length == 0)
         {
            _loc1_.push(input.getHatredEntity());
         }
         if(_loc1_.length > 0)
         {
            _loc3_ = _loc1_[0];
            if(_loc3_)
            {
               if(_loc3_.gameObject.orientation == "scalex")
               {
                  if(_loc3_.GetPosition().x < input.GetPosition().x)
                  {
                     _loc2_.x = -1;
                  }
                  else if(_loc3_.GetPosition().x > input.GetPosition().x)
                  {
                     _loc2_.x = 1;
                  }
               }
               else if(_loc3_.gameObject.orientation == "rotation")
               {
                  _loc2_ = _loc3_.GetPosition().subtract(this.input.GetPosition());
               }
               input.SetDirection(_loc2_);
            }
         }
      }
   }
}

