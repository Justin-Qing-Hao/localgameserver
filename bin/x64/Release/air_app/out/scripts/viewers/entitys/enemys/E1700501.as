package viewers.entitys.enemys
{
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.EntityBase;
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
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.bjs.JianRuoPanShi;
   import prefabs.scripts.roles.bjs.MengGong;
   
   public class E1700501 extends ManEntity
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
      
      public function E1700501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         manConfig.runSpeed = 300;
         this._runSpeed = manConfig.runSpeed;
         super.Awake();
      }
      
      override protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:int = 0;
         if(param1 == "skill5_1")
         {
            _loc2_ = this.getSkillByAc("skill5");
            if(_loc2_.subs && _loc2_.subs.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.subs.length)
               {
                  _loc2_.subs[_loc3_].level = _loc2_.level;
                  _loc3_++;
               }
            }
            return _loc2_.subs[0];
         }
         return super.getSkillConfigVo(param1);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc3_:String = getRealSkillAc(param1);
         if(isInAttacking)
         {
            _loc3_ = getRealSkillAc(param1);
            if(CurrentState == "skill10" && _loc3_ == "skill10" && this._animator.currentFrame >= 10)
            {
               _loc4_ = getSkillConfigVo(param1).subs[0];
               _loc3_ = "skill10_1";
               toAttack(_loc3_,_loc4_);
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
      
      private function toskillXp1_1() : void
      {
         toAttack("skillXp1_1",getSkillByAc("skillXp1").subs[0]);
         BuffManager.getIns().removeEntityBuffByBuffId(this,[21002001]);
      }
      
      override protected function getSkillByAc(param1:String) : SkillConfigVO
      {
         if(param1 == "skillXp1_1")
         {
            param1 = "skillXp1";
         }
         return super.getSkillByAc(param1);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:BuffEffectEntity = null;
         var _loc4_:Array = null;
         _loc11_ = 0;
         var _loc7_:Object = null;
         var _loc3_:int = 0;
         var _loc9_:Object = null;
         var _loc6_:CheatVO = null;
         var _loc8_:String = null;
         super.toAttack(param1,param2);
         if(param2.subs && param2.subs.length > 0)
         {
            _loc11_ = 0;
            while(_loc11_ < param2.subs.length)
            {
               param2.subs[_loc11_].level = param2.level;
               _loc11_++;
            }
         }
         if(CurrentState == "skillXp1" || CurrentState == "skillXp1_1")
         {
            _loc10_ = 0;
            while(_loc10_ < this.gameObject.Display.numChildren)
            {
               _loc5_ = this.gameObject.Display.getChildAt(_loc10_) as BuffEffectEntity;
               if(_loc5_)
               {
                  _loc5_.visible = false;
               }
               _loc10_++;
            }
         }
         if(CurrentState == "skill6")
         {
            _loc4_ = this.userVo.getSecretSkillBySkillId(param2.id);
            if(_loc4_)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc4_.length)
               {
                  _loc7_ = _loc4_[_loc11_];
                  _loc3_ = int(_loc7_.id);
                  _loc9_ = SecretSkillConfigProxy.getConfigById(_loc3_,false);
                  if(_loc9_)
                  {
                     _loc6_ = new CheatVO();
                     _loc6_.build(_loc9_,_loc7_.level,param2.getRealLevel());
                     if(_loc6_.custom && _loc6_.custom.timeScale > 0)
                     {
                        _skill6Scale = _loc6_.custom.timeScale;
                        _loc8_ = this.userVo.Id + "_" + 1 + "_+skillid=" + param2.id.toString() + "_skill6_0";
                        skill6_0 = GameObject.FindGameObjectByName(_loc8_);
                        break;
                     }
                  }
                  _loc11_++;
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
         var _loc10_:* = null;
         var _loc6_:AIControl = null;
         var _loc3_:Boolean = false;
         var _loc5_:Rectangle = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc11_:Vector2D = null;
         var _loc19_:RigidBody = null;
         var _loc16_:RigidBody = null;
         var _loc9_:IComponent = null;
         var _loc14_:IComponent = null;
         var _loc2_:SkillEntity = null;
         _loc5_ = null;
         _loc7_ = 0;
         var _loc4_:Array = null;
         var _loc13_:Vector2D = null;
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
               if(_skill6CurrTime >= 0.16666666666666666)
               {
                  _loc6_ = this.gameObject.getComponent(AIControl) as AIControl;
                  if(_loc6_)
                  {
                     _loc6_.ClearCurrentAI();
                  }
                  toAttack("skill6_1",getSkillConfigVo(_skill6PressKey).subs[1]);
               }
            }
            else if(_skill6CurrTime >= _skill6MaxTime)
            {
               _skill6CurrTime = _skill6MaxTime;
               HandSkillKeyUp(true,true,true,true,true);
            }
         }
         else if(CurrentState == "skillXp1")
         {
            if(!_noCamps)
            {
               _noCamps = GameObject.FindGameObjectsByNoCampId(this.userVo.campId);
            }
            _loc3_ = false;
            _loc5_ = new Rectangle(this.gameObject.Position.x - 200,0,400,1000);
            _loc7_ = 0;
            while(_loc7_ < _noCamps.length)
            {
               if(_loc5_.containsPoint(new Point(_noCamps[_loc7_].Position.x,_noCamps[_loc7_].y)))
               {
                  _loc3_ = true;
                  break;
               }
               _loc7_++;
            }
            if(!_loc3_)
            {
               _loc7_ = 0;
               if(_loc7_ < _noCamps.length)
               {
                  _loc11_ = Vector2D.right;
                  if(_noCamps[_loc7_].Position.x < this.GetPosition().x)
                  {
                     _loc11_.x = -1;
                  }
                  this.ToWalk(_loc11_);
               }
            }
         }
         var _loc18_:String = this.userVo.Id + "_2_+skillid=1105040" + "_skill4_2";
         var _loc15_:String = this.userVo.Id + "_2_+skillid=1105040" + "_skill4_3";
         var _loc12_:GameObject = GameObject.FindGameObjectByName(_loc18_);
         var _loc8_:GameObject = GameObject.FindGameObjectByName(_loc15_);
         if(_loc8_ && _loc12_)
         {
            _loc19_ = _loc12_.getComponent(RigidBody) as RigidBody;
            _loc16_ = _loc8_.getComponent(RigidBody) as RigidBody;
            _loc19_.Velocity = _loc16_.Velocity;
         }
         var _loc17_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         _loc9_ = this.gameObject.getComponent(JianRuoPanShi);
         if(_loc17_ && isPanShi(_loc17_))
         {
            if(!_loc9_)
            {
               this.gameObject.addComponent(new JianRuoPanShi(_loc17_,this.userVo.isPvP));
            }
         }
         else if(_loc9_)
         {
            this.gameObject.RemoveComponent(_loc9_);
            _loc9_.Destroy();
         }
         _loc14_ = this.gameObject.getComponent(MengGong);
         if(_loc17_ && isMengGong(_loc17_))
         {
            if(!_loc14_)
            {
               this.gameObject.addComponent(new MengGong(_loc17_,this.userVo as UserVO));
            }
         }
         else if(_loc14_)
         {
            this.gameObject.RemoveComponent(_loc14_);
            _loc14_.Destroy();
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
                        return;
                     }
                     _loc7_++;
                  }
               }
            }
         }
         if(CurrentState != "skill10")
         {
            _loc4_ = [15000901,8300301,8300401,8300501];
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
               _loc13_ = this.gameObject.Position.clone();
               skill10Hb = new RigidBody("kc",_loc13_);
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
         var _loc4_:AIControl = null;
         var _loc3_:SkillConfigVO = null;
         var _loc2_:String = null;
         var _loc1_:String = CurrentState;
         if(CurrentState == "skillXp1")
         {
            toWushuan();
            return;
         }
         super.onAnimationPlayCompleteAfter();
         if(_loc1_ == "skill10")
         {
            _loc4_ = this.gameObject.getComponent(AIControl) as AIControl;
            if(_loc4_)
            {
               _loc4_.ClearCurrentAI();
            }
            _loc3_ = getSkillConfigVo("skill10").subs[0];
            _loc2_ = "skill10_1";
            toAttack(_loc2_,_loc3_);
         }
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
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param2.id == 1205110 || param2.id == 1205111)
         {
            _loc5_ = Number(param2.custom.panShiSkillXP1HurtHpPer);
            _loc3_ = Number(param2.custom.panShiSkillXP1Additional);
            _loc4_ = Number(param2.custom.panShiSkillXP1AdditionalMax);
            _loc6_ = (1 - param1) / _loc5_;
            _loc3_ = _loc6_ * _loc3_;
            if(_loc3_ >= _loc4_)
            {
               _loc3_ = _loc4_;
            }
            _loc6_ = MathUtils.decimal(_loc6_,2);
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
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         var _loc4_:BuffConfigVO = null;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this._buff_fang_shangs.length)
         {
            _loc5_ = this._buff_fang_shangs[_loc6_];
            _loc4_ = _loc5_.config;
            if(_loc4_ && _loc4_.type == 152)
            {
               _loc3_ = this.userVo.allphyDef * (2 + this.getSkillByAc("skill10").level * 0.1) * SkillParam(param2).skillConfig.skillDefault;
            }
            _loc6_++;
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
   }
}

