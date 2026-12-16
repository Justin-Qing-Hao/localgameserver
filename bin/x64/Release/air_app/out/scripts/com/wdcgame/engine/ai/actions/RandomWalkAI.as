package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   
   public class RandomWalkAI extends WallBackHitWallAI
   {
      
      private var _randTime:Number = 0;
      
      private var _randDir:int = 0;
      
      public function RandomWalkAI(param1:IAIUnit, param2:Number = -1)
      {
         super(param1,param2);
      }
      
      override protected function initWalkTime() : void
      {
         super.initWalkTime();
      }
      
      override protected function initWalkDir() : void
      {
         super.initWalkDir();
         _randDir = GameFrame.battleModelManager.getRandom("initWalkTime2") > 0.5 ? 1 : -1;
         _walkDir.x = _randDir;
         AIDebug.Log("RandomWalkAI.initWalkTime","_randTime=" + _randTime,"ranDir=" + _randDir);
      }
   }
}

