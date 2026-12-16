package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.utils.Vector2D;
   
   public class RotationAI extends AIBasic
   {
      
      private var dir:Vector2D;
      
      public function RotationAI(param1:IAIUnit, param2:Vector2D, param3:int = 2147483647)
      {
         super(param1,param3);
         this.dir = param2;
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override protected function doInAdvance() : void
      {
         super.doInAdvance();
         target.toRotation(this.dir);
      }
   }
}

