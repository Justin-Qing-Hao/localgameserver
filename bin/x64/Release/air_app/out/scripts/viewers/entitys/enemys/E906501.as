package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E906501 extends MonsterEntity
   {
      
      private var _skillCountToDead:int;
      
      public function E906501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(this._summonSkill)
         {
            if(this._summonSkill.summonDeadWay_AttackAfter && GetIsInAttackIng() && CurrentState != "appear")
            {
               _skillCountToDead = _skillCountToDead + 1;
               if(_skillCountToDead >= 5)
               {
                  ToPlayIdle();
                  onSummonIdleTimeUp();
                  return;
               }
            }
         }
         ToPlayIdle();
      }
   }
}

