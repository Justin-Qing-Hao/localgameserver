package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class IdleAI extends AIBasic
   {
      
      public function IdleAI(param1:IAIUnit, param2:Number)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         super.init();
         target.ToPlayIdle();
      }
   }
}

