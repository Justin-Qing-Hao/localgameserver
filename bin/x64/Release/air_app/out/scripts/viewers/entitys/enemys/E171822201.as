package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import prefabs.scripts.HorseEntity;
   
   public class E171822201 extends HorseEntity
   {
      
      private var _addPerDamages:Object;
      
      private var _revengeTime:Number;
      
      private var _bu2Num:int;
      
      private var _skillFc:Boolean;
      
      private var _toDeadTime:Number;
      
      private var _needToSkill2_1:Boolean;
      
      private var _skill1PressKey:Boolean;
      
      private var _skill1CurrTime:Number;
      
      private var _skill1MaxTime:Number;
      
      private var _skill3PressKey:Boolean;
      
      private var _skill3CurrTime:Number;
      
      private var _skill3MaxTime:Number;
      
      private var _toExitTime:Number;
      
      private var _exited:Boolean;
      
      public function E171822201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _addPerDamages = {};
         DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
         if(this.manConfig.custom.skillAwake)
         {
            this.userVo.isKeep1hpOnDead = true;
         }
      }
      
      private function tttt() : void
      {
         this.userVo.SetHp(0);
      }
      
      override public function isWudi() : Boolean
      {
         if(_skillFc)
         {
            return true;
         }
         return super.isWudi();
      }
      
      override public function get isInAttacking() : Boolean
      {
         if(CurrentState == "dead1")
         {
            return true;
         }
         if(CurrentState == "deadRevenge")
         {
            return true;
         }
         return super.isInAttacking;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.doInAdvance(param1);
         if(this.userVo.isInhp1 && _skillFc == false)
         {
            this.clearStiffTimer();
            _skillFc = true;
            BuffManager.getIns().removeEntityBuffIsDebuff(this);
            ToPlay("deadRevenge");
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(this.manConfig.custom.skillAwake.deadSkillId);
            this.RelaseSkill(_loc2_,this.GetPosition(),this.GetDirection());
            _toDeadTime = this.manConfig.custom.skillAwake.deadTime;
         }
         if(_revengeTime > 0)
         {
            _revengeTime -= param1;
         }
         if(_toDeadTime > 0)
         {
            _toDeadTime -= param1;
            if(_toDeadTime <= 0)
            {
               this.userVo.isKeep1hpOnDead = false;
               this.userVo.SetHp(-2147483647);
            }
         }
         if(CurrentState == "skill1")
         {
            _skill1CurrTime += param1;
         }
         else if(CurrentState == "skill3")
         {
            _skill3CurrTime += param1;
         }
      }
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         if(CurrentState == "skill1" && _skill1PressKey && param1)
         {
            _skill1PressKey = false;
            if(_skill1CurrTime <= _skill1MaxTime)
            {
               toskill1_1();
            }
         }
         else if(CurrentState == "skill3" && _skill3PressKey && param3)
         {
            _skill3PressKey = false;
            if(_skill3CurrTime <= _skill3MaxTime)
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this,this.manConfig.custom.skill3.removeBuffIds);
               getSkillConfigVo("attack4").level = getSkillConfigVo("skill3").level;
               toAttack("attack4",getSkillConfigVo("attack4"));
            }
         }
      }
      
      override public function CalLastDmgByAttackEntity(param1:Number, param2:EntityBase, param3:SkillParam) : void
      {
         super.CalLastDmgByAttackEntity(param1,param2,param3);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:SkillConfigVO = null;
         if(param1 == "attack4")
         {
            _loc3_ = getSkillByAc("skill3");
            if(_loc3_)
            {
               getSkillConfigVo("attack4").level = _loc3_.level;
            }
         }
         super.ToAttack(param1,param2);
      }
      
      private function toskill1_1() : void
      {
         BuffManager.getIns().removeEntityBuffByBuffId(this,this.manConfig.custom.skill1.removeBuffIds);
         toAttack("skill1_1",getSkillConfigVo("skill1").subs[0]);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
         if(CurrentState == "skill2")
         {
            _revengeTime = this.manConfig.custom.skill2.revengeTime || 0;
            _bu2Num = this.manConfig.custom.skill2.revengeNum || 3;
         }
         if(CurrentState == "skill1")
         {
            _skill1CurrTime = 0;
            _skill1MaxTime = 0.5940000000000001;
            _skill1PressKey = true;
         }
         else if(CurrentState == "skill3")
         {
            _skill3CurrTime = 0;
            _skill3MaxTime = 2.97;
            _skill3PressKey = true;
         }
      }
      
      override public function OnCalDamageAfterBy(param1:DamageInfoParam, param2:SkillParam, param3:EntityBase) : void
      {
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         super.OnCalDamageAfterBySelf(param1,param2);
         if(this.manConfig.custom.skillPassive)
         {
            _loc8_ = Number(this.manConfig.custom.skillPassive.x);
            _loc7_ = Number(this.manConfig.custom.skillPassive.y);
            _loc6_ = Number(this.manConfig.custom.skillPassive.n);
            if(_addPerDamages.hasOwnProperty(param3.userVo.Id))
            {
               _loc5_ = _loc7_ * _addPerDamages[param3.userVo.Id] / this.userVo.allhpMax;
               if(_loc5_ < 0)
               {
                  _loc5_ = 0;
               }
               if(_loc5_ > _loc6_)
               {
                  _loc5_ = _loc6_;
               }
               _loc4_ = 1 + _loc8_ + _loc5_;
               param1.value *= _loc4_;
            }
         }
      }
      
      override public function OnCalDamageAfterByAt(param1:DamageInfoParam, param2:Object, param3:EntityBase) : void
      {
         super.OnCalDamageAfterByAt(param1,param2,param3);
         if(_revengeTime > 0 && _bu2Num > 0)
         {
            if(GetIsInAttackIng() == false && !this.GetHurting())
            {
               toSkill2_1();
            }
            else
            {
               _needToSkill2_1 = true;
            }
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc4_:Number = NaN;
         super.onHurted(param1,param2,param3);
         if(this.manConfig.custom.skillPassive)
         {
            _loc4_ = 0;
            if(param3.damageValue > 0)
            {
               _loc4_ += param3.damageValue;
            }
            if(param3.damageLittleReal > 0)
            {
               _loc4_ += param3.damageLittleReal;
            }
            if(_loc4_ > 0)
            {
               if(_addPerDamages.hasOwnProperty(param3.attUser.Id) == false)
               {
                  _addPerDamages[param3.attUser.Id] = 0;
               }
               var _loc5_:Number = param3.attUser.Id;
               var _loc6_:Number = _addPerDamages[_loc5_] + _loc4_;
               _addPerDamages[_loc5_] = _loc6_;
            }
         }
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         SimpleTextLog.getIns().log2("event=",param1.frameLabel);
         if(param1.frameLabel == "skillEnd")
         {
            if(_needToSkill2_1)
            {
               toSkill2_1();
               _needToSkill2_1 = false;
            }
         }
      }
      
      private function toSkill2_1() : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc1_:BuffVO = null;
         if(_revengeTime > 0 && _bu2Num > 0)
         {
            ToIdle();
            _loc2_ = getSkillByAc("skill2");
            _loc2_.subs[0].level = _loc2_.level;
            toAttack("skill2_1",_loc2_.subs[0]);
            _bu2Num = _bu2Num - 1;
            _loc1_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,this.manConfig.custom.skill2.revengeBuffId);
            if(_loc1_)
            {
               BuffManager.getIns().delBuffStackById2(this,this.manConfig.custom.skill2.revengeBuffId,1);
            }
         }
      }
      
      override public function exit(param1:Number) : void
      {
         if(!this.manConfig.custom.skillAwake)
         {
            super.exit(param1);
            return;
         }
         if(_toExitTime > 0)
         {
            _toExitTime -= param1;
            if(_toExitTime <= 0)
            {
               super.exit(param1);
            }
         }
         if(_exited)
         {
            return;
         }
         _exited = true;
         this.clearStiffTimer();
         _skillFc = true;
         BuffManager.getIns().removeEntityBuffIsDebuff(this);
         ToPlay("deadRevenge");
         var _loc2_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(this.manConfig.custom.skillAwake.deadSkillId);
         this.RelaseSkill(_loc2_,this.GetPosition(),this.GetDirection());
         _toExitTime = this.manConfig.custom.skillAwake.deadTime;
      }
   }
}

