package prefabs.scripts.roles
{
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.UserVO;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.bjs.JianRuoPanShi;
   import prefabs.scripts.roles.bjs.MengGong;
   
   public class Bj extends ManEntity
   {
      
      private var _skill6MaxTime:Number = 1.3333333333333333;
      
      private var _skill6_1MaxTime:Number = 0.6333333333333333;
      
      private var _skillPassive1Buff:Array = [8021301];
      
      private var _skill6PressKey:String;
      
      private var _currentSkillPassive:SkillConfigVO;
      
      private var _skill6:SkillConfigVO;
      
      private var _skill6CurrTime:Number = 0;
      
      private var _noCamps:Vector.<GameObject>;
      
      private var _hasSkillPassive1:Boolean;
      
      private var skill10Hb:RigidBody;
      
      private var skill6_0:GameObject;
      
      private var _skill6Scale:Number = 0;
      
      private var _skc10_cd:Vector.<Number>;
      
      private var _skc10_pkCD:Vector.<Number>;
      
      private var _skc10_worldBossCD:Vector.<Number>;
      
      private var _skill4_2s:Array = [];
      
      private var _skill4_3s:Array = [];
      
      private var _state10Frame:int;
      
      private var _manFrameControl:ManFrameControl;
      
      public function Bj(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc11_:Vector.<SkillConfigVO> = undefined;
         var _loc10_:int = 0;
         var _loc3_:Vector.<SkillConfigVO> = undefined;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc13_:int = 0;
         var _loc12_:SkillConfigVO = null;
         super.Awake();
         this._manFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
         var _loc6_:SkillConfigVO = getSkillByAc("skill10");
         if(_loc6_)
         {
            _loc6_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc6_.id,false);
            _skc10_cd = _loc6_.cd.concat();
            _skc10_pkCD = _loc6_.pkCD.concat();
            _skc10_worldBossCD = _loc6_.worldBossCD.concat();
         }
         var _loc4_:Array = [];
         for each(var _loc2_:SkillConfigVO in this.userVo.configVo.skills)
         {
            _loc4_.push(_loc2_);
            _loc11_ = _loc2_.subs;
            if(_loc11_ && _loc11_.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc11_.length)
               {
                  _loc4_.push(_loc11_[_loc10_]);
                  _loc3_ = _loc11_[_loc10_].subs;
                  if(_loc3_ && _loc3_.length > 0)
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc3_.length)
                     {
                        _loc4_.push(_loc3_[_loc9_]);
                        _loc9_++;
                     }
                  }
                  _loc10_++;
               }
            }
         }
         var _loc1_:int = 1105080;
         var _loc5_:Array = [1105081];
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc7_ = int(_loc5_[_loc8_]);
            _loc13_ = 0;
            while(_loc13_ < _loc4_.length)
            {
               _loc12_ = _loc4_[_loc13_];
               if(_loc12_.id == _loc7_)
               {
                  _loc12_.addXpBySkillId = _loc1_;
                  if(!SimpleTextLog.Close)
                  {
                     SimpleTextLog.getIns().log2("技能" + _loc12_.id + "共享保护分的打击次数=" + _loc7_);
                  }
               }
               _loc13_++;
            }
            _loc8_++;
         }
      }
      
      override protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:int = 0;
         if(param1 == "skill5_1")
         {
            _loc3_ = this.getSkillByAc("skill5");
            if(_loc3_.subs && _loc3_.subs.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.subs.length)
               {
                  _loc3_.subs[_loc4_].level = _loc3_.level;
                  _loc4_++;
               }
            }
            return _loc3_.subs[0];
         }
         return super.getSkillConfigVo(param1);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:String = getRealSkillAc(param1);
         if(isInAttacking)
         {
            _loc3_ = getRealSkillAc(param1);
            if(CurrentState == "skill10" && _loc3_ == "skill10" && this._animator.currentFrame >= 10)
            {
               toskill10_1();
               return;
            }
         }
         super.ToAttack(param1,param2);
         if(CurrentState == "skill6" && _loc3_ == "skill6")
         {
            _skill6CurrTime = 0;
            _skill6PressKey = param1;
            _skill6Scale = 0;
            skill6_0 = null;
         }
      }
      
      private function toskill10_1() : void
      {
         var _loc6_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:SkillConfigVO = getSkillByAc("skill10");
         if(!_loc5_)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _loc5_.subs[0];
         _loc4_.data = _loc4_.datas[0];
         var _loc1_:Array = this.userVo.getSecretSkillBySkillId(_loc5_.id);
         if(_loc1_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc6_];
               if(_loc2_)
               {
                  _loc3_ = SecretSkillConfigProxy.getConfigById(_loc2_.id,false);
                  if(_loc3_)
                  {
                     if(!_loc3_.skillAttrT && _loc3_.paramLink)
                     {
                        if(_loc3_.paramLink == "param1")
                        {
                           _loc4_.data = _loc4_.datas[1];
                        }
                     }
                  }
               }
               _loc6_++;
            }
         }
         _loc4_.parent = _loc5_;
         toAttack("skill10_1",_loc4_);
      }
      
      private function toskillXp1_1() : void
      {
         toAttack("skillXp1_1",getSkillByAc("skillXp1").subs[0]);
         BuffManager.getIns().removeEntityBuffByBuffId(this,[21002001]);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc6_:Boolean = false;
         var _loc11_:int = 0;
         var _loc8_:SkillConfigVO = null;
         var _loc16_:SkillConfigVO = null;
         var _loc12_:int = 0;
         var _loc17_:int = 0;
         var _loc4_:BuffEffectEntity = null;
         var _loc10_:int = 0;
         var _loc14_:GameObject = null;
         var _loc3_:Array = null;
         _loc12_ = 0;
         var _loc7_:Object = null;
         var _loc13_:int = 0;
         var _loc9_:Object = null;
         var _loc5_:CheatVO = null;
         var _loc15_:String = null;
         if(param1 == "skill8")
         {
            if(_manFrameControl)
            {
               _loc6_ = _manFrameControl.getKeyS();
            }
            _loc11_ = param2.getRealLevel();
            if(_loc11_ >= CommonConfig.maxSkillLevel)
            {
               _loc11_ = CommonConfig.maxSkillLevel;
            }
            if(_loc6_)
            {
               param1 = "skill8";
               param2.subs[0].parent = param2;
               param2.subs[0].level = _loc11_;
               param2.subs[0].addXPTotal = 0;
               param2.subs[0].ringCount = 0;
               _loc16_ = param2;
               param2 = param2.subs[0];
               if(param2.subs)
               {
                  for each(_loc8_ in param2.subs)
                  {
                     _loc8_.level = _loc11_;
                     _loc8_.addXPTotal = 0;
                     _loc8_.ringCount = 0;
                  }
               }
               if(_loc16_)
               {
                  this.calCd(_loc16_,param1);
               }
            }
         }
         super.toAttack(param1,param2);
         if(param2.subs && param2.subs.length > 0)
         {
            _loc12_ = 0;
            while(_loc12_ < param2.subs.length)
            {
               param2.subs[_loc12_].level = param2.level;
               _loc12_++;
            }
         }
         if(CurrentState == "skillXp1" || CurrentState == "skillXp1_1")
         {
            _loc17_ = 0;
            while(_loc17_ < this.gameObject.Display.numChildren)
            {
               _loc4_ = this.gameObject.Display.getChildAt(_loc17_) as BuffEffectEntity;
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc17_++;
            }
         }
         if(CurrentState == "skill4")
         {
            _loc10_ = 0;
            while(_loc10_ < this._skill4_2s.length)
            {
               _loc14_ = this._skill4_2s[_loc10_];
               if(_loc14_ && _loc14_.deleted)
               {
                  this._skill4_2s.splice(_loc10_,1);
                  this._skill4_3s.splice(_loc10_,1);
                  break;
               }
               _loc10_++;
            }
         }
         if(CurrentState == "skill6")
         {
            _loc3_ = this.userVo.getSecretSkillBySkillId(param2.id);
            if(_loc3_)
            {
               _loc12_ = 0;
               while(_loc12_ < _loc3_.length)
               {
                  _loc7_ = _loc3_[_loc12_];
                  _loc13_ = int(_loc7_.id);
                  _loc9_ = SecretSkillConfigProxy.getConfigById(_loc13_,false);
                  if(_loc9_)
                  {
                     _loc5_ = new CheatVO();
                     _loc5_.build(_loc9_,_loc7_.level,param2.getRealLevel());
                     if(_loc5_.custom && _loc5_.custom.timeScale > 0)
                     {
                        _skill6Scale = _loc5_.custom.timeScale;
                        _loc15_ = this.userVo.Id + "_" + 1 + "_+skillid=" + param2.id.toString() + "_skill6_0";
                        skill6_0 = GameObject.FindGameObjectByName(_loc15_);
                        break;
                     }
                  }
                  _loc12_++;
               }
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffEffectEntity = null;
         super.onAnimationPlayComplete();
         if(CurrentState != "skillXp1" && CurrentState != "skillXp1_1")
         {
            _loc2_ = 0;
            while(_loc2_ < this.gameObject.Display.numChildren)
            {
               _loc1_ = this.gameObject.Display.getChildAt(_loc2_) as BuffEffectEntity;
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               _loc2_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc9_:* = null;
         var _loc6_:int = 0;
         var _loc10_:GameObject = null;
         var _loc8_:GameObject = null;
         var _loc16_:RigidBody = null;
         var _loc14_:RigidBody = null;
         var _loc11_:IComponent = null;
         var _loc13_:IComponent = null;
         var _loc2_:SkillEntity = null;
         var _loc5_:Rectangle = null;
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc12_:Vector2D = null;
         _loc4_ = null;
         _loc4_ = null;
         var _loc15_:SkillConfigVO = null;
         var _loc3_:SkillConfigVO = null;
         super.doInAdvance(param1);
         if(CurrentState == "skill6")
         {
            if(_skill6Scale > 0)
            {
               this._animator.advanceTime(param1 * _skill6Scale);
               if(skill6_0)
               {
                  skill6_0.advanceTime(param1 * _skill6Scale);
               }
               _skill6CurrTime += param1 * _skill6Scale;
            }
            _skill6CurrTime += param1;
            if(this.userVo.isRobot)
            {
               if(_skill6CurrTime >= _skill6MaxTime - 0.1)
               {
                  toAttack("skill6_2",getSkillConfigVo(_skill6PressKey).subs[1]);
               }
            }
            else if(_skill6CurrTime >= _skill6MaxTime)
            {
               _skill6CurrTime = _skill6MaxTime;
               HandSkillKeyUp(true,true,true,true,true);
            }
         }
         if(_skill4_2s.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < this._skill4_2s.length)
            {
               _loc10_ = this._skill4_2s[_loc6_];
               _loc8_ = this._skill4_3s[_loc6_];
               if(_loc8_ && _loc10_)
               {
                  _loc16_ = _loc10_.getComponent(RigidBody) as RigidBody;
                  _loc14_ = _loc8_.getComponent(RigidBody) as RigidBody;
                  if(_loc16_ && _loc14_)
                  {
                     _loc16_.Velocity = _loc14_.Velocity;
                  }
                  else if(this._skill4_2s.length == 1)
                  {
                     this._skill4_2s.length = 0;
                     this._skill4_3s.length = 0;
                  }
               }
               _loc6_++;
            }
         }
         _loc15_ = getSkillConfigVo(ActionState.SkillPassive);
         _loc11_ = this.gameObject.getComponent(JianRuoPanShi);
         if(_loc15_ && isPanShi(_loc15_))
         {
            if(!_loc11_)
            {
               this.gameObject.addComponent(new JianRuoPanShi(_loc15_,this.userVo.isPvP));
            }
         }
         else if(_loc11_)
         {
            this.gameObject.RemoveComponent(_loc11_);
            _loc11_.Destroy();
         }
         _loc13_ = this.gameObject.getComponent(MengGong);
         if(_loc15_ && isMengGong(_loc15_))
         {
            if(!_loc13_)
            {
               this.gameObject.addComponent(new MengGong(_loc15_,this.userVo as UserVO));
            }
         }
         else if(_loc13_)
         {
            this.gameObject.RemoveComponent(_loc13_);
            _loc13_.Destroy();
         }
         ToSkillPassive();
         if(this.userVo.isRobot)
         {
            if(CurrentState == "skillXp1" && this._animator.currentFrame >= 15)
            {
               if(!_noCamps)
               {
                  _noCamps = GameObject.FindGameObjectsByNoCampId(this.userVo.campId);
               }
               _loc2_ = SkillEntity.getByParentAndEffLink(this,"xp1_2");
               if(_loc2_)
               {
                  _loc5_ = new Rectangle(_loc2_.ga.Position.x - 170,0,340,1000);
                  _loc7_ = 0;
                  while(_loc7_ < _noCamps.length)
                  {
                     if(_loc5_.containsPoint(new Point(_noCamps[_loc7_].Position.x,_noCamps[_loc7_].y)))
                     {
                        toWushuan();
                        return;
                     }
                     _loc7_++;
                  }
               }
            }
         }
         if(CurrentState != "skill10")
         {
            _loc4_ = [15000601,8300301,8300401,8300501];
            BuffManager.getIns().removeEntityBuffByBuffId(this,_loc4_);
            if(skill10Hb)
            {
               this.gameObject.RemoveComponent(this.skill10Hb);
               skill10Hb.gameObject = null;
               skill10Hb.Destroy();
               skill10Hb = null;
            }
         }
         else if(CurrentState == "skill10" && this._animator.currentFrame >= 13)
         {
            if(!skill10Hb)
            {
               _state10Frame = 0;
               _loc12_ = this.gameObject.Position.clone();
               skill10Hb = new RigidBody("kc",_loc12_);
               skill10Hb.addCircleCollider(84,0,-72);
               skill10Hb.collisionGroup = this._body.collisionGroup;
               skill10Hb.collisionMask = this._body.collisionMask;
               skill10Hb.allowRotation = false;
               skill10Hb.noTrigger = true;
               skill10Hb.setSensor(true,this._body.sensorGroup,this._body.sensorMask);
               this.gameObject.addComponent(skill10Hb);
               skill10Hb.Awake();
            }
            else
            {
               skill10Hb.position = this.gameObject.Position.clone();
            }
            _state10Frame = _state10Frame + 1;
            if(_state10Frame >= 120)
            {
               toskill10_1();
            }
         }
         if(CurrentState != "skill6")
         {
            _loc4_ = [6014401];
            BuffManager.getIns().removeEntityBuffByBuffId(this,_loc4_);
         }
         if(CurrentState != "skill5")
         {
            _loc4_ = [52001501];
            BuffManager.getIns().removeEntityBuffByBuffId(this,_loc4_);
         }
         _loc15_ = this.getSkillByAc("skill10");
         if(_loc15_)
         {
            _loc3_ = getSkill10Secret_skc();
            if(_loc3_)
            {
               _loc15_.cd = _loc3_.cd;
               _loc15_.pkCD = _loc3_.pkCD;
               _loc15_.worldBossCD = _loc3_.worldBossCD;
            }
            else
            {
               _loc15_.cd = _skc10_cd;
               _loc15_.pkCD = _skc10_pkCD;
               _loc15_.worldBossCD = _skc10_worldBossCD;
            }
         }
      }
      
      private function isPanShi(param1:SkillConfigVO) : Boolean
      {
         return param1.id == 1305110;
      }
      
      private function isMengGong(param1:SkillConfigVO) : Boolean
      {
         return param1.id == 1305210;
      }
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:Number = NaN;
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         var _loc7_:String = _skill6PressKey;
         if(_loc7_ == "skill1" && param1 || _loc7_ == "skill2" && param2 || _loc7_ == "skill3" && param3 || _loc7_ == "skill4" && param4 || _loc7_ == "skill5" && param5)
         {
            if(CurrentState == "skill6")
            {
               _loc6_ = _skill6CurrTime;
               if(_skill6CurrTime >= _skill6_1MaxTime)
               {
                  _skill6CurrTime = _skill6_1MaxTime;
               }
               if(_skill6CurrTime == _skill6_1MaxTime)
               {
                  toAttack("skill6_2",getSkillConfigVo(_loc7_).subs[1]);
               }
               else
               {
                  toAttack("skill6_1",getSkillConfigVo(_loc7_).subs[0]);
               }
            }
         }
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         super.AnimatorPlay(param1);
      }
      
      override public function ToPlayIdle() : void
      {
         super.ToPlayIdle();
      }
      
      override protected function setCurrentState(param1:String) : void
      {
         super.setCurrentState(param1);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(CurrentState == "skillXp1")
         {
            toWushuan();
            return;
         }
         super.onAnimationPlayCompleteAfter();
      }
      
      override public function toWushuan() : void
      {
         if(CurrentState == "skillXp1")
         {
            toskillXp1_1();
            return;
         }
         super.toWushuan();
         this.isWudi();
      }
      
      override protected function getNeedWudiEffect() : Boolean
      {
         if(CurrentState == "skillXp1" || CurrentState == "skillXp1_1" || CurrentState == "skill5_1" || CurrentState == "skillXp2")
         {
            return false;
         }
         return super.getNeedWudiEffect();
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc2_:JianRuoPanShi = null;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         super.onDamage(param1);
         var _loc5_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc5_ && isPanShi(_loc5_))
         {
            _loc2_ = this.gameObject.getComponent(JianRuoPanShi) as JianRuoPanShi;
            if(!_loc2_)
            {
               return;
            }
            if(_loc2_.isPowerFull)
            {
               _loc2_.Release();
            }
            else
            {
               _loc3_ = Math.abs(param1 / this.userVo.hpMax);
               _loc4_ = Math.ceil(_loc3_ * _loc2_.panShiPowerReHurtFactor);
               _loc2_.AddPower(_loc4_);
            }
         }
      }
      
      override public function GetAddDamageByHpPer(param1:Number, param2:SkillConfigVO) : Number
      {
         var _loc5_:String = null;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc7_:Number = NaN;
         if(param2.id == 1205110 || param2.id == 1205111)
         {
            _loc5_ = "";
            if(this.userVo.isPvP || this.userVo.isPk || this.userVo.isQc)
            {
               _loc5_ = "pvp_";
            }
            _loc6_ = Number(param2.custom[_loc5_ + "panShiSkillXP1HurtHpPer"]);
            _loc3_ = Number(param2.custom[_loc5_ + "panShiSkillXP1Additional"]);
            _loc4_ = Number(param2.custom[_loc5_ + "panShiSkillXP1AdditionalMax"]);
            _loc7_ = (1 - param1) / _loc6_;
            _loc3_ = _loc7_ * _loc3_;
            if(_loc3_ >= _loc4_)
            {
               _loc3_ = _loc4_;
            }
            _loc7_ = MathUtils.decimal(_loc7_,2);
            _loc3_ = MathUtils.decimal(_loc3_,2);
            return 1 + _loc3_;
         }
         return 1;
      }
      
      private function ToSkillPassive() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         _hasSkillPassive1 = BuffManager.getIns().getEntityBuffByBuffConfigId(this,this._skillPassive1Buff[0]);
         if(_hasSkillPassive1 && _loc1_ && _loc1_.id != 1305010)
         {
            BuffManager.getIns().removeEntityBuffByBuffId(this,[this._skillPassive1Buff]);
            this._hasSkillPassive1 = false;
         }
         if(!_hasSkillPassive1 && _loc1_ && _loc1_.id == 1305010)
         {
            BuffManager.getIns().createBuffs(this._skillPassive1Buff[0],this.gameObject.getComponent(ManEntity) as ManEntity,this.gameObject.getComponent(ManEntity) as ManEntity);
            _hasSkillPassive1 = true;
         }
      }
      
      override public function GetFansShangByBuff2(param1:EntityBase, param2:*) : Number
      {
         var _loc7_:int = 0;
         var _loc6_:BuffVO = null;
         var _loc4_:BuffConfigVO = null;
         var _loc5_:Number = NaN;
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < this._buff_fang_shangs.length)
         {
            _loc6_ = this._buff_fang_shangs[_loc7_];
            _loc4_ = _loc6_.config;
            if(_loc4_ && _loc4_.type == 152)
            {
               _loc5_ = _loc4_.attributeV1 + this.getSkillByAc("skill10").level * _loc4_.attributeV2;
               _loc5_ = Math.min(_loc5_,_loc4_.attributeV3);
               _loc3_ = this.userVo.allphyDef * _loc5_ * SkillParam(param2).skillConfig.skillDefault;
            }
            _loc7_++;
         }
         SimpleTextLog.getIns().log2("buff152反伤值：" + _loc3_);
         return _loc3_;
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
      
      override protected function getIsTakeSecret(param1:SkillConfigVO) : Object
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Array = [1105050,1105060,1105060,1105080];
         var _loc3_:Array = [1105051,1105061,1105062,1105081];
         if(param1)
         {
            _loc6_ = param1.id;
            _loc5_ = _loc3_.indexOf(_loc6_);
            if(_loc5_ > -1)
            {
               _loc6_ = int(_loc2_[_loc5_]);
            }
            _loc4_ = this.userVo.getSecretSkillBySkillId(_loc6_);
            if(_loc4_)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      private function getSkill10Secret_skc() : SkillConfigVO
      {
         var _loc8_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc4_:* = null;
         var _loc7_:int = this.getSkillByAc("skill10").id;
         var _loc2_:Array = this.userVo.getSecretSkillBySkillId(_loc7_) || [];
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc8_];
            _loc1_ = int(_loc3_.id);
            if(_loc1_ == 15101001)
            {
               _loc5_ = SecretSkillConfigProxy.getConfigById(_loc1_,false);
               if(_loc5_)
               {
                  if(_loc5_.custom && _loc5_.custom != "")
                  {
                     _loc6_ = JSON.parse(_loc5_.custom).s;
                     if(!(_loc6_.secretSkillTag > 0 && _loc6_.secretSkillTag != this.userVo.secretSkillTag))
                     {
                        if(_loc6_.changeSkillId > 0)
                        {
                           return SkillModelManager.getIns().getSkillConfigVOByID(_loc6_.changeSkillId,false);
                        }
                     }
                  }
               }
            }
            _loc8_++;
         }
         return null;
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         super.OnCreateSkill(param1,param2,param3);
         var _loc5_:String = this.userVo.Id + "_2_+skillid=1105040" + "_skill4_2";
         var _loc4_:String = this.userVo.Id + "_2_+skillid=1105040" + "_skill4_3";
         if(param1.name == _loc5_ && param3.next != null)
         {
            _skill4_2s.push(param1);
         }
         else if(param1.name == _loc4_)
         {
            _skill4_3s.push(param1);
         }
      }
   }
}

