package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E141201 extends MonsterEntity
   {
      
      public function E141201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GoToDie() : void
      {
         isDie = true;
         this.SetCurrentState("dead1");
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(CurrentState == "skill1")
         {
            this.SetCurrentState("cd1");
            return;
         }
         super.onAnimationPlayCompleteAfter();
      }
   }
}

