package prefabs.scripts.roles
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
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.YJDogEntity;
   import prefabs.scripts.roles.yjs.YuFeng;
   
   public class YJ extends ManEntity
   {
      
      private var _fixedAdditional:Number;
      
      private var _isPowerFull:Boolean;
      
      private var _xp1body:RigidBody;
      
      private var _skill12CurrTime:Number = 0;
      
      private var _skill12PressKey:String;
      
      private var _skill12MaxTimes:Array = [0,0.6666666666666666,1.3333333333333333,1.6666666666666667];
      
      public function YJ(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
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
            if(!(ActionState.isAttack(this.CurrentState) || ActionState.isAttack2(this.CurrentState) || ActionState.isAttack(_loc5_.skillConfig.actionName) || ActionState.isAttack2(_loc5_.skillConfig.actionName) || CurrentState == "skill3" || CurrentState == "skill5" || CurrentState == "skill9" || param2.skillConfig.isWing))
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
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = super.getOtherBuff(param1);
         var _loc3_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc3_ && _loc3_.id == 1304010)
         {
            _loc5_ = _loc3_.getRealLevel();
            if(_loc5_ >= CommonConfig.maxSkillLevel)
            {
               _loc5_ = CommonConfig.maxSkillLevel;
            }
            if(!_loc2_)
            {
               _loc2_ = [];
            }
            if(_loc3_.level < 1)
            {
               _loc3_.level = 1;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc3_.buffId.length)
            {
               _loc2_.push(_loc3_.buffId[_loc4_] * 100 + (int((_loc5_ - 1) / 1000 + 1)));
               _loc4_++;
            }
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
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         var _loc6_:String = _skill12PressKey;
         if(this.userVo.isRobot && _skill12PressKey == "skill12")
         {
            _loc6_ = "skill1";
            param1 = true;
         }
         if(_loc6_ == "skill1" && param1 || _loc6_ == "skill2" && param2 || _loc6_ == "skill3" && param3 || _loc6_ == "skill4" && param4 || _loc6_ == "skill5" && param5)
         {
            if(CurrentState == "skill12")
            {
               toSkill2_1();
            }
         }
      }
      
      private function toSkill2_1() : void
      {
         var _loc16_:int = 0;
         var _loc15_:GameObject = null;
         var _loc10_:YJDogEntity = null;
         var _loc9_:SkillConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc18_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:SkillConfigVO = null;
         var _loc7_:SkillConfigVO = null;
         var _loc14_:SkillConfigVO = null;
         var _loc11_:Boolean = false;
         var _loc8_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:Boolean = false;
         if(!this.getSkillConfigVo(_skill12PressKey))
         {
            return;
         }
         var _loc17_:String = "skill12";
         _loc16_ = 0;
         while(_loc16_ < this.gameObject.childrensGameObject.length)
         {
            _loc15_ = this.gameObject.childrensGameObject[_loc16_];
            _loc10_ = _loc15_.getComponent(YJDogEntity) as YJDogEntity;
            if(_loc10_ && _loc10_.isDie == false && _loc10_.userVo.parent == this.userVo)
            {
               if(_loc10_.hasReleaseSkill == false && _loc10_.isDog == true)
               {
                  _loc4_ = 1104310;
                  _loc12_ = _skill12MaxTimes.length - 2;
                  while(_loc12_ >= 0)
                  {
                     if(this._skill12CurrTime >= _skill12MaxTimes[_loc12_])
                     {
                        break;
                     }
                     _loc12_--;
                  }
                  SimpleTextLog.getIns().log2("skcid=",_loc4_ + _loc12_);
                  _loc3_ = this.getSkillConfigVo(_skill12PressKey).buffLevel;
                  _loc18_ = this.getSkillConfigVo(_skill12PressKey).level;
                  _loc1_ = [];
                  for each(var _loc2_:SkillConfigVO in _loc10_.manConfig.skills)
                  {
                     _loc1_.push(_loc2_);
                     if(_loc2_.id == _loc4_ + _loc12_)
                     {
                        _loc9_ = _loc2_;
                     }
                     if(_loc2_.id == _loc4_ + 1)
                     {
                        _loc6_ = _loc2_;
                     }
                     else if(_loc2_.id == _loc4_ + 2)
                     {
                        _loc7_ = _loc2_;
                     }
                     _loc2_.level = _loc18_;
                     _loc2_.buffLevel = _loc3_;
                  }
                  SimpleTextLog.getIns().log2("skc2=,j=",_loc9_.id,_loc12_);
                  if(_loc9_ && _loc12_ > 0)
                  {
                     _loc14_ = _loc9_.clone();
                     _loc11_ = this.getMpEnough(_loc9_);
                     if(_loc12_ == 2 && !_loc11_)
                     {
                        _loc11_ = this.getMpEnough(_loc6_);
                        if(_loc11_)
                        {
                           _loc9_ = _loc6_;
                           _loc12_--;
                        }
                     }
                     if(_loc11_)
                     {
                        this.consumeMP(_loc9_);
                        _loc8_ = 1104320 + _loc12_;
                        _loc13_ = 0;
                        while(_loc13_ < _loc1_.length)
                        {
                           if(_loc1_[_loc13_].id == _loc8_)
                           {
                              _loc9_ = _loc1_[_loc13_];
                              break;
                           }
                           _loc13_++;
                        }
                     }
                  }
                  if(_loc9_ && this.getSkillConfigVo(_skill12PressKey))
                  {
                     _loc9_.addXPTotal = 0;
                     _loc9_.ringCount = 0;
                     this.takeSecretSkillToSummon(_loc10_,_loc9_);
                     _loc5_ = true;
                     if(_loc17_ != "skillXp2")
                     {
                        if(_loc10_.CurrentState == "skillXp2")
                        {
                           _loc5_ = false;
                        }
                     }
                     if(_loc5_)
                     {
                        _loc15_.setPosition(this.gameObject.Position.clone());
                        _loc10_.ToIdle();
                        _loc10_.toAttack(_loc17_,_loc9_);
                     }
                  }
               }
            }
            _loc16_++;
         }
         this.ToPlay("skill12_1");
      }
      
      private function consumeMP(param1:SkillConfigVO) : void
      {
         var _loc7_:Number = NaN;
         var _loc4_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc3_:int = -getMp(param1);
         var _loc5_:Number = 0;
         var _loc2_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < this.buff_skill_consume_mp.length)
         {
            _loc4_ = this.buff_skill_consume_mp[_loc6_];
            if(_loc4_.config.validSkills && _loc4_.config.validSkills.length > 0)
            {
               if(_loc4_.config.validSkills.indexOf(String(param1.id)) > -1)
               {
                  _loc5_ += _loc4_.value;
               }
            }
            else
            {
               _loc2_ += _loc4_.value;
            }
            _loc6_++;
         }
         if(_loc5_ != 0)
         {
            _loc7_ = _loc5_ + _loc2_;
         }
         else
         {
            _loc7_ = _loc2_;
         }
         if(isNaN(_loc7_) == false)
         {
            _loc3_ *= 1 + _loc7_;
         }
         this.userVo.updateMp(_loc3_,false,"toattack12");
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:String = CurrentState;
         super.ToAttack(param1,param2);
         if(_loc3_ != CurrentState && CurrentState == "skill12")
         {
            _skill12CurrTime = 0;
            _skill12PressKey = param1;
         }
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
         if(CurrentState == "skill7" || CurrentState == "skill8" || CurrentState == "skillXp2")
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
         if(param1 == "skill7")
         {
            playSound("skill7_b");
         }
         else if(param1 == "skill8")
         {
            playSound("skill8_b");
         }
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
            if(BuffManager.getIns().getEntityBuffByBuffConfigId(this,21010901))
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this,[21010901]);
            }
         }
         if(CurrentState == "skill12")
         {
            _skill12CurrTime += param1;
            _skill12CurrTime = Math.round(_skill12CurrTime * 10000) / 10000;
            if(_skill12CurrTime >= _skill12MaxTimes[_skill12MaxTimes.length - 1] || this.userVo.isRobot)
            {
               HandSkillKeyUp(true,true,true,true,true);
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
            if(_loc4_.userVo.charId == 2054)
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
         var _loc1_:String = this.CurrentState;
         super.toWushuan();
         if(_xp1body && _xp1body.deleted == false)
         {
            _xp1body.Velocity = Vector2D.zero;
            _xp1body = null;
         }
         if(this.CurrentState != _loc1_ && _loc1_ == "skill12")
         {
            this.toSkill2_1();
         }
      }
      
      private function takeSecretSkillToSummon(param1:CharEntity, param2:SkillConfigVO = null) : void
      {
         var _loc11_:int = 0;
         var _loc7_:CheatVO = null;
         _loc11_ = 0;
         _loc7_ = null;
         _loc11_ = 0;
         _loc7_ = null;
         SimpleTextLog.getIns().log2("狗》》=========================");
         param1.userVo.secretSkillTag = 3;
         var _loc6_:SkillConfigVO = this.getSkillConfigVoByAnimationName("skill7");
         var _loc10_:SkillParam = new SkillParam();
         _loc10_.skillConfig = _loc6_;
         _loc10_.skillConfigToSecret = _loc6_;
         this.checkTakeSecretSkill(_loc10_,3);
         var _loc5_:SkillConfigVO = this.getSkillConfigVoByAnimationName("skill8");
         var _loc4_:SkillParam = new SkillParam();
         _loc4_.skillConfig = _loc5_;
         _loc4_.skillConfigToSecret = _loc5_;
         this.checkTakeSecretSkill(_loc4_,3);
         var _loc3_:SkillConfigVO = this.getSkillConfigVoByAnimationName("skill12");
         var _loc9_:SkillParam = new SkillParam();
         _loc9_.skillConfig = _loc3_;
         _loc9_.skillConfigToSecret = _loc3_;
         this.checkTakeSecretSkill(_loc9_,3);
         var _loc8_:Object = {};
         if(_loc10_.takeSecretSkills)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc10_.takeSecretSkills.length)
            {
               _loc7_ = _loc10_.takeSecretSkills[_loc11_];
               if(_loc7_.custom.skillId)
               {
                  if(!_loc8_[_loc7_.custom.skillId])
                  {
                     _loc8_[_loc7_.custom.skillId] = {};
                  }
                  _loc8_[_loc7_.custom.skillId][_loc7_.id] = {
                     "equip":1,
                     "id":_loc7_.id
                  };
               }
               _loc11_++;
            }
         }
         if(_loc4_.takeSecretSkills)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc4_.takeSecretSkills.length)
            {
               _loc7_ = _loc4_.takeSecretSkills[_loc11_];
               if(_loc7_.custom.skillId)
               {
                  if(!_loc8_[_loc7_.custom.skillId])
                  {
                     _loc8_[_loc7_.custom.skillId] = {};
                  }
                  _loc8_[_loc7_.custom.skillId][_loc7_.id] = {
                     "equip":1,
                     "id":_loc7_.id
                  };
               }
               _loc11_++;
            }
         }
         if(_loc9_.takeSecretSkills)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc9_.takeSecretSkills.length)
            {
               _loc7_ = _loc9_.takeSecretSkills[_loc11_];
               if(_loc7_.custom.skillId)
               {
                  if(!_loc8_[_loc7_.custom.skillId])
                  {
                     _loc8_[_loc7_.custom.skillId] = {};
                  }
                  _loc8_[_loc7_.custom.skillId][_loc7_.id] = {
                     "equip":1,
                     "id":_loc7_.id
                  };
               }
               if(param2)
               {
                  if(!_loc8_[param2.id])
                  {
                     _loc8_[param2.id] = {};
                  }
                  _loc8_[param2.id][_loc7_.id] = {
                     "equip":1,
                     "id":_loc7_.id
                  };
               }
               _loc11_++;
            }
         }
         UserVO(param1.userVo).updateSecretSkill(_loc8_);
         SimpleTextLog.getIns().log2("《《=======================狗");
      }
      
      override public function getSecretSkillRangeBuff(param1:SkillParam, param2:int) : Array
      {
         var _loc11_:int = 0;
         var _loc7_:CheatVO = null;
         var _loc8_:Object = null;
         var _loc6_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         _loc9_ = 0;
         _loc4_ = 0;
         var _loc5_:Array = [];
         var _loc3_:Array = param1.takeSecretSkills || [];
         SimpleTextLog.getIns().log2("skills=",_loc3_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc11_];
            _loc8_ = _loc7_.custom || {};
            if(_loc8_.skillId == param1.skillConfig.id)
            {
               _loc6_ = [];
               _loc10_ = param1.skillConfig.getRealLevel();
               if(_loc10_ >= CommonConfig.maxSkillLevel)
               {
                  _loc10_ = CommonConfig.maxSkillLevel;
               }
               if(_loc8_.buffRange1 && param2 == 1)
               {
                  _loc8_.buffRange1;
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_.buffRange1.length)
                  {
                     _loc4_ = _loc8_.buffRange1[_loc9_] * 100 + int((_loc10_ - 1) / _loc8_.buffTo1LevInterval[_loc9_]) + 1;
                     _loc5_.push(_loc4_);
                     _loc9_++;
                  }
               }
               else if(_loc8_.buffRange2 && param2 == 2)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_.buffRange2.length)
                  {
                     _loc4_ = _loc8_.buffRange2[_loc9_] * 100 + int((_loc10_ - 1) / _loc8_.buffTo2LevInterval[_loc9_]) + 1;
                     _loc5_.push(_loc4_);
                     _loc9_++;
                  }
               }
            }
            _loc11_++;
         }
         return _loc5_;
      }
      
      override protected function canUpdateDirection() : Boolean
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         var _loc4_:Object = null;
         if(CurrentState == "skill12")
         {
            _loc2_ = this.userVo.getSecretSkillBySkillId(getSkillByAc("skill12").id);
            if(_loc2_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc5_];
                  _loc1_ = int(_loc3_.id);
                  _loc4_ = SecretSkillConfigProxy.getConfigById(_loc1_,false);
                  if(_loc4_ && _loc4_.id == 14121001)
                  {
                     return true;
                  }
                  _loc5_++;
               }
            }
         }
         return super.canUpdateDirection();
      }
      
      override public function ChangeEquipment(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:YJDogEntity = null;
         super.ChangeEquipment(param1);
         _loc4_ = 0;
         while(_loc4_ < this.gameObject.childrensGameObject.length)
         {
            _loc3_ = this.gameObject.childrensGameObject[_loc4_];
            _loc2_ = _loc3_.getComponent(YJDogEntity) as YJDogEntity;
            if(_loc2_ && _loc2_.isDie == false && _loc2_.userVo.parent == this.userVo)
            {
               _loc2_.changeResouce(UserVO(this.userVo).getYJDogOtherMid());
            }
            _loc4_++;
         }
      }
   }
}

