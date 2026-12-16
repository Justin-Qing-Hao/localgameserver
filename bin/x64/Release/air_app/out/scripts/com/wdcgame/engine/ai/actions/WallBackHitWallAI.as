package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class WallBackHitWallAI extends WalkAI
   {
      
      public function WallBackHitWallAI(param1:IAIUnit, param2:Number = 2147483647)
      {
         AIDebug.Log("WallBackHitWallAI target.id= " + param1.Id);
         super(param1,param2);
      }
      
      override protected function initWalkDir() : void
      {
         super.initWalkDir();
         if(target.GetHitWall())
         {
            _walkDir.x = -target.GetHitWallDirection().x;
         }
      }
      
      override protected function doInAdvance() : void
      {
         super.doInAdvance();
         if(target.GetHitWall())
         {
            _walkDir.x = -target.GetHitWallDirection().x;
            toWalk();
         }
      }
   }
}

