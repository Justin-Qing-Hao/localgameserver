package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.qc.QCOnServerFrame;
   
   public class WalkToAI extends WalkAI
   {
      
      private var targetPos:Vector2D;
      
      private var _lastDis:Number;
      
      public var notDestroy:Boolean;
      
      public function WalkToAI(param1:IAIUnit, param2:Vector2D, param3:Number = 2147483647)
      {
         this.targetPos = param2;
         SimpleTextLog.getIns().log3(QCOnServerFrame.cliCurrFrame,"this.targetPos=" + this.targetPos);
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
         var _loc1_:Vector2D = targetPos.subtract(this.target.GetPosition());
         var _loc2_:Number = this.target.GetWalkSpeed() / GameFrame.FPS;
         if(_loc1_.length <= _loc2_ * 2 && notDestroy == false)
         {
            _nowTime = this._totalTime;
         }
      }
      
      public function updateTargetPos(param1:Vector2D) : void
      {
         targetPos.setXY(param1.x,param1.y);
      }
      
      override protected function initWalkTime() : void
      {
      }
   }
}

