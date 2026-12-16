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
   import com.wdcgame.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import dragonBones.objects.AnimationData;
   import prefabs.scripts.MonsterEntity;
   
   public class E171821201 extends MonsterEntity
   {
      
      private var _addPerDamages:Object;
      
      private var _revengeTime:Number;
      
      private var _bu2Num:int;
      
      private var _skillFc:Boolean;
      
      private var _toDeadTime:Number;
      
      private var _needToSkill2_1:Boolean;
      
      private var _skill2_1Time:Number;
      
      private var _skill2_1CurrTime:Number;
      
      public function E171821201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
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
      
      override public function isWudi() : Boolean
      {
         if(_skillFc)
         {
            return true;
         }
         return super.isWudi();
      }
      
      override public function releaseSkillParam(param1:SkillParam, param2:Vector2D, param3:Vector2D) : void
      {
         if(_skillFc)
         {
            param1;
         }
         super.releaseSkillParam(param1,param2,param3);
      }
      
      override public function ToPlayIdle() : void
      {
         if(_skillFc)
         {
            return;
         }
         super.ToPlayIdle();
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
         if(this.userVo.isInhp1 && _skillFc == false && !this.userVo.isDie)
         {
            this.CanAI = false;
            this.clearStiffTimer();
            this.ClearCurrentAI();
            _skillFc = true;
            BuffManager.getIns().removeEntityBuffIsDebuff(this);
            ToPlay("dead1");
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(this.manConfig.custom.skillAwake.deadSkillId);
            this.RelaseSkill(_loc2_,this.GetPosition(),this.GetDirection());
            _toDeadTime = this.manConfig.custom.skillAwake.deadTime;
         }
         if(_revengeTime > 0)
         {
            _revengeTime -= param1;
         }
         if(_skill2_1CurrTime > 0)
         {
            _skill2_1CurrTime -= param1;
            if(_skill2_1CurrTime < 0)
            {
               _skill2_1CurrTime = 0;
               this.CanAI = true;
               this.StartCurrentAI();
            }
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
      }
      
      override public function CalLastDmgByAttackEntity(param1:Number, param2:EntityBase, param3:SkillParam) : void
      {
         super.CalLastDmgByAttackEntity(param1,param2,param3);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
         if(CurrentState == "skill2")
         {
            _revengeTime = this.manConfig.custom.skill2.revengeTime || 0;
            _bu2Num = this.manConfig.custom.skill2.revengeNum || 3;
         }
         else if(CurrentState == "attack4")
         {
            if(param2 && getSkillByAc("skill3"))
            {
               param2.level = getSkillByAc("skill3").level;
            }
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
               SimpleTextLog.getIns().log2("per===",_loc4_);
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
         var _loc3_:SkillConfigVO = null;
         var _loc2_:Vector.<AnimationData> = undefined;
         var _loc4_:int = 0;
         var _loc1_:BuffVO = null;
         if(_revengeTime > 0 && _bu2Num > 0)
         {
            this.CanAI = false;
            this.PauseCurrentAI();
            this.ClearCurrentAI();
            ToIdle();
            _loc3_ = getSkillByAc("skill2");
            _loc3_.subs[0].level = _loc3_.level;
            toAttack("skill2_1",_loc3_.subs[0]);
            _bu2Num = _bu2Num - 1;
            if(isNaN(_skill2_1Time))
            {
               _loc2_ = DragonBoneAnimator(this._animator).armature.animation.animationDataList;
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  if(_loc2_[_loc4_].name == "skill2_1")
                  {
                     _skill2_1Time = _loc2_[_loc4_].duration / 1000;
                     break;
                  }
                  _loc4_++;
               }
            }
            _skill2_1CurrTime = _skill2_1Time;
            _loc1_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,this.manConfig.custom.skill2.revengeBuffId);
            if(_loc1_)
            {
               BuffManager.getIns().delBuffStackById2(this,this.manConfig.custom.skill2.revengeBuffId,1);
            }
         }
      }
   }
}

