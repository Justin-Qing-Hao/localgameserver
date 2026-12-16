package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import prefabs.scripts.MonsterEntity;
   
   public class E231101 extends MonsterEntity
   {
      
      private var state:int;
      
      private var cd:Number;
      
      private var currCd:Number;
      
      public function E231101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom && this.manConfig.custom)
         {
            cd = this.manConfig.custom.cd;
         }
         if(isNaN(cd))
         {
            cd = 0;
         }
         this.state = 0;
      }
      
      public function ToNext() : void
      {
         if(!isNaN(currCd))
         {
            if(GameFrame.time - currCd < cd)
            {
               return;
            }
         }
         state = state + 1;
         if(state < 5)
         {
            this._animator.Play("idle" + state);
         }
         else
         {
            this.ToAttack("skill5");
            this._summonSkill = new SkillParam();
            this._summonSkill.summonDeadWay_AttackAfter = true;
         }
         currCd = GameFrame.time;
      }
      
      override protected function onSummonIdleTimeUp() : void
      {
         if(this.GetIsInAttackIng())
         {
            return;
         }
         super.onSummonIdleTimeUp();
      }
   }
}

