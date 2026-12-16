package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.qc.QCOnServerFrame;
   
   public class WalkAI extends AIBasic
   {
      
      protected var _velocity:Vector2D = Vector2D.getV2();
      
      protected var _nextPos:Vector2D;
      
      protected var _walkDir:Vector2D;
      
      public function WalkAI(param1:IAIUnit, param2:Number = 2147483647)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         super.init();
         initWalkTime();
         initWalkDir();
         toWalk();
      }
      
      protected function initWalkDir() : void
      {
         _walkDir = target.GetDirection().clone();
      }
      
      protected function toWalk() : void
      {
         target.ToWalk(_walkDir);
      }
      
      protected function initWalkTime() : void
      {
      }
      
      override protected function doInAdvance() : void
      {
         super.doInAdvance();
         if(target.CanWalk == false)
         {
            destroy();
         }
      }
      
      override protected function doInDeleted() : void
      {
         AIDebug.Log("doInDeleted : " + this,"this._nowTime=" + this._nowTime);
         super.doInDeleted();
         target.ToWalk(Vector2D.zero);
         _velocity.dispose();
      }
      
      private function setVelo() : void
      {
         target.SetWalkVelocity(_velocity);
         target.SetDirection(_velocity);
      }
      
      protected function updateVelocity() : void
      {
         _velocity.x = target.GetWalkSpeed() * target.GetDirection().x;
         _velocity.y = 0;
      }
   }
}

