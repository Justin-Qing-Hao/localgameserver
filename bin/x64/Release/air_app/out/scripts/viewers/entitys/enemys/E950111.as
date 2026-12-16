package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import prefabs.scripts.MonsterEntity;
   
   public class E950111 extends MonsterEntity
   {
      
      private var skc5:SkillConfigVO;
      
      private var _lastHurtTime:Number = 0;
      
      public function E950111(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         if(param1.gameObject.tags.indexOf("fairy") > -1 || param1.gameObject.tags.indexOf("pet") > -1 || param1.gameObject.tags.indexOf("weaponSpirit") > -1)
         {
            return;
         }
         if(this.CurrentState == "skill5")
         {
            if(!this.skc5)
            {
               skc5 = this.getSkillConfigVo("skill5");
            }
            if(_animator.currentFrame >= skc5.custom.startTime * 30)
            {
               if(GameFrame.time - this._lastHurtTime > skc5.custom.hurtSkillCd)
               {
                  this.RelaseSkill(SkillModelManager.getIns().getSkillConfigVOByID(skc5.custom.hurtSkillId),this.GetPosition().clone(),this.GetDirection().clone());
                  this._lastHurtTime = GameFrame.time;
               }
            }
         }
      }
   }
}

