package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.Vector2D;
   
   public class RunToAI extends WalkAI
   {
      
      private var targetPos:Vector2D;
      
      private var _lastDis:Number;
      
      public function RunToAI(param1:IAIUnit, param2:Vector2D)
      {
         this.targetPos = param2;
         super(param1,2147483647);
      }
      
      override protected function initWalkDir() : void
      {
         _walkDir = targetPos.subtract(this.target.GetPosition());
         _walkDir.normalize();
      }
      
      override protected function doInAdvance() : void
      {
         super.doInAdvance();
         var _loc1_:Vector2D = targetPos.subtract(this.target.GetPosition());
         var _loc2_:Number = this.target.GetRunSpeed() / GameFrame.FPS;
         if(_loc1_.length <= _loc2_ * 2)
         {
            _nowTime = this._totalTime;
         }
      }
      
      override protected function initWalkTime() : void
      {
      }
   }
}

