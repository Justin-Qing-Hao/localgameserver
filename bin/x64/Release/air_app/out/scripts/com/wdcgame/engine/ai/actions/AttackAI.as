package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   
   public class AttackAI extends AIBasic
   {
      
      private var ac:String;
      
      public function AttackAI(param1:IAIUnit, param2:String)
      {
         this.ac = param2;
         super(param1);
      }
      
      override protected function init() : void
      {
         if(ac == "skillXp1" || ac == "skillXp2")
         {
            target.GotoWushuan(ac);
         }
         else
         {
            target.ToAttack(ac,ac);
            if(target.isChangeActionState() != null)
            {
               this.ac = target.isChangeActionState();
            }
         }
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         if(target.Ver != 2)
         {
            _loc2_ = this.ac != target.GetCurrentActionState();
            if(_loc2_ && this.ac == "skill6" && target.GetCurrentActionState() == "skill6_2")
            {
               _loc2_ = false;
            }
            if(_loc2_ && this.ac == "skillXp1" && target.GetCurrentActionState() == "skillXp1_1")
            {
               _loc2_ = false;
            }
            if(_loc2_ && this.ac == "skill10" && !target.GetSwitchAction())
            {
               _loc2_ = false;
            }
            if(_loc2_ && this.ac == "skill2" && target.GetCurrentActionState() == "skill2_1")
            {
               _loc2_ = false;
            }
            if(_loc2_ || target.CanSkill == false && ActionState.isAttack(this.ac) == false || target.CanAttack == false && ActionState.isAttack(this.ac) == true)
            {
               destroy();
               return;
            }
         }
         super.advanceTime(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

