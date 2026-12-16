package prefabs.scripts.roles.wjs
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.PropertyName;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.media.SoundChannel;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.ExpConfigVO;
   import models.vo.UserVO;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   
   public class WJ extends ManEntity
   {
      
      private var _skill7CurrTime:Number;
      
      private var _skill7PressKey:String;
      
      private var _skill5PressKey:String;
      
      private var _skill5CurrTime:Number;
      
      private var _skill5MaxTime:Number = 1;
      
      private var _skill5_1MaxTime:Number = 0;
      
      private var _skill5_2MaxTime:Number = 0.36666666666666664;
      
      private var _skill5_3MaxTime:Number = 0.8333333333333334;
      
      private var _skill10CurrTime:Number;
      
      private var _skill10MaxTime:Number = 1;
      
      private var _manFrameControl:ManFrameControl;
      
      private var _hasSkillPassive0:Boolean;
      
      private var _skillPassive0Buff:Array;
      
      private var _hasSkillPassive2:Boolean;
      
      private var _skillPassive2Buff:Array;
      
      private var _addcs:Array = [];
      
      private var _add2cs:Array = [];
      
      private var _skill7consumeMpState:int;
      
      private var _kuileis:Array = [];
      
      private var _skill7RandTime:Number;
      
      private var _skill10RandTime:Number;
      
      private var sound_skill7:SoundChannel;
      
      private var skill5UsePressKey:Boolean = false;
      
      private var _childs2062:Array = [];
      
      private var _skill10PressKey:String;
      
      private var _skill10Cfg:SkillConfigVO;
      
      private var _followBullets:Array = [];
      
      public function WJ(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _manFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
      }
      
      override protected function getSkillByAc(param1:String) : SkillConfigVO
      {
         return super.getSkillByAc(param1);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc6_:SkillConfigVO = null;
         var _loc8_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:int = 0;
         super.OnSummon(param1);
         var _loc7_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc7_ && _loc7_.userVo && _loc7_ is WJKuiLei)
         {
            _loc6_ = getSkillConfigVoByAnimationName("skill3");
            for each(var _loc5_:SkillConfigVO in _loc7_.userVo.configVo.skills)
            {
               _loc8_ = _loc6_.getRealLevel();
               if(_loc8_ >= CommonConfig.maxSkillLevel)
               {
                  _loc8_ = CommonConfig.maxSkillLevel;
               }
               _loc5_.level = _loc8_;
               if(_loc5_.level == 0)
               {
                  _loc5_.level = 1;
               }
            }
            _loc7_.userVo.hpMax = int(_loc7_.userVo.configVo.levelHpMax[_loc5_.level]);
            if(this.userVo.isPvP || this.userVo.isPk || this.userVo.isQc)
            {
               _loc2_ = this.getSkillByAc("skill3").custom;
               _loc7_.userVo.hpMax *= _loc2_.PVPHpQualificationIndex;
            }
            _loc7_.userVo.hp = _loc7_.userVo.hpMax;
            _kuileis.push(param1);
            _loc7_.OnSummonAfter();
         }
         else if(_loc7_ && _loc7_.userVo && _loc7_.userVo.charId == 2062)
         {
            _loc7_.userVo.addXpUservo = this.userVo;
            _loc7_.userVo.CloneUvoProperty(this.userVo);
            _loc3_ = getSkillConfigVoByAnimationName("skill10");
            _loc4_ = _loc3_.getRealLevel();
            _loc7_.userVo.configVo.skills["skill1"].level = _loc4_;
            this.takeSecretSkillToSummon(_loc7_,"skill10");
            this._childs2062.push(_loc7_);
         }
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
         if(param1 == "skill7_1")
         {
            _loc2_ = this.getSkillByAc("skill7");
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
      
      protected function getSkillConfigVo2(param1:String, param2:String) : SkillConfigVO
      {
         var _loc6_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = getSkillConfigVo(param1);
         if(param2 == null)
         {
            param2 = _loc4_.name;
         }
         if(_loc4_.actionName == param2)
         {
            return _loc4_;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.subs.length)
         {
            if(_loc4_.subs[_loc5_].actionName == param2)
            {
               _loc3_ = _loc4_.subs[_loc5_];
               break;
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      override protected function getMp(param1:SkillConfigVO) : int
      {
         if(param1.actionName == "skill7")
         {
            if(_skill7consumeMpState == 1)
            {
               return 0;
            }
         }
         return super.getMp(param1);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc4_:Object = null;
         _skill7consumeMpState = 0;
         var _loc3_:String = getRealSkillAc(param1);
         if(_loc3_ == "skill5")
         {
            _loc4_ = getSkillByAc("skill5").custom;
            if(_loc4_)
            {
               this._skill5MaxTime = _loc4_.skill5MaxTime / 30;
               this._skill5_1MaxTime = _loc4_.skill5_1MaxTime / 30;
               this._skill5_2MaxTime = _loc4_.skill5_2MaxTime / 30;
               this._skill5_3MaxTime = _loc4_.skill5_3MaxTime / 30;
            }
         }
         else if(_loc3_ == "skill10")
         {
         }
         if(this.isInSkill7())
         {
            _skill7consumeMpState = 1;
         }
         super.ToAttack(param1,param2);
         if(CurrentState == "skill5" && _loc3_ == "skill5" && this.skill5UsePressKey)
         {
            _skill5CurrTime = 0;
            _skill5PressKey = param1;
         }
         else if(CurrentState == "skill7" && _loc3_ == "skill7")
         {
            _skill7CurrTime = 0;
            _skill7RandTime = Math.random() * 0.6 + 0.5;
            _skill7PressKey = param1;
            _skill7consumeMpState = 1;
         }
         else if(CurrentState == "skill10" && _loc3_ == "skill10")
         {
            _skill10CurrTime = 0;
            _skill10RandTime = Math.random() * 0.5 + 0.5;
            _skill10PressKey = param1;
         }
      }
      
      private function aaaa() : void
      {
         ToAttack("skill4");
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc5_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:int = 0;
         if(param1 == "skillXp1" || param1 == "skillXp2")
         {
         }
         this.breakSKill6();
         this.breakSKill5();
         if(param1 == "skill9")
         {
            _followBullets.length = 0;
         }
         super.toAttack(param1,param2);
         if(param2.subs && param2.subs.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < param2.subs.length)
            {
               if(param2.subs[_loc5_])
               {
                  param2.subs[_loc5_].level = param2.level;
               }
               _loc5_++;
            }
         }
         if(param2.actionName == "skill7")
         {
            param2.curCd = 0;
            if(!this.sound_skill7)
            {
               sound_skill7 = playLoopSound("skill7_");
            }
         }
         else if(param2.actionName == "skill7_1" || param2.actionName == "skill7_2" || param2.actionName == "skill7_4" || param2.actionName == "skill7_5" || param2.actionName == "skill7_7" || param2.actionName == "skill7_8")
         {
            _loc3_ = getSkillByAc("skill7");
            _loc4_ = _loc3_.level;
            if(_loc4_ >= _loc3_.cd.length)
            {
               _loc4_ = _loc3_.cd.length - 1;
            }
            _loc3_.curCd = _loc3_.cd[_loc4_];
            if(this.userVo.isQc || this.userVo.isPvP)
            {
               _loc4_ = _loc3_.level;
               if(_loc4_ >= _loc3_.pkCD.length)
               {
                  _loc4_ = _loc3_.pkCD.length - 1;
               }
               if(_loc3_.pkCD.length < 1)
               {
                  SimpleTextLog.getIns().log2(param1,"skc7.pkCD.length=0");
                  _loc3_.curCd = 0;
               }
               else
               {
                  _loc3_.curCd = _loc3_.pkCD[_loc4_];
               }
            }
            else if(this.userVo.isFightWorldBoss)
            {
               _loc4_ = _loc3_.level;
               if(_loc4_ >= _loc3_.worldBossCD.length)
               {
                  _loc4_ = _loc3_.worldBossCD.length - 1;
               }
               if(_loc3_.worldBossCD.length < 1)
               {
                  SimpleTextLog.getIns().log2(param1,"skc7.worldBossCD.length=0");
                  _loc3_.curCd = 0;
               }
               else
               {
                  _loc3_.curCd = _loc3_.worldBossCD[_loc4_];
               }
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:IComponent = null;
         var _loc2_:IComponent = null;
         var _loc5_:* = null;
         var _loc7_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc12_:int = 0;
         var _loc8_:CharEntity = null;
         var _loc10_:int = 0;
         var _loc11_:GameObject = null;
         super.doInAdvance(param1);
         var _loc9_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         _loc6_ = this.gameObject.getComponent(WJGong);
         if(_loc9_ && isPassiveGong(_loc9_))
         {
            if(!_loc6_)
            {
               this.gameObject.addComponent(new WJGong(_loc9_,this.userVo as UserVO));
            }
         }
         else if(_loc6_)
         {
            this.gameObject.RemoveComponent(_loc6_);
            _loc6_.Destroy();
         }
         _loc2_ = this.gameObject.getComponent(WJChan);
         if(_loc9_ && isPassiveChan(_loc9_))
         {
            if(!_loc2_)
            {
               this.gameObject.addComponent(new WJChan(_loc9_,this.userVo as UserVO));
            }
         }
         else if(_loc2_)
         {
            this.gameObject.RemoveComponent(_loc2_);
            _loc2_.Destroy();
         }
         ToSkillPassive();
         if(CurrentState == "skill5" && this.skill5UsePressKey)
         {
            _skill5CurrTime += param1;
            if(this.userVo.isRobot)
            {
               if(_skill5CurrTime >= _skill5MaxTime - 0.1)
               {
                  toAttack("skill5_2",getSkillConfigVo(_skill5PressKey).subs[1]);
               }
            }
            else if(_skill5CurrTime >= _skill5MaxTime)
            {
               _skill5CurrTime = _skill5MaxTime;
               HandSkillKeyUp(true,true,true,true,true);
            }
         }
         else if(isInSkill7())
         {
            _skill7CurrTime += param1;
            if(_manFrameControl)
            {
               _loc7_ = _manFrameControl.getKeyW();
               _loc4_ = _manFrameControl.getKeyS();
            }
            if(this.userVo.isRobot)
            {
               if(_skill7CurrTime >= _skill7RandTime)
               {
                  HandSkillKeyUp(true,true,true,true,true);
                  return;
               }
            }
            else if(!GameFrame.activated && (GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer == false))
            {
               HandSkillKeyUp(true,true,true,true,true);
               return;
            }
            if(this.onGround)
            {
               if(this.userVo.isRobot)
               {
                  _loc4_ = true;
               }
               if(_loc7_)
               {
                  if(this.CurrentState != "skill7_3")
                  {
                     this._skill7CurrTime = 0;
                     this.toAttack("skill7_3",getSkillConfigVo2(_skill7PressKey,"skill7_3"));
                  }
               }
               else if(_loc4_)
               {
                  if(this.CurrentState != "skill7")
                  {
                     this._skill7CurrTime = 0;
                     this.toAttack("skill7",getSkillConfigVo2(_skill7PressKey,"skill7"));
                  }
               }
            }
            else
            {
               if(this.userVo.isRobot)
               {
                  _loc4_ = true;
               }
               if(_loc4_)
               {
                  if(this.CurrentState != "skill7_6")
                  {
                     this.removeSkill7();
                     this._skill7CurrTime = 0;
                     this.toAttack("skill7_6",getSkillConfigVo2(_skill7PressKey,"skill7_6"));
                  }
               }
               else if(_loc7_)
               {
                  if(this.CurrentState != "skill7")
                  {
                     this.removeSkill7();
                     this._skill7CurrTime = 0;
                     this.toAttack("skill7",getSkillConfigVo2(_skill7PressKey,"skill7"));
                  }
               }
            }
         }
         else if(CurrentState == "skill10")
         {
            this._skill10CurrTime += param1;
            if(this.userVo.isRobot)
            {
               if(_skill10CurrTime >= _skill10RandTime)
               {
                  HandSkillKeyUp(true,true,true,true,true);
               }
            }
            else if(_skill10CurrTime >= _skill10MaxTime)
            {
               _skill10CurrTime = _skill10MaxTime;
               HandSkillKeyUp(true,true,true,true,true);
            }
         }
         else if(sound_skill7)
         {
            sound_skill7.stop();
            sound_skill7 = null;
         }
         if(!this._skill10Cfg)
         {
            for each(var _loc3_:SkillConfigVO in this.userVo.configVo.skills)
            {
               if(_loc3_ && _loc3_.actionName == "skill10")
               {
                  this._skill10Cfg = _loc3_;
               }
            }
         }
         if(this._skill10Cfg)
         {
            if(this._childs2062.length > 0)
            {
               _loc12_ = 0;
               while(_loc12_ < this._childs2062.length)
               {
                  _loc8_ = this._childs2062[_loc12_];
                  if(_loc8_ && (_loc8_.deleted || _loc8_.isDie))
                  {
                     this._childs2062.splice(_loc12_,1);
                     break;
                  }
                  _loc12_++;
               }
            }
         }
         _loc10_ = 0;
         while(_loc10_ < _followBullets.length)
         {
            _loc11_ = _followBullets[_loc10_];
            if(_loc11_)
            {
               _loc11_.setPositionXY(this.GetPosition().x,this.GetPosition().y);
            }
            _loc10_++;
         }
      }
      
      private function isPassiveChan(param1:SkillConfigVO) : Boolean
      {
         return param1.id == 1306110;
      }
      
      private function isPassiveGong(param1:SkillConfigVO) : Boolean
      {
         return param1.id == 1306210;
      }
      
      private function isPassiveNormal(param1:SkillConfigVO) : Boolean
      {
         return param1.id == 1306010;
      }
      
      private function removeSkill7() : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         var _loc1_:Array = ["0_1_+skillid=1106070_skill7_8","0_5_+skillid=1106070_null","0_5_+skillid=1106076_null","0_1_+skillid=1106076_skill7_8","0_1_+skillid=1106076_skill7_6"];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = GameObject.FindGameObjectByName(_loc1_[_loc3_]);
            if(_loc2_)
            {
               _loc2_.FlagDelete();
               _loc2_.advanceTime(0);
            }
            _loc3_++;
         }
      }
      
      private function isInSkill7() : Boolean
      {
         return CurrentState == "skill7" || CurrentState == "skill7_3" || CurrentState == "skill7_6";
      }
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         var _loc9_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         var _loc10_:String = _skill5PressKey;
         if(_loc10_ == "skill1" && param1 || _loc10_ == "skill2" && param2 || _loc10_ == "skill3" && param3 || _loc10_ == "skill4" && param4 || _loc10_ == "skill5" && param5)
         {
            if(CurrentState == "skill5" && this.skill5UsePressKey)
            {
               if(_skill5CurrTime >= _skill5_3MaxTime)
               {
                  _skill5CurrTime = _skill5_3MaxTime;
               }
               else if(_skill5CurrTime >= _skill5_2MaxTime)
               {
                  _skill5CurrTime = _skill5_2MaxTime;
               }
               else if(_skill5CurrTime >= _skill5_1MaxTime)
               {
                  _skill5CurrTime = _skill5_1MaxTime;
               }
               if(_skill5CurrTime == _skill5_3MaxTime)
               {
                  toAttack("skill5_3",getSkillConfigVo(_loc10_).subs[2]);
               }
               else if(_skill5CurrTime == _skill5_2MaxTime)
               {
                  toAttack("skill5_2",getSkillConfigVo(_loc10_).subs[1]);
               }
               else
               {
                  toAttack("skill5_1",getSkillConfigVo(_loc10_).subs[0]);
               }
            }
         }
         _loc10_ = _skill10PressKey;
         var _loc6_:Boolean = false;
         if(_loc10_ == "skill1" && param1 || _loc10_ == "skill2" && param2 || _loc10_ == "skill3" && param3 || _loc10_ == "skill4" && param4 || _loc10_ == "skill5" && param5)
         {
            _loc6_ = true;
         }
         if(!_loc6_ && this.userVo.isRobot && _loc10_ == "skill10")
         {
            _loc6_ = true;
         }
         if(_loc6_)
         {
            if(CurrentState == "skill10")
            {
               if(_skill10CurrTime >= _skill10MaxTime)
               {
                  _skill10CurrTime = _skill10MaxTime;
               }
               this.ToIdle();
               toAttack("skill10_1",getSkillConfigVo(_loc10_).subs[0]);
            }
         }
         var _loc12_:String = _skill7PressKey;
         var _loc11_:Boolean = false;
         if(_loc12_ == "skill1" && param1 || _loc12_ == "skill2" && param2 || _loc12_ == "skill3" && param3 || _loc12_ == "skill4" && param4 || _loc12_ == "skill5" && param5)
         {
            _loc11_ = true;
         }
         if(!_loc11_ && this.userVo.isRobot && _loc12_ == "skill7")
         {
            if(CurrentState == "skill7" || CurrentState == "skill7_3" || CurrentState == "skill7_6")
            {
               _loc11_ = true;
            }
         }
         if(_loc11_)
         {
            if(CurrentState == "skill7" || CurrentState == "skill7_3" || CurrentState == "skill7_6")
            {
               if(_manFrameControl)
               {
                  _loc9_ = _manFrameControl.getKeyW();
                  _loc7_ = _manFrameControl.getKeyS();
               }
               _loc8_ = 0;
               if(this.onGround)
               {
                  if(CurrentState == "skill7_3")
                  {
                     _loc8_ = 3;
                  }
                  else
                  {
                     _loc8_ = 0;
                  }
               }
               else if(CurrentState == "skill7_6")
               {
                  _loc8_ = 6;
               }
               else
               {
                  _loc8_ = 0;
               }
               this.toa(_loc12_,_loc8_);
            }
         }
      }
      
      private function toa(param1:String, param2:int) : void
      {
         var _loc4_:String = "skill7_";
         var _loc6_:Object = getSkillConfigVo2(param1,param2 == 0 ? "skill7" : _loc4_ + param2).custom;
         var _loc3_:Number = 0;
         var _loc5_:Number = 0;
         if(_loc6_)
         {
            _loc3_ = _loc6_.skill7_1MaxTime / 30;
            _loc5_ = _loc6_.skill7_2MaxTime / 30;
            if(isNaN(_loc3_))
            {
               _loc3_ = _loc6_.skill7_4MaxTime / 30;
               _loc5_ = _loc6_.skill7_5MaxTime / 30;
            }
            if(isNaN(_loc3_))
            {
               _loc3_ = _loc6_.skill7_7MaxTime / 30;
               _loc5_ = _loc6_.skill7_8MaxTime / 30;
            }
         }
         if(_skill7CurrTime >= _loc5_)
         {
            _skill7CurrTime = _loc5_;
         }
         else if(_skill7CurrTime >= _loc3_)
         {
            _skill7CurrTime = _loc3_;
         }
         if(this.userVo.isRobot)
         {
         }
         if(_skill7CurrTime == _loc5_)
         {
            _loc4_ += param2 + 2;
            toAttack(_loc4_,getSkillConfigVo2(param1,_loc4_));
         }
         else if(_skill7CurrTime == _loc3_)
         {
            _loc4_ += param2 + 1;
            toAttack(_loc4_,getSkillConfigVo2(param1,_loc4_));
         }
         playSound("skill7__");
         _skill7consumeMpState = 0;
      }
      
      private function ToSkillPassive() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(!_loc1_)
         {
            return;
         }
         if(!this._skillPassive2Buff)
         {
            if(isPassiveGong(_loc1_))
            {
               this._skillPassive2Buff = _loc1_.custom.myBuffs;
            }
         }
         if(!this._skillPassive0Buff)
         {
            if(isPassiveNormal(_loc1_))
            {
               this._skillPassive0Buff = _loc1_.custom.myBuffs;
            }
         }
         if(this._skillPassive0Buff)
         {
            _hasSkillPassive0 = BuffManager.getIns().getEntityBuffByBuffConfigId(this,this._skillPassive0Buff[0]);
         }
         if(_hasSkillPassive0 && _loc1_ && isPassiveNormal(_loc1_) == false)
         {
            BuffManager.getIns().removeEntityBuffByBuffId(this,this._skillPassive0Buff);
            this._hasSkillPassive0 = false;
         }
         if(!_hasSkillPassive0 && _loc1_ && isPassiveNormal(_loc1_))
         {
            BuffManager.getIns().createBuffs(this._skillPassive0Buff[0],this.gameObject.getComponent(ManEntity) as ManEntity,this.gameObject.getComponent(ManEntity) as ManEntity);
            _hasSkillPassive0 = true;
         }
         if(this._skillPassive2Buff)
         {
            _hasSkillPassive2 = BuffManager.getIns().getEntityBuffByBuffConfigId(this,this._skillPassive2Buff[0]);
         }
         if(_hasSkillPassive2 && _loc1_ && isPassiveGong(_loc1_) == false)
         {
            BuffManager.getIns().removeEntityBuffByBuffId(this,this._skillPassive2Buff);
            this._hasSkillPassive2 = false;
         }
         if(_hasSkillPassive2 && _loc1_ && isPassiveGong(_loc1_) == false)
         {
            BuffManager.getIns().removeEntityBuffByBuffId(this,this._skillPassive2Buff);
            this._hasSkillPassive2 = false;
         }
      }
      
      override public function OnCalDamageBefore(param1:EntityBase) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:Number = NaN;
         var _loc3_:Array = null;
         var _loc4_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc4_ && isPassiveGong(_loc4_))
         {
            _loc5_ = Boolean(BuffManager.getIns().getEntityBuffByBuffConfigId(param1,_loc4_.custom.conditionBuffId));
            if(_loc5_)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc4_.custom.effect.length)
               {
                  _loc2_ = Number(_loc4_.custom.effect[_loc6_].v1);
                  this.userVo.updatePropertyByBuff(_loc2_,PropertyName[_loc4_.custom.effect[_loc6_].name]);
                  this._addcs.push(_loc2_);
                  _loc6_++;
               }
               _loc3_ = _loc4_.custom.effectCamp2 || [];
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc2_ = Number(_loc3_[_loc6_].v1);
                  if(param1.userVo)
                  {
                     param1.userVo.updatePropertyByBuff(_loc2_,_loc3_[_loc6_].name);
                     this._add2cs.push([param1.userVo,_loc3_[_loc6_].name,_loc2_]);
                  }
                  _loc6_++;
               }
            }
         }
      }
      
      override public function OnCalDamageAfter(param1:EntityBase) : void
      {
         var _loc8_:int = 0;
         var _loc3_:Number = NaN;
         var _loc7_:int = 0;
         var _loc4_:UserVO = null;
         var _loc5_:String = null;
         var _loc2_:Number = NaN;
         var _loc6_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc6_ && isPassiveGong(_loc6_))
         {
            if(this._addcs.length > 0)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc6_.custom.effect.length)
               {
                  _loc3_ = Number(this._addcs[_loc8_]);
                  _loc3_ *= -1;
                  this.userVo.updatePropertyByBuff(_loc3_,PropertyName[_loc6_.custom.effect[_loc8_].name]);
                  _loc8_++;
               }
            }
            if(this._add2cs.length > 0)
            {
               _loc7_ = 0;
               while(_loc7_ < this._add2cs.length)
               {
                  _loc4_ = this._add2cs[_loc7_][0];
                  _loc5_ = this._add2cs[_loc7_][1];
                  _loc2_ = Number(this._add2cs[_loc7_][2]);
                  _loc2_ *= -1;
                  _loc4_.updatePropertyByBuff(_loc2_,_loc5_);
                  _loc7_++;
               }
            }
         }
         this._addcs.length = 0;
         this._add2cs.length = 0;
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc9_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc26_:BuffVO = null;
         var _loc15_:SkillConfigVO = null;
         var _loc13_:Object = null;
         var _loc5_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc12_:Point = null;
         var _loc10_:int = 0;
         var _loc4_:Array = null;
         var _loc22_:int = 0;
         var _loc16_:CheatVO = null;
         var _loc25_:Object = null;
         var _loc23_:Number = NaN;
         var _loc18_:Point = null;
         var _loc8_:int = 0;
         var _loc28_:Array = null;
         var _loc7_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc6_:Number = NaN;
         _loc22_ = 0;
         super.onAttacked(param1,param2,param3);
         if(param3 && param3.damageType == 1)
         {
         }
         this.CheckTakeDu(param1,param2);
         if(param1.shootAssetLink == "skill9_3" || param1.shootAssetLink == "skill9_4" || param1.shootAssetLink == "skill9_5")
         {
            _loc9_ = Number(param1.skillConfig.custom.bassTrigger);
            _loc17_ = Number(param1.skillConfig.custom.upTrigger);
            _loc24_ = _loc9_ + _loc17_ * (param1.skillConfig.getRealLevel() - 1);
            _loc27_ = BattleModelManager.getIns().getRandom("ring");
            if(_loc27_ <= _loc24_)
            {
               BuffManager.getIns().createBuffs(74000401,this,param2);
               checkDU_74Full(param2);
            }
         }
         if(param3.skill.shootAssetLink == "skill6_3")
         {
            _loc26_ = BuffManager.getIns().getEntityBuffByBuffConfigId(param2,74000401);
            if(_loc26_)
            {
               _loc15_ = this.getSkillByAc("skill6");
               _loc13_ = _loc15_.custom;
               _loc5_ = Number(_loc13_.damageRatio);
               _loc21_ = Number(_loc13_.damageRatio2);
               _loc11_ = Number(_loc13_.addBuffId);
               if(isNaN(_loc11_))
               {
                  _loc11_ = 8024001;
               }
               BuffManager.getIns().createBuffs(_loc11_,this,param2);
               _loc19_ = this.userVo.allatk * (_loc5_ + _loc21_ * (_loc15_.getRealLevel() - 1));
               _loc20_ = 1;
               if(_loc26_.childrens && _loc26_.childrens.length > 0)
               {
                  _loc20_ = int(_loc26_.childrens.length);
               }
               _loc26_.Destroy();
               SimpleTextLog.getIns().log2("damage=" + _loc19_,"len=" + _loc20_);
               _loc19_ *= _loc20_;
               _loc19_ = _loc19_ * this.getDu74Add();
               param2.userVo.updateHP(-_loc19_,false,"wj");
               _loc12_ = new Point();
               _loc10_ = Math.random() > 0.5 ? 1 : -1;
               _loc12_.x = Math.random() * 50 * _loc10_;
               _loc12_.y = Math.random() * -50;
               CommandModelManager.showAddHpNumber(param2 as ManEntity,-_loc19_,_loc12_,true,null);
               _loc4_ = param1.takeSecretSkills || [];
               SimpleTextLog.getIns().log2("skills=",_loc4_.length);
               _loc22_ = 0;
               while(_loc22_ < _loc4_.length)
               {
                  _loc16_ = _loc4_[_loc22_];
                  _loc25_ = _loc16_.custom || {};
                  if(_loc20_ >= _loc25_.duCount && _loc25_.duCount > 0)
                  {
                     _loc23_ = param3.getAllDamageValue() * _loc25_.damageRatio;
                     param2.userVo.updateHP(-_loc23_,false,"wj");
                     _loc18_ = new Point();
                     _loc8_ = Math.random() > 0.5 ? 1 : -1;
                     _loc18_.x = Math.random() * 50 * _loc8_;
                     _loc18_.y = Math.random() * -50;
                     CommandModelManager.showAddHpNumber(param2 as ManEntity,-_loc23_,_loc18_,false,null);
                     SimpleTextLog.getIns().log2("damage2",_loc23_);
                  }
                  _loc22_++;
               }
               _loc28_ = _loc13_.addBuffId2s.split(";");
               _loc7_ = Number(_loc13_.perNumAddRatio);
               _loc14_ = _loc7_ * _loc20_;
               if(_loc14_ > 1)
               {
                  _loc14_ = 1;
               }
               _loc6_ = GameFrame.battleModelManager.getRandom("perNumAddRatio");
               SimpleTextLog.getIns().log2("ration",_loc6_,_loc14_,"len=" + _loc20_,"perNumAddRatio=" + _loc7_);
               if(_loc6_ <= _loc14_)
               {
                  _loc22_ = 0;
                  while(_loc22_ < _loc28_.length)
                  {
                     BuffManager.getIns().createBuffs(Number(_loc28_[_loc22_]),this,param2);
                     _loc22_++;
                  }
               }
            }
         }
      }
      
      public function CheckTakeDu(param1:SkillParam, param2:*) : void
      {
         var _loc5_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Boolean = false;
         var _loc7_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc7_ && isPassiveChan(_loc7_))
         {
            if(_loc7_)
            {
               _loc5_ = _loc7_.custom;
               if(_loc5_)
               {
                  _loc3_ = Number(_loc5_.trigger);
                  _loc4_ = param1.skillConfig.GetSkillDefault() * _loc3_;
                  _loc6_ = false;
                  if(_loc5_.hasOwnProperty("isSingle"))
                  {
                     _loc6_ = Boolean(_loc5_.isSingle);
                  }
                  if(param1.ringNum2 == 0 && BattleModelManager.getIns().getRandom("ring") <= _loc4_)
                  {
                     param1.ringNum2 = 1;
                     BuffManager.getIns().createBuffs(74000401,this,param2);
                     checkDU_74Full(param2);
                  }
                  if(_loc6_)
                  {
                     param1.ringNum2 = 1;
                  }
               }
            }
         }
      }
      
      override public function ToJump() : void
      {
         this.breakSKill6();
         super.ToJump();
         if(CurrentState == "jumpNormal" || CurrentState == "jumpTwo")
         {
            this.breakSKill5();
         }
      }
      
      private function breakSKill6() : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillEntity = null;
         var _loc1_:Vector.<SkillEntity> = SkillEntity.getByParents(this);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.skillParam && _loc2_.skillParam.type == 6)
            {
               SkillEntity.Del(_loc2_);
               if(_loc2_.ga)
               {
                  _loc2_.ga.Destroy();
               }
            }
            if(_loc2_ && _loc2_.isNoShoot)
            {
               SkillEntity.Del(_loc2_);
            }
            _loc3_++;
         }
         _loc1_.length = 0;
      }
      
      private function breakSKill5() : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillEntity = null;
         var _loc1_:Vector.<SkillEntity> = SkillEntity.getByParents(this);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.skillParam && _loc2_.skillParam.type == 5)
            {
               SkillEntity.Del(_loc2_);
               if(_loc2_.ga)
               {
                  _loc2_.ga.Destroy();
               }
            }
            if(_loc2_ && _loc2_.isNoShoot)
            {
               SkillEntity.Del(_loc2_);
            }
            _loc3_++;
         }
         _loc1_.length = 0;
      }
      
      override protected function canUpdateDirection() : Boolean
      {
         if(CurrentState == "skill12")
         {
            return true;
         }
         return super.canUpdateDirection();
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:Vector2D = null;
         var _loc5_:int = 0;
         if(param3.shootAssetLink == "skill10_6")
         {
            _loc4_ = param2.Velocity;
            _loc5_ = _loc4_.x > 0 ? 1 : -1;
            _loc4_.x = _loc5_ * this._skill10Cfg.custom.upSpeed * this._skill10CurrTime;
            param3.skillConfig.skillDefault += this._skill10Cfg.custom.upSkillDefault * this._skill10CurrTime;
            if(param3.skillConfig.skillDefault)
            {
               param3.skillConfig.skillDefault = this._skill10Cfg.custom.upSkillDefault / 30;
            }
            param2.Velocity = _loc4_;
         }
         else if(param3.shootAssetLink == "skill5_3")
         {
            playSound("skill5_3");
         }
         else if(param3.shootAssetLink == "skill12_9")
         {
            playSound("skill12_9");
         }
         else if(param3.shootAssetLink == "skill9_1" || param3.shootAssetLink == "skill9_3" || param3.shootAssetLink == "skill9_4" || param3.shootAssetLink == "skill9_5")
         {
            _followBullets.push(param1);
         }
         super.OnCreateSkill(param1,param2,param3);
      }
      
      override public function GoToDie() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GameObject = null;
         super.GoToDie();
         _loc2_ = 0;
         while(_loc2_ < _kuileis.length)
         {
            _loc1_ = _kuileis[_loc2_];
            if(_loc1_)
            {
               _loc1_.Destroy();
            }
            _loc2_++;
         }
         if(sound_skill7)
         {
            sound_skill7.stop();
            sound_skill7 = null;
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(sound_skill7)
         {
            sound_skill7.stop();
            sound_skill7 = null;
         }
         if(_add2cs)
         {
            _add2cs.length = 0;
         }
      }
      
      override public function GetSwitchAction() : Boolean
      {
         if(CurrentState == "skill10_1")
         {
            return false;
         }
         return super.GetSwitchAction();
      }
      
      override protected function before_releaseSkillParam(param1:SkillParam) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(CurrentState.indexOf("skill7_") == 0)
         {
            _loc2_ = this.getSkillByAc("skill7");
            param1.skillConfigToSecret = _loc2_;
            if(param1.next)
            {
               param1.next.skillConfigToSecret = _loc2_;
            }
         }
      }
      
      private function takeSecretSkillToSummon(param1:CharEntity, param2:String) : SkillParam
      {
         var _loc4_:Array = null;
         var _loc6_:Object = null;
         var _loc11_:int = 0;
         var _loc5_:CheatVO = null;
         var _loc3_:Number = NaN;
         var _loc7_:ExpConfigVO = null;
         _loc7_ = null;
         SimpleTextLog.getIns().log2("召唤》》=========================");
         param1.userVo.secretSkillTag = 2;
         var _loc10_:SkillConfigVO = this.getSkillConfigVoByAnimationName(param2);
         var _loc9_:SkillParam = new SkillParam();
         _loc9_.skillConfig = _loc10_;
         _loc9_.skillConfigToSecret = _loc10_;
         this.checkTakeSecretSkill(_loc9_,2);
         if(_loc9_.takeSecretSkills)
         {
            _loc4_ = [];
            _loc6_ = {};
            _loc11_ = 0;
            while(_loc11_ < _loc9_.takeSecretSkills.length)
            {
               _loc5_ = _loc9_.takeSecretSkills[_loc11_];
               for(var _loc8_:String in _loc5_.attrs)
               {
                  SimpleTextLog.getIns().log2("原来 att=" + _loc8_,this.userVo[_loc8_]);
                  _loc3_ = _loc5_.attrs[_loc8_] * this.userVo[_loc8_];
                  if(_loc8_ == "lucky")
                  {
                     _loc7_ = UserModelManager.getIns().getExpConfig(this.userVo.level);
                     _loc3_ = (this.userVo.lucky + _loc7_.luckyMax * 2) * _loc9_.getCheatValue("lucky");
                  }
                  else if(_loc8_ == "critical")
                  {
                     _loc7_ = UserModelManager.getIns().getExpConfig(this.userVo.level);
                     _loc3_ = (this.userVo.critical + _loc7_.criticalMax * 2) * _loc9_.getCheatValue("critical");
                  }
                  var _loc12_:String = _loc8_;
                  var _loc13_:Number = param1.userVo[_loc12_] + _loc3_;
                  param1.userVo[_loc12_] = _loc13_;
                  SimpleTextLog.getIns().log2("SecretSkill_" + _loc8_,_loc3_);
                  SimpleTextLog.getIns().log2("加完 att=" + _loc8_,param1.userVo[_loc8_]);
               }
               if(_loc5_.custom && _loc5_.custom.summonMonsterId == param1.userVo.charId)
               {
                  if(_loc5_.custom.summonMonsterSkill)
                  {
                     _loc4_.push(_loc5_.id);
                     if(!_loc6_[_loc5_.custom.summonMonsterSkill])
                     {
                        _loc6_[_loc5_.custom.summonMonsterSkill] = {};
                     }
                     _loc6_[_loc5_.custom.summonMonsterSkill][_loc5_.id] = {
                        "equip":1,
                        "id":_loc5_.id
                     };
                  }
               }
               _loc11_++;
            }
            SimpleTextLog.getIns().log2("《《=======================召唤");
            UserVO(param1.userVo).updateSecretSkill(_loc6_);
         }
         return _loc9_;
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
      
      private function getSkill9_1Add() : Number
      {
         var _loc3_:Array = null;
         var _loc11_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:int = 0;
         var _loc7_:Object = null;
         var _loc5_:Object = null;
         var _loc4_:Object = null;
         var _loc2_:String = userVo.Id + "_10_+skillid=1106090_skill9_1";
         var _loc8_:GameObject = GameObject.FindGameObjectByName(_loc2_);
         var _loc10_:Number = 0;
         var _loc9_:SkillEntity = SkillEntity.getByParentAndEffLink(this,"skill9_1");
         if(_loc8_ && _loc8_ && !_loc8_.deleted)
         {
            _loc3_ = this.userVo.getSecretSkillBySkillId(1106090) || [];
            _loc11_ = 0;
            while(_loc11_ < _loc3_.length)
            {
               _loc6_ = _loc3_[_loc11_];
               _loc1_ = int(_loc6_.id);
               _loc7_ = SecretSkillConfigProxy.getConfigById(_loc1_,false);
               if(_loc7_)
               {
                  if(_loc7_.custom && _loc7_.custom != "")
                  {
                     _loc5_ = JSON.parse(_loc7_.custom);
                     _loc4_ = _loc5_.s;
                     if(_loc4_.hasOwnProperty("du74AddRatio"))
                     {
                        _loc10_ = Number(_loc4_.du74AddRatio);
                        break;
                     }
                  }
               }
               _loc11_++;
            }
         }
         return 1 + _loc10_;
      }
      
      public function getDu74Add() : Number
      {
         return this.getSkill9_1Add();
      }
      
      public function getDu74AddByPassive(param1:uint) : Number
      {
         var _loc2_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc2_ && isPassiveChan(_loc2_))
         {
            return -(_loc2_.custom.damageRatio * (this.userVo.level - 1) * this.userVo.allatk * param1);
         }
         return 0;
      }
      
      public function checkDU_74Full(param1:EntityBase) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(!_loc4_ || !isPassiveChan(_loc4_))
         {
            return;
         }
         var _loc2_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(param1,74000401);
         if(_loc2_)
         {
            _loc3_ = 1;
            if(_loc2_.childrens && _loc2_.childrens.length > 0)
            {
               _loc3_ = int(_loc2_.childrens.length);
            }
            if(_loc3_ >= _loc2_.config.stackMax && _loc2_.full == false)
            {
               _loc2_.full = true;
               _loc5_ = _loc4_.custom.addBuffIds || [];
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  BuffManager.getIns().createBuffs(_loc5_[_loc6_],this,param1);
                  _loc6_++;
               }
            }
         }
      }
      
      private function checkDU_74Boom(param1:EntityBase) : void
      {
         var _loc10_:BuffVO = null;
         var _loc3_:SkillConfigVO = null;
         var _loc13_:Object = null;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:Point = null;
         var _loc8_:int = 0;
         var _loc2_:String = userVo.Id + "_10_+skillid=1106090_skill9_1";
         var _loc9_:GameObject = GameObject.FindGameObjectByName(_loc2_);
         var _loc12_:SkillEntity = SkillEntity.getByParentAndEffLink(this,"skill9_1");
         if(_loc9_ && _loc9_ && !_loc9_.deleted)
         {
            _loc10_ = BuffManager.getIns().getEntityBuffByBuffConfigId(param1,74000401);
            if(_loc10_)
            {
               _loc3_ = this.getSkillByAc("skill9");
               _loc13_ = _loc3_.custom;
               _loc7_ = Number(_loc13_.damageRatio1);
               _loc6_ = Number(_loc13_.damageRatio2);
               if(isNaN(_loc7_))
               {
                  throw new NullError("SKILL9 custom.damageRatio1");
               }
               _loc4_ = this.userVo.allatk * (_loc7_ + _loc6_ * (_loc3_.getRealLevel() - 1));
               _loc5_ = 1;
               if(_loc10_.childrens && _loc10_.childrens.length > 0)
               {
                  _loc5_ = int(_loc10_.childrens.length);
               }
               if(_loc5_ >= _loc10_.config.stackMax && _loc10_.boom == false)
               {
                  _loc10_.boom = true;
                  SimpleTextLog.getIns().log2("damage=" + _loc4_,"len=" + _loc5_);
                  _loc4_ *= _loc5_;
                  _loc4_ = _loc4_ * this.getDu74Add();
                  param1.userVo.updateHP(-_loc4_,false,"wj");
                  _loc11_ = new Point();
                  _loc8_ = Math.random() > 0.5 ? 1 : -1;
                  _loc11_.x = Math.random() * 50 * _loc8_;
                  _loc11_.y = Math.random() * -50;
                  CommandModelManager.showAddHpNumber(param1 as ManEntity,-_loc4_,_loc11_,true,null);
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc4_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:CharEntity = null;
         super.doIn1Second();
         var _loc3_:Vector.<GameObject> = BattleModelManager.getIns().getManNoMeCamp(this.userVo.campId,false);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_)
            {
               _loc2_ = _loc1_.getComponent(CharEntity) as CharEntity;
               if(_loc2_)
               {
                  checkDU_74Boom(_loc2_);
               }
            }
            _loc4_++;
         }
      }
   }
}

