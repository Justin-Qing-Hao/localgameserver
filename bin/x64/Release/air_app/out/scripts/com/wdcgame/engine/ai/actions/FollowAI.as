package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   
   public class FollowAI extends WalkAI
   {
      
      private var parent:IAIUnit;
      
      private var targetPos:Vector2D;
      
      private var offset:Point;
      
      public function FollowAI(param1:IAIUnit, param2:IAIUnit, param3:Number = 2147483647, param4:Point = null)
      {
         this.offset = param4;
         this.parent = param2;
         super(param1,param3);
      }
      
      override protected function initWalkDir() : void
      {
         _walkDir = targetPos.subtract(this.target.GetPosition());
         _walkDir.normalize();
      }
      
      override protected function doInAdvance() : void
      {
         super.doInAdvance();
         check();
      }
      
      override protected function init() : void
      {
         targetPos = this.parent.GetPosition().clone();
         targetPos.x += parent.GetDirection().x * offset.x;
         targetPos.y += offset.y;
         check();
         super.init();
      }
      
      private function check() : void
      {
         var _loc1_:Vector2D = targetPos.subtract(this.target.GetPosition());
         var _loc2_:Number = this.target.GetWalkSpeed() / GameFrame.FPS;
         if(_loc1_.length <= _loc2_ * 2)
         {
            _nowTime = this._totalTime;
         }
      }
      
      override protected function do1InAdvance() : void
      {
         super.do1InAdvance();
         init();
      }
      
      override protected function toWalk() : void
      {
         if(_nowTime < this._totalTime)
         {
            super.toWalk();
         }
      }
      
      override protected function initWalkTime() : void
      {
      }
   }
}

