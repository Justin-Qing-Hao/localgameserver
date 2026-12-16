package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class JumpDownAI extends AIBasic
   {
      
      public function JumpDownAI(param1:IAIUnit, param2:Number = 2147483647)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         target.ToJumpDownByAI(true);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(target.Ver != 2)
         {
            if("jumpDown" != target.GetCurrentActionState() || target.CanSkill == false)
            {
               target.ToJumpDownByAI(false);
               destroy();
               return;
            }
         }
         super.advanceTime(param1);
         target.ToJumpDownByAI(false);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

