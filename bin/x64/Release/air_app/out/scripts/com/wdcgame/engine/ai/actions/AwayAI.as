package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class AwayAI extends WalkAI
   {
      
      private var target2:IAIUnit;
      
      public function AwayAI(param1:IAIUnit, param2:IAIUnit, param3:Number = 2147483647)
      {
         target2 = param2;
         super(param1,param3);
      }
      
      override protected function initWalkDir() : void
      {
         super.initWalkDir();
         if(target2)
         {
            if(target2.GetPosition().x < this.target.GetPosition().x)
            {
               _walkDir.x = 1;
            }
            else
            {
               _walkDir.x = -1;
            }
         }
         else
         {
            _walkDir.x *= -1;
         }
      }
   }
}

