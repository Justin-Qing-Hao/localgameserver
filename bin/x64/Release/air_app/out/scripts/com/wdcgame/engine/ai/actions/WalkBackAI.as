package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.utils.Vector2D;
   
   public class WalkBackAI extends WalkAI
   {
      
      public function WalkBackAI(param1:IAIUnit, param2:int = 2147483647)
      {
         super(param1,param2);
      }
      
      override protected function initWalkTime() : void
      {
         super.initWalkTime();
      }
      
      override protected function doInDeleted() : void
      {
         super.doInDeleted();
         var _loc1_:Vector2D = target.GetDirection();
         _loc1_.x *= -1;
         target.SetDirection(_loc1_);
      }
   }
}

