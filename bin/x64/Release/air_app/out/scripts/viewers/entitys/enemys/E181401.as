package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import prefabs.scripts.MonsterEntity;
   
   public class E181401 extends MonsterEntity
   {
      
      private var isReleaseAtk4:Boolean;
      
      private var _currTime:Number;
      
      public function E181401(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         this.needWudiEffect = false;
         super.Awake();
         this.gameObject.removeEventListener("mouseOver",onMouserOver);
         this.ToIdle();
         this._body.allowMovement = false;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         if(param1 == "appear")
         {
            return;
         }
         super.ToAttack(param1,param2);
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         super.AnimatorPlay(param1);
         if(CurrentState == "idle")
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
            {
               this._animator.Pause();
            }
         }
      }
      
      override public function GoToDie() : void
      {
         if(!isDie)
         {
            isDie = true;
            if(this.userVo.isKillBySelf == false && !this.isReleaseAtk4)
            {
               this.ToAttack("attack4");
               this.isReleaseAtk4 = true;
               return;
            }
         }
         super.GoToDie();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function onDamage(param1:Number) : void
      {
         if(this.isReleaseAtk4)
         {
            return;
         }
         if(this.userVo.currHurtNum >= this.userVo.useHurtNum)
         {
            return;
         }
         super.onDamage(param1);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         super.onAnimationPlayCompleteAfter();
         this.wudiObjec.length = 0;
         if(this.isReleaseAtk4)
         {
            super.GoToDie();
         }
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         var _loc4_:Boolean = false;
         if(param2 && param2.userVo && (param2.userVo.type == "role" || param2.userVo.type == "horse" || param2.userVo.isMonsterTransforming))
         {
            _loc4_ = true;
         }
         if(_loc4_ && (ActionState.isAttack(param1.skillConfig.actionName) || ActionState.isAttack2(param1.skillConfig.actionName)))
         {
            return true;
         }
         return false;
      }
   }
}

