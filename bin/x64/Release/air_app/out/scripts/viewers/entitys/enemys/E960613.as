package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E960613 extends MonsterEntity
   {
      
      public function E960613(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         super.onAnimationPlayCompleteAfter();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override public function ToPlayIdle() : void
      {
         if(isDie)
         {
            return;
         }
         super.ToPlayIdle();
      }
      
      override public function GoToDie() : void
      {
         isDie = true;
         this.AnimatorPlay("dead");
         GameFrame.juggler.delayCall(reset,60);
         this.hideBleedBar();
      }
      
      private function reset() : void
      {
         this.userVo.isDie = false;
         this.isDie = false;
         this.userVo.SetHp(this.userVo.hpMax);
         this.ToIdle();
      }
   }
}

