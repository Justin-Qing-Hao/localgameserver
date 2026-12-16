package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.ywxgame.models.manager.EventManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E233701 extends MonsterEntity
   {
      
      public function E233701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.userVo)
         {
            this.userVo.isAlwayRevive = true;
         }
      }
      
      override public function ToPlayIdle() : void
      {
         if(isDie)
         {
            return;
         }
         super.ToPlayIdle();
      }
      
      override protected function getNeedRemoveEntityBuffsOnDie() : Boolean
      {
         return false;
      }
      
      override public function GoToDie() : void
      {
         if(this.userVo.isKillBySelf)
         {
            super.GoToDie();
            this.userVo.isAlwayRevive = false;
            return;
         }
         EventManager.emit("evt_monsterDead",this.manConfig.id);
         ClearCurrentAI();
         if(_stiffTimer)
         {
            onStiffComplete();
         }
         CanAI = true;
         _isInStiff = false;
         reset();
         ToAttack("protect");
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

