package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E401501 extends MonsterEntity
   {
      
      private var son:E401511;
      
      private var _skill2ed:int;
      
      private var _attack1ed:int;
      
      private var fangJiBuffId:int;
      
      private var fangJiSkillId:int;
      
      public function E401501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom && this.manConfig.custom)
         {
            fangJiBuffId = this.manConfig.custom.fangJiBuffId;
            fangJiSkillId = this.manConfig.custom.fangJiSkillId;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         super.onDamage(param1);
         var _loc2_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(this,fangJiBuffId);
         if(_loc2_)
         {
            _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(this.fangJiSkillId);
            RelaseSkill(_loc3_,this.GetPosition(),this.GetDirection());
            BuffManager.getIns().delBuff(_loc2_);
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         if(param1.skillConfig.actionName == "attack1")
         {
            if(son && _attack1ed == 0)
            {
               son.attack1(param2.GetPosition().clone());
               _attack1ed = _attack1ed + 1;
            }
         }
         else if(param1.skillConfig.actionName == "skill2")
         {
            if(son && _skill2ed == 0)
            {
               _skill2ed = _skill2ed + 1;
               son.skill2(param2.GetPosition().clone());
            }
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:Boolean = false;
         super.ToAttack(param1,param2);
         if(CurrentState == "attack1")
         {
            _attack1ed = 0;
         }
         else if(CurrentState == "skill2")
         {
            _skill2ed = 0;
         }
         if(CurrentState == "skill4")
         {
            if(son)
            {
               son.skill4();
            }
         }
         else if(CurrentState == "skill5")
         {
            if(son)
            {
               son.skill5();
            }
         }
         else if(param1 == "protect")
         {
            if(son)
            {
               _loc3_ = son.protectSKill(this.GetPosition());
               if(_loc3_)
               {
                  BuffManager.getIns().createBuffs(fangJiBuffId,this,this);
               }
            }
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         son = param1.getComponent(E401511) as E401511;
      }
   }
}

