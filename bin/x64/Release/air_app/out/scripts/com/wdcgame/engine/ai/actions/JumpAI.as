package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class JumpAI extends AIBasic
   {
      
      public function JumpAI(param1:IAIUnit, param2:Number = 2147483647)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         target.ToJumpByAI(true);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(target.Ver != 2)
         {
            if("jumpNormal" != target.GetCurrentActionState() || target.CanSkill == false)
            {
               target.ToJumpByAI(false);
               destroy();
               return;
            }
         }
         super.advanceTime(param1);
         target.ToJumpByAI(false);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

