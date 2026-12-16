package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.YJDogEntity;
   import prefabs.scripts.roles.yjs.YuFeng;
   
   public class E1700401 extends ManEntity
   {
      
      private var _fixedAdditional:Number;
      
      private var _isPowerFull:Boolean;
      
      private var _xp1body:RigidBody;
      
      public function E1700401(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         manConfig.runSpeed = 300;
         this._runSpeed = manConfig.runSpeed;
         super.Awake();
      }
      
      override public function OnCalDamageAfterSanBi(param1:DamageInfoParam, param2:Object, param3:EntityBase) : void
      {
         var _loc5_:SkillParam = null;
         var _loc4_:YuFeng = null;
         super.OnCalDamageAfterSanBi(param1,param2,param3);
         if(param2.hasDamage == false)
         {
            return;
         }
         var _loc6_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc6_ && isXuanFeng(_loc6_))
         {
            _loc5_ = param2 as SkillParam;
            if(!(ActionState.isAttack(this.CurrentState) || ActionState.isAttack2(this.CurrentState) || ActionState.isAttack(_loc5_.skillConfig.actionName) || ActionState.isAttack2(_loc5_.skillConfig.actionName) || CurrentState == "skill3" || CurrentState == "skill5" || CurrentState == "skill9"))
            {
               _loc4_ = this.gameObject.getComponent(YuFeng) as YuFeng;
               if(_loc4_ && _loc4_.currentPower > 0)
               {
                  _isPowerFull = _loc4_.isPowerFull;
                  if(_isPowerFull)
                  {
                     _loc4_.Release();
                  }
               }
            }
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:YuFeng = null;
         var _loc7_:int = 0;
         var _loc6_:Boolean = false;
         var _loc8_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc8_ && isXuanFeng(_loc8_))
         {
            _loc4_ = this.gameObject.getComponent(YuFeng) as YuFeng;
            if(param1.xuanFengNum < param1.atkMax && param3.damageValue > 0 && param1.xuanFengNum2.hasOwnProperty(GameFrame.time) == false)
            {
               SimpleTextLog.getIns().log2("skill.xuanFengNum=" + param1.xuanFengNum,"skill.atkMax=" + param1.atkMax);
               if(_loc4_)
               {
                  if(_loc4_.AddPowerSkills.indexOf(param1.skillConfig.id) > -1)
                  {
                     _loc7_ = _loc4_.AtkAddPowerFactor;
                     _loc4_.AddPower(_loc7_);
                     param1.xuanFengNum += 1;
                     param1.xuanFengNum2[GameFrame.time] = 1;
                  }
               }
            }
         }
      }
      
      override protected function onAddReleaseAddPowerNum(param1:SkillConfigVO, param2:int) : void
      {
         var _loc3_:YuFeng = null;
         var _loc5_:int = 0;
         super.onAddReleaseAddPowerNum(param1,param2);
         var _loc4_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc4_ && isXuanFeng(_loc4_))
         {
            _loc3_ = this.gameObject.getComponent(YuFeng) as YuFeng;
            if(_loc3_)
            {
               _loc5_ = int(param1.releaseAddPowerNum || 0);
               _loc3_.AddPower(_loc5_);
            }
         }
      }
      
      private function isXuanFeng(param1:SkillConfigVO) : Boolean
      {
         return param1.id == 1304110;
      }
      
      override protected function getOtherBuff(param1:SkillConfigVO) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = super.getOtherBuff(param1);
         var _loc3_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc3_ && _loc3_.id == 1304010)
         {
            _loc4_ = _loc3_.getRealLevel();
            if(_loc4_ >= CommonConfig.maxSkillLevel)
            {
               _loc4_ = CommonConfig.maxSkillLevel;
            }
            if(!_loc2_)
            {
               _loc2_ = [];
            }
            if(_loc3_.level < 1)
            {
               _loc3_.level = 1;
            }
            _loc2_.push(23000400 + (int((_loc4_ - 1) / 1000 + 1)));
         }
         return _loc2_;
      }
      
      public function dogCanAttack() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc2_ && _loc2_.id == 1304210)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc8_:int = 0;
         var _loc6_:GameObject = null;
         var _loc5_:YJDogEntity = null;
         var _loc4_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc3_:Boolean = false;
         super.toAttack(param1,param2);
         if(CurrentState == "skill7" || CurrentState == "skill8" || CurrentState == "skillXp2" || CurrentState == "skill12")
         {
            _loc8_ = 0;
            while(_loc8_ < this.gameObject.childrensGameObject.length)
            {
               _loc6_ = this.gameObject.childrensGameObject[_loc8_];
               _loc5_ = _loc6_.getComponent(YJDogEntity) as YJDogEntity;
               if(_loc5_ && _loc5_.isDie == false && _loc5_.userVo.parent == this.userVo)
               {
                  if(_loc5_.hasReleaseSkill == false && _loc5_.isDog == true)
                  {
                     this.takeSecretSkillToSummon(_loc5_);
                     _loc4_ = _loc5_.getSkillConfigVoByAnimationName(param1);
                     if(_loc4_)
                     {
                        _loc7_ = param2.getRealLevel();
                        if(_loc7_ >= CommonConfig.maxSkillLevel)
                        {
                           _loc7_ = CommonConfig.maxSkillLevel;
                        }
                        _loc4_.level = _loc7_;
                        _loc4_.addXPTotal = 0;
                        _loc4_.ringCount = 0;
                        _loc3_ = true;
                        if(param1 != "skillXp2")
                        {
                           if(_loc5_.CurrentState == "skillXp2")
                           {
                              _loc3_ = false;
                           }
                        }
                        if(_loc3_)
                        {
                           _loc6_.SetDirection(this.gameObject.Direction.clone());
                           _loc6_.setPosition(this.gameObject.Position.clone());
                           _loc5_.ToIdle();
                           _loc5_.toAttack(param1,_loc4_);
                        }
                     }
                  }
               }
               _loc8_++;
            }
         }
         _fixedAdditional = 0;
         _isPowerFull = false;
      }
      
      public function ReTakeDog() : void
      {
         var _loc5_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:ManEntity = null;
         var _loc4_:YJDogEntity = null;
         var _loc3_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("dog");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc5_];
            _loc2_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc2_ && _loc2_.userVo && _loc2_.userVo.parent == this.userVo)
            {
               _loc4_ = _loc2_ as YJDogEntity;
               if(_loc4_)
               {
                  _loc1_.visible = true;
                  _loc1_.parentGameObject = this.gameObject;
                  this.gameObject.childrensGameObject.push(_loc1_);
                  _loc4_.ReSetPar(this);
               }
               break;
            }
            _loc5_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:IComponent = null;
         super.doInAdvance(param1);
         this.checkSkill78();
         var _loc3_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         _loc2_ = this.gameObject.getComponent(YuFeng);
         if(_loc3_ && isXuanFeng(_loc3_))
         {
            if(!_loc2_)
            {
               this.gameObject.addComponent(new YuFeng(_loc3_));
            }
         }
         else if(_loc2_)
         {
            this.gameObject.RemoveComponent(_loc2_);
            _loc2_.Destroy();
         }
         if(CurrentState != "skill10")
         {
            if(BuffManager.getIns().getEntityBuffByBuffConfigId(this,21007801))
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this,[21007801]);
            }
         }
      }
      
      private function checkSkill78() : void
      {
         var _loc5_:int = 0;
         var _loc4_:GameObject = null;
         var _loc3_:YJDogEntity = null;
         var _loc2_:SkillConfigVO = this.userVo.configVo.skills["skill7"];
         var _loc1_:SkillConfigVO = this.userVo.configVo.skills["skill8"];
         _loc5_ = 0;
         while(_loc5_ < this.gameObject.childrensGameObject.length)
         {
            _loc4_ = this.gameObject.childrensGameObject[_loc5_];
            _loc3_ = _loc4_.getComponent(YJDogEntity) as YJDogEntity;
            if(_loc3_ && _loc3_.isDie == false)
            {
               if(_loc3_.isDog == false)
               {
                  if(_loc2_)
                  {
                     _loc2_.enabled = false;
                  }
                  if(_loc1_)
                  {
                     _loc1_.enabled = false;
                  }
               }
               else
               {
                  if(_loc2_)
                  {
                     _loc2_.enabled = true;
                  }
                  if(_loc1_)
                  {
                     _loc1_.enabled = true;
                  }
               }
            }
            _loc5_++;
         }
      }
      
      override public function getFixedAdditional(param1:SkillParam) : Number
      {
         return _fixedAdditional;
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:int = 0;
         super.OnSummon(param1);
         var _loc4_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc4_ && _loc4_.userVo)
         {
            _loc4_.userVo.CloneUvoAllProperty(this.userVo);
            _loc4_.userVo.addXpUservo = this.userVo;
            _loc2_ = 0;
            if(_loc4_.userVo.charId == 1700414)
            {
               _loc2_ = this.userVo.level;
               _loc4_.userVo.level = _loc2_;
            }
            if(this.userVo.isPk || this.userVo.isQc || this.userVo.isPvP)
            {
               _loc2_ = 1;
            }
            if(_loc2_ <= 0)
            {
               _loc2_ = 1;
            }
            _loc4_.userVo.isPk = this.userVo.isPk;
            _loc4_.userVo.isQc = this.userVo.isQc;
            _loc4_.userVo.isPvP = this.userVo.isPvP;
            _loc4_.userVo.isPvP2 = this.userVo.isPvP2;
            for each(var _loc3_:SkillConfigVO in _loc4_.userVo.configVo.skills)
            {
               _loc3_.level = _loc2_;
               SimpleTextLog.getIns().log2("技能等级",_loc3_.name,_loc3_.level);
            }
            SimpleTextLog.getIns().log2("m.userVo.allhit=" + _loc4_.userVo.allhit,"m.userVo.allatk=" + _loc4_.userVo.allatk,"m.userVo.allcritical=" + _loc4_.userVo.allcritical,"m.userVo.alldodge=" + _loc4_.userVo.alldodge,"m.userVo.allguardian=" + _loc4_.userVo.allguardian,"m.userVo.allhpMax=" + _loc4_.userVo.allhpMax,"m.userVo.alllucky=" + _loc4_.userVo.alllucky,"m.userVo.allmpMax=" + _loc4_.userVo.allmpMax,"m.userVo.allphyDef=" + _loc4_.userVo.allphyDef,"m.userVo.allreHP=" + _loc4_.userVo.allreHP,"m.userVo.allreMP=" + _loc4_.userVo.allreMP,"m.userVo.alltoughness=" + _loc4_.userVo.alltoughness);
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "effect_xp_1")
         {
            _xp1body = param2;
         }
      }
      
      override public function toWushuan() : void
      {
         super.toWushuan();
         if(_xp1body && _xp1body.deleted == false)
         {
            _xp1body.Velocity = Vector2D.zero;
            _xp1body = null;
         }
         var _loc1_:int = -100000;
         UserVO(this.userVo).UpdatePower(_loc1_);
      }
      
      private function takeSecretSkillToSummon(param1:CharEntity) : void
      {
         var _loc8_:int = 0;
         var _loc5_:CheatVO = null;
         _loc8_ = 0;
         _loc5_ = null;
         SimpleTextLog.getIns().log2("狗》》=========================");
         param1.userVo.secretSkillTag = 3;
         var _loc4_:SkillConfigVO = this.getSkillConfigVoByAnimationName("skill7");
         var _loc7_:SkillParam = new SkillParam();
         _loc7_.skillConfig = _loc4_;
         _loc7_.skillConfigToSecret = _loc4_;
         this.checkTakeSecretSkill(_loc7_,3);
         var _loc3_:SkillConfigVO = this.getSkillConfigVoByAnimationName("skill8");
         var _loc2_:SkillParam = new SkillParam();
         _loc2_.skillConfig = _loc3_;
         _loc2_.skillConfigToSecret = _loc3_;
         this.checkTakeSecretSkill(_loc2_,3);
         var _loc6_:Object = {};
         if(_loc7_.takeSecretSkills)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc7_.takeSecretSkills.length)
            {
               _loc5_ = _loc7_.takeSecretSkills[_loc8_];
               if(_loc5_.custom.skillId)
               {
                  if(!_loc6_[_loc5_.custom.skillId])
                  {
                     _loc6_[_loc5_.custom.skillId] = {};
                  }
                  _loc6_[_loc5_.custom.skillId][_loc5_.id] = {
                     "equip":1,
                     "id":_loc5_.id
                  };
               }
               _loc8_++;
            }
         }
         if(_loc2_.takeSecretSkills)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc2_.takeSecretSkills.length)
            {
               _loc5_ = _loc2_.takeSecretSkills[_loc8_];
               if(_loc5_.custom.skillId)
               {
                  if(!_loc6_[_loc5_.custom.skillId])
                  {
                     _loc6_[_loc5_.custom.skillId] = {};
                  }
                  _loc6_[_loc5_.custom.skillId][_loc5_.id] = {
                     "equip":1,
                     "id":_loc5_.id
                  };
               }
               _loc8_++;
            }
         }
         UserVO(param1.userVo).updateSecretSkill(_loc6_);
         SimpleTextLog.getIns().log2("《《=======================狗");
      }
   }
}

