package prefabs.scripts.roles
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.ai.actions.FollowFlyAI;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.media.SoundChannel;
   import models.CheatVO;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.ExpConfigVO;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import prefabs.scripts.ManEntity;
   import viewers.container.BattleMapBase;
   
   public class Ts extends ManEntity
   {
      
      private var _skill3CurrTime:Number = 0;
      
      private var _skill3MaxTime:Number = 1.5;
      
      private var _skill3ReleaseTime:Number = 3;
      
      private var _skill3skillDefault:Number;
      
      private var _skill6skillDefault:Number;
      
      private var _idle2Delay:DelayedCall;
      
      private var _skillPassive1Buff:Array;
      
      private var _skill3:SkillConfigVO;
      
      private var _skill3PressKey:String;
      
      private var _skill11TotalTime:Number = 0;
      
      private var _skill11CurrTime:Number = 1;
      
      private var _skill11PressKey:String;
      
      private var _currentSkillPassive:SkillConfigVO;
      
      private var _skill6:SkillConfigVO;
      
      private var _skill6CurrTime:Number = 0;
      
      private var _noCamps:Vector.<GameObject>;
      
      private var _addBuffids:Array = [];
      
      private var _skill11Skillconfig:SkillConfigVO;
      
      private var _skill9Time:Number;
      
      private var currCvoState:Object;
      
      private var currCvo:CheatVO;
      
      private var _isUseSkill11:Boolean;
      
      private var sound_skill6:SoundChannel;
      
      public function Ts(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc6_:GameObject = null;
         var _loc7_:int = 0;
         var _loc3_:ManEntity = null;
         var _loc5_:AIControl = null;
         var _loc1_:FollowFlyAI = null;
         super.Awake();
         var _loc2_:String = "summon" + this.userVo.Id;
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag(_loc2_);
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            _loc3_ = _loc6_.getComponent(ManEntity) as ManEntity;
            if(_loc3_)
            {
               _loc3_.gameObject.parentGameObject = this.gameObject;
               this.gameObject.childrensGameObject.push(_loc6_);
               _loc5_ = _loc6_.getComponent(AIControl) as AIControl;
               if(_loc5_)
               {
                  _loc1_ = _loc5_.ai as FollowFlyAI;
                  if(_loc1_)
                  {
                     _loc1_.parent = this;
                  }
               }
            }
            _loc7_++;
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:GameObject = null;
         var _loc9_:ManEntity = null;
         var _loc3_:SkillEntity = null;
         var _loc7_:SkillEntity = null;
         var _loc4_:GameObject = null;
         var _loc8_:ManEntity = null;
         var _loc6_:String = getRealSkillAc(param1);
         if(_loc6_ == "skill2")
         {
            _loc5_ = getFs();
            if(_loc5_)
            {
               _loc9_ = _loc5_.getComponent(ManEntity) as ManEntity;
               if(_loc9_)
               {
                  if(_loc9_.CurrentState == "dead")
                  {
                     return;
                  }
               }
               ToPlay("skill2_1");
               playSound("skill2_1");
               BuffManager.getIns().createBuffs(6005201,this,this);
               GameFrame.juggler.delayCall(sendToFs,0.2,_loc5_.Position.clone(),_loc5_);
               if(_loc9_)
               {
                  _loc9_.ToPlayDead();
               }
               return;
            }
         }
         else if(_loc6_ == "skill6" && CurrentState == "skill6")
         {
            _loc3_ = SkillEntity.getByParentAndEffLink(this,"effect_6");
            _loc7_ = SkillEntity.getByParentAndEffLink(this,"effect_6_3");
            if(_loc3_)
            {
               if(isNaN(_skill6skillDefault))
               {
                  _skill6skillDefault = _loc7_.skillConfigVo.GetSkillDefault();
                  _loc7_.skillConfigVo.skillDefault2 = _skill6skillDefault;
                  _skill6 = _loc7_.skillConfigVo;
               }
               _skill6CurrTime = GameFrame.time - _skill6CurrTime;
               _loc7_.skillConfigVo.skillDefault = _skill6skillDefault + _skill6CurrTime * 3.3;
               _loc7_.pos.x = _loc3_.ga.Position.x;
               _loc7_.Fire();
               SkillEntity.Del(_loc7_);
               toAttack6_1(_loc3_,_loc7_);
               return;
            }
         }
         else if(_loc6_ == "skill9")
         {
            _loc4_ = this.getIce2033();
            if(_loc4_ && GameFrame.time - this._skill9Time >= 0.3)
            {
               _loc8_ = _loc4_.getComponent(ManEntity) as ManEntity;
               if(_loc8_)
               {
                  _loc8_.userVo.SetHp(0);
               }
               return;
            }
         }
         else if(_loc6_ == "skill11" && _isUseSkill11)
         {
            this._isUseSkill11 = false;
            _skill11Skillconfig.inUsing = false;
            return;
         }
         super.ToAttack(param1,param2);
         _skill6CurrTime = GameFrame.time;
         if(CurrentState == "skill3")
         {
            _skill3CurrTime = 0;
            _skill3PressKey = param1;
         }
         else if(CurrentState == "skill11")
         {
            if(!this._skill11Skillconfig)
            {
               this._skill11Skillconfig = getSkillConfigVo(param1);
            }
            if(_idle2Delay)
            {
               GameFrame.juggler.remove(_idle2Delay);
               _idle2Delay = null;
            }
            _skill11CurrTime = 0;
            _skill11TotalTime = 0;
            _skill11PressKey = param1;
            this._isUseSkill11 = true;
            addSkill11Buffs();
            _skill11Skillconfig.inUsing = true;
         }
      }
      
      override protected function canWalkByState() : Boolean
      {
         if(CurrentState == "skill3_1" || CurrentState == "skill3_2")
         {
            return false;
         }
         return super.canWalkByState();
      }
      
      override protected function canUpdateDirection() : Boolean
      {
         if(!_isInStiff && CurrentState == "skill11")
         {
            return true;
         }
         return super.canUpdateDirection();
      }
      
      private function toAttack6_1(param1:SkillEntity, param2:SkillEntity) : void
      {
         SkillEntity.Del(param1);
         param1.Destroy();
         ToPlay("skill6_1");
         playSound("skill6_1");
      }
      
      private function sendToFs(param1:Vector2D, param2:GameObject) : void
      {
         param1 = param2.Position.clone();
         if(this.deleted || isDie || BattleMapBase.Ins.Deleted)
         {
            return;
         }
         var _loc4_:int = 0;
         if(BattleMapBase.Ins.roleLeftWallPos)
         {
            if(param1.x > BattleMapBase.Ins.roleLeftWallPos.x)
            {
               _loc4_ = BattleMapBase.Ins.roleLeftWallPos.x - 40;
            }
         }
         if(BattleMapBase.Ins.roleRightWallPos)
         {
            if(param1.x < BattleMapBase.Ins.roleRightWallPos.x)
            {
               _loc4_ = BattleMapBase.Ins.roleRightWallPos.x + 40;
            }
         }
         if(_loc4_ != 0)
         {
            param1.x = _loc4_;
         }
         param2.Destroy();
         var _loc3_:Vector2D = param1;
         _loc3_.y -= 40;
         this.gameObject.setPosition(_loc3_);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc5_:int = 0;
         var _loc4_:GameObject = null;
         var _loc3_:ManEntity = null;
         super.toAttack(param1,param2);
         if(CurrentState == "skill1" || CurrentState == "skill5")
         {
            _loc5_ = 0;
            while(_loc5_ < this.gameObject.childrensGameObject.length)
            {
               _loc4_ = this.gameObject.childrensGameObject[_loc5_];
               _loc3_ = _loc4_.getComponent(ManEntity) as ManEntity;
               if(_loc3_ && _loc3_.isDie == false && _loc3_.userVo.charId == 2032)
               {
                  if(_loc3_.hasReleaseSkill == false)
                  {
                     param2 = _loc3_.getSkillConfigVoByAnimationName(param1);
                     if(param2)
                     {
                        _loc3_.PauseCurrentAI();
                        _loc3_.toAttack(param1,param2);
                        _loc3_.hasReleaseSkill = true;
                     }
                  }
               }
               _loc5_++;
            }
         }
      }
      
      override protected function canUpdateActionOnHurting() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:GameObject = null;
         if(_keySkill)
         {
            _loc2_ = getRealSkillAc(_keySkill);
            if(_loc2_ == "skill2")
            {
               _loc1_ = getFs();
               if(_loc1_)
               {
                  if(_isInStiff)
                  {
                     onStiffComplete();
                  }
                  return true;
               }
            }
         }
         return false;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc11_:SkillEntity = null;
         var _loc6_:Rectangle = null;
         var _loc10_:int = 0;
         var _loc2_:Vector.<CharEntity> = undefined;
         var _loc13_:SkillEntity = null;
         var _loc3_:Animator = null;
         var _loc9_:SkillEntity = null;
         var _loc5_:SkillEntity = null;
         _loc11_ = null;
         var _loc8_:Boolean = false;
         var _loc4_:SkillConfigVO = null;
         var _loc14_:Boolean = false;
         var _loc15_:Vector.<SkillConfigVO> = undefined;
         var _loc7_:int = 0;
         super.doInAdvance(param1);
         if(this.userVo.isRobot)
         {
            if(CurrentState == "skill6")
            {
               if(!_noCamps)
               {
                  _noCamps = GameObject.FindGameObjectsByNoCampId(this.userVo.campId);
               }
               _loc11_ = SkillEntity.getByParentAndEffLink(this,"effect_6");
               if(_loc11_)
               {
                  _loc6_ = new Rectangle(_loc11_.ga.Position.x - 100,0,200,1000);
                  _loc10_ = 0;
                  while(_loc10_ < _noCamps.length)
                  {
                     if(_loc6_.containsPoint(new Point(_noCamps[_loc10_].Position.x,_noCamps[_loc10_].y)))
                     {
                        ToAttack("skill6");
                        return;
                     }
                     _loc10_++;
                  }
               }
            }
         }
         if(CurrentState == "skill3" || CurrentState == "skill3_1")
         {
            _loc13_ = SkillEntity.getByParentAndEffLink(this,"effect_3");
            if(_loc13_ && _loc13_.ga)
            {
               _loc3_ = _loc13_.ga.getComponent(Animator) as Animator;
               if(_loc3_)
               {
                  if(_skill3CurrTime <= _skill3MaxTime)
                  {
                     _loc3_.Display.scaleX = _loc3_.Display.scaleY += 0.03;
                  }
               }
            }
            _skill3CurrTime += param1;
            if(_skill3CurrTime >= _skill3ReleaseTime)
            {
               _skill3CurrTime = _skill3ReleaseTime;
               HandSkillKeyUp(true,true,true,true,true);
            }
         }
         else if(CurrentState != "skill11")
         {
            _loc13_ = SkillEntity.getByParentAndEffLink(this,"effect_3");
            if(_loc13_)
            {
               SkillEntity.Del(_loc13_);
               if(_loc13_.ga)
               {
                  _loc13_.ga.Destroy();
               }
            }
            _loc9_ = SkillEntity.getByParentAndEffLink(this,"effect_3_2");
            if(_loc9_)
            {
               SkillEntity.Del(_loc9_);
               if(_loc9_.ga)
               {
                  _loc9_.ga.Destroy();
               }
            }
         }
         if(CurrentState != "skill6")
         {
            _loc5_ = SkillEntity.getByParentAndEffLink(this,"effect_6_3");
            if(_loc5_)
            {
               SkillEntity.Del(_loc5_);
               if(_loc5_.ga)
               {
                  _loc5_.ga.Destroy();
               }
            }
            _loc11_ = SkillEntity.getByParentAndEffLink(this,"effect_6");
            if(_loc11_)
            {
               SkillEntity.Del(_loc11_);
               if(_loc11_.ga)
               {
                  _loc11_.ga.Destroy();
               }
            }
            if(sound_skill6)
            {
               sound_skill6.stop();
               sound_skill6 = null;
            }
         }
         if(this._isUseSkill11)
         {
            _skill11CurrTime += param1;
            _skill11TotalTime += param1;
            if(_skill11TotalTime >= 3 && this.userVo.isRobot)
            {
               HandSkillKeyUp(true,true,true,true,true);
            }
            if(_skill11CurrTime >= 1)
            {
               _skill11CurrTime -= 1;
               _loc8_ = true;
               if(_loc8_)
               {
                  _loc8_ = getMpEnough(this._skill11Skillconfig);
               }
               if(_loc8_)
               {
                  this.userVo.updateMp(-this.getNeedMp(this._skill11Skillconfig),false,"tsskill11");
                  addSkill11Buffs();
               }
               else
               {
                  this.ToIdle();
                  this._isUseSkill11 = false;
                  _skill11Skillconfig.inUsing = false;
               }
            }
            _loc4_ = getSkillByAc("skill11");
            _loc14_ = false;
            if(_loc4_)
            {
               for each(var _loc12_:TakeSkillParam in this.userVo.takeSkills)
               {
                  if(_loc12_.skid == _loc4_.id)
                  {
                     _loc14_ = true;
                     break;
                  }
               }
            }
            if(!_loc14_)
            {
               this._isUseSkill11 = false;
               _skill11Skillconfig.inUsing = false;
            }
         }
         if(_skillPassive1Buff && _skillPassive1Buff.length > 0 && CurrentState != ActionState.SkillPassive)
         {
            BuffManager.getIns().removeEntityBuffByBuffId(this,_skillPassive1Buff);
            _skillPassive1Buff = null;
            _currentSkillPassive = null;
         }
         if(_addBuffids.length > 0 && !this._isUseSkill11)
         {
            this.removeSkill11Buffs();
         }
         if(this.GetHuDunMonster())
         {
            this.GetHuDunMonster().setPosition(this.gameObject.Position.clone());
         }
         if(!this._skill11Skillconfig && this.userVo.charId == 2092)
         {
            _loc15_ = UserVO(this.userVo).getAllSkillConfig();
            _loc7_ = 0;
            while(_loc7_ < _loc15_.length)
            {
               if(_loc15_[_loc7_].actionName == "skill11")
               {
                  this._skill11Skillconfig = _loc15_[_loc7_];
                  break;
               }
               _loc7_++;
            }
         }
         if(this._skill11Skillconfig)
         {
            _loc2_ = this.getChild20522042();
            this._skill11Skillconfig.enabled = _loc2_.length > 0;
            if(this._isUseSkill11 && !this._skill11Skillconfig.enabled)
            {
               this._isUseSkill11 = false;
               this._skill11Skillconfig.inUsing = false;
            }
         }
         if(this.currCvoState != null)
         {
            if(this.CurrentState != this.currCvoState)
            {
               this.currCvoState = null;
               if(this.currCvo)
               {
                  this.currCvo.SecretObj.time = GameFrame.time;
               }
               this.currCvo = null;
            }
         }
      }
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         var _loc7_:Number = NaN;
         var _loc6_:SkillEntity = null;
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         var _loc8_:String = _skill3PressKey;
         if(_loc8_ == "skill1" && param1 || _loc8_ == "skill2" && param2 || _loc8_ == "skill3" && param3 || _loc8_ == "skill4" && param4 || _loc8_ == "skill5" && param5)
         {
            if(CurrentState == "skill3" || CurrentState == "skill3_1")
            {
               _loc7_ = _skill3CurrTime;
               if(_skill3CurrTime >= _skill3MaxTime)
               {
                  _skill3CurrTime = _skill3MaxTime;
               }
               _loc6_ = SkillEntity.getByParentAndEffLink(this,"effect_3_2");
               _loc6_.skillParam.shootSpeed = _loc6_.skillParam.shootSpeed * (1 + _skill3CurrTime / 0.1 * 0.2);
               _loc6_.skillParam.scaleX = _loc6_.skillParam.scaleY = 1 + _skill3CurrTime;
               _loc6_.skillParam.targetMove.x *= 1 + _skill3CurrTime * 2;
               if(isNaN(_skill3skillDefault))
               {
                  _skill3skillDefault = _loc6_.skillConfigVo.GetSkillDefault();
                  _loc6_.skillConfigVo.skillDefault2 = _skill3skillDefault;
                  _skill3 = _loc6_.skillConfigVo;
               }
               _loc6_.skillConfigVo.skillDefault = _skill3skillDefault + _loc7_ * 0.6;
               _loc6_.Fire();
               ToPlay("skill3_2");
               playSound("skill3_2");
               SkillEntity.Del(_loc6_);
               _loc6_ = SkillEntity.getByParentAndEffLink(this,"effect_3");
               if(_loc6_)
               {
                  _loc6_.started = true;
                  SkillEntity.Del(_loc6_);
                  if(_loc6_.ga)
                  {
                     _loc6_.ga.Destroy();
                  }
               }
               _loc6_ = SkillEntity.getByParentAndEffLink(this,"effect_3_1");
               if(_loc6_)
               {
                  SkillEntity.Del(_loc6_);
               }
            }
         }
      }
      
      private function addSkill11Buffs() : void
      {
         var _loc9_:int = 0;
         var _loc7_:CharEntity = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:SkillParam = null;
         var _loc4_:Array = null;
         var _loc12_:int = 0;
         var _loc8_:CheatVO = null;
         var _loc11_:int = 0;
         var _loc2_:Number = NaN;
         var _loc10_:int = 0;
         var _loc6_:Vector.<CharEntity> = this.getChild20522042();
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc7_ = _loc6_[_loc9_];
            _loc3_ = 1;
            if(this._skill11Skillconfig)
            {
               _loc3_ = this._skill11Skillconfig.getRealLevel();
            }
            _loc1_ = 10600100 + _loc3_;
            BuffManager.getIns().createBuffs(_loc1_,this,_loc7_);
            this._addBuffids.push(_loc1_);
            _loc5_ = this.takeSecretSkillToSummon(_loc7_,"skill11");
            _loc4_ = _loc5_.takeSecretSkills || [];
            _loc12_ = 0;
            while(_loc12_ < _loc4_.length)
            {
               _loc8_ = _loc4_[_loc12_];
               if(_loc8_.custom && _loc8_.custom.secretSkillTag == 2)
               {
                  _loc11_ = 0;
                  while(_loc11_ < _loc8_.custom.buffIds.length)
                  {
                     if(_loc8_.custom.buffLevInterval[_loc11_] == 1)
                     {
                        _loc10_ = _loc3_;
                        if(_loc10_ >= CommonConfig.maxSkillLevel)
                        {
                           _loc10_ = CommonConfig.maxSkillLevel;
                        }
                        _loc2_ = _loc8_.custom.buffIds[_loc11_] * 100 + int((_loc10_ - 1) / _loc8_.custom.buffLevInterval[_loc11_]) + 1;
                     }
                     else
                     {
                        _loc2_ = _loc8_.custom.buffIds[_loc11_] * 100 + 1;
                     }
                     BuffManager.getIns().createBuffs(_loc2_,this,_loc7_);
                     this._addBuffids.push(_loc2_);
                     _loc11_++;
                  }
               }
               _loc12_++;
            }
            _loc9_++;
         }
         BuffManager.getIns().createBuffs(99005301,this,this);
      }
      
      private function removeSkill11Buffs() : void
      {
         var _loc3_:int = 0;
         var _loc2_:CharEntity = null;
         SimpleTextLog.getIns().log("_addBuffids",_addBuffids);
         var _loc1_:Vector.<CharEntity> = this.getChild20522042();
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            BuffManager.getIns().removeEntityBuffByBuffId(_loc2_,_addBuffids);
            _loc3_++;
         }
         BuffManager.getIns().removeEntityBuffByBuffId(this,[99005301]);
         _addBuffids.length = 0;
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         super.AnimatorPlay(param1);
         if(param1 == "idle")
         {
            if(_idle2Delay)
            {
               GameFrame.juggler.remove(_idle2Delay);
               _idle2Delay = null;
            }
            _idle2Delay = GameFrame.juggler.delayCall(ToSkillPassive,10);
         }
      }
      
      override public function ToPlayIdle() : void
      {
         if(CurrentState == ActionState.SkillPassive)
         {
            return;
         }
         super.ToPlayIdle();
      }
      
      override protected function setCurrentState(param1:String) : void
      {
         super.setCurrentState(param1);
      }
      
      private function ToSkillPassive() : void
      {
         var _loc1_:Array = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc2_ && _loc2_.id == 1302010)
         {
            _currentSkillPassive = _loc2_;
            ToAttack(ActionState.SkillPassive);
            _skillPassive1Buff = [];
            _loc1_ = _loc2_.getMybuff();
            if(_loc1_)
            {
               _skillPassive1Buff = _skillPassive1Buff.concat(_loc1_);
            }
         }
      }
      
      override protected function getOtherBuff(param1:SkillConfigVO) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = super.getOtherBuff(param1);
         var _loc3_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc3_ && _loc3_.id == 1302110 && param1.type == 3)
         {
            if(!_loc2_)
            {
               _loc2_ = [];
            }
            if(_loc3_.level < 1)
            {
               _loc3_.level = 1;
            }
            _loc4_ = _loc3_.getRealLevel();
            if(_loc4_ >= CommonConfig.maxSkillLevel)
            {
               _loc4_ = CommonConfig.maxSkillLevel;
            }
            _loc2_.push(21000700 + (int((_loc4_ - 1) / 1000 + 1)));
            _loc2_.push(19000200 + (int((_loc4_ - 1) / 1000 + 1)));
         }
         return _loc2_;
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(CurrentState == "skill3")
         {
            ToPlay("skill3_1");
            playSound("skill3_1");
         }
         else
         {
            super.onAnimationPlayCompleteAfter();
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc3_:int = 0;
         var _loc6_:Array = null;
         var _loc14_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc16_:Array = null;
         var _loc5_:SkillParam = null;
         var _loc9_:int = 0;
         var _loc17_:Object = null;
         var _loc12_:Array = null;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc13_:Number = NaN;
         var _loc15_:Sprite = null;
         var _loc10_:ItemVo = null;
         super.OnSummon(param1);
         var _loc7_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc7_ && _loc7_.userVo)
         {
            _loc7_.userVo.CloneUvoProperty(this.userVo);
            if(_loc7_.userVo.charId == 2032)
            {
               _loc6_ = ActionState.SKILL_NAMES.concat();
               _loc14_ = -1;
               _loc14_ = _loc6_.indexOf("appear");
               if(_loc14_ > -1)
               {
                  _loc6_.splice(_loc14_,1);
               }
               _loc7_.action_skillNames = _loc6_;
               _loc7_.summonSkill.summonWuDi = true;
               _loc7_.needWudiEffect = false;
               _loc7_.gameObject.removeTag("man");
               _loc3_ = this.userVo.getSkillConfigByID(this.getSkillConfigVoByAnimationName("skill2").id).getRealLevel();
               this.takeSecretSkillToSummon(_loc7_,"skill2");
            }
            else if(_loc7_.userVo.charId == 2042 || _loc7_.userVo.charId == 2043)
            {
               _loc3_ = this.userVo.getSkillConfigByID(this.getSkillConfigVoByAnimationName("skill4").id).getRealLevel();
               _loc4_ = 8;
               if(GameData.isRelease == false && GameData.uid == 100)
               {
               }
               _loc7_.SetAttackCountToDead(_loc4_);
               _loc7_.userVo.addXpUservo = this.userVo;
               param1.addTags("summon" + this.userVo.Id);
               param1.addTags("tschild" + this.userVo.Id);
               this.takeSecretSkillToSummon(_loc7_,"skill4");
            }
            else if(_loc7_.userVo.charId == 2052 || _loc7_.userVo.charId == 2053)
            {
               _loc3_ = this.userVo.getSkillConfigByID(this.getSkillConfigVoByAnimationName("skill8").id).getRealLevel();
               _loc7_.userVo.addXpUservo = this.userVo;
               param1.addTags("tschild" + this.userVo.Id);
               this.takeSecretSkillToSummon(_loc7_,"skill8");
            }
            else if(_loc7_.userVo.charId == 2033)
            {
               _loc2_ = this.userVo.getSkillConfigByID(this.getSkillConfigVoByAnimationName("skill9").id);
               _loc3_ = _loc2_.getRealLevel();
               if(!_loc2_.custom)
               {
                  _loc2_.custom = {};
               }
               if(!_loc2_.custom.damageRotio)
               {
                  _loc2_.custom.damageRotio = [1000];
               }
               _loc16_ = _loc2_.custom.damageRotio;
               _loc5_ = this.takeSecretSkillToSummon(_loc7_,"skill9");
               if(_loc5_.takeSecretSkills)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc5_.takeSecretSkills.length)
                  {
                     _loc17_ = _loc5_.takeSecretSkills[_loc9_].custom;
                     if(_loc17_ && _loc17_.damageRotio)
                     {
                        _loc16_ = _loc17_.damageRotio;
                     }
                     _loc12_ = _loc5_.takeSecretSkills[_loc9_].buffs || [];
                     _loc8_ = 0;
                     while(_loc8_ < _loc12_.length)
                     {
                        BuffManager.getIns().createBuffs(_loc12_[_loc8_],_loc7_,null,null,null,null);
                        _loc8_++;
                     }
                     _loc9_++;
                  }
               }
               _loc11_ = _loc3_;
               if(_loc11_ > _loc16_.length)
               {
                  _loc11_ = _loc16_.length - 1;
               }
               _loc13_ = 1;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  _loc13_ = CommonConfig.PVPreHpQualificationIndex;
               }
               if(this.userVo.isPvP2)
               {
                  _loc13_ = CommonConfig.PVP2reHpQualificationIndex;
               }
               _loc7_.userVo.hpMax = _loc16_[_loc11_] * _loc13_;
               _loc7_.userVo.hp = _loc7_.userVo.hpMax;
               _loc7_.userVo.configVo.custom = _loc2_.custom;
               _loc7_.userVo.addXpUservo = this.userVo;
               _loc7_.userVo.reHP = 0;
               _loc7_.userVo.configVo.superMan = true;
               this.SetHuDunMonster(param1);
               if(_loc7_.gameObject.getComponent(Animator))
               {
                  _loc15_ = _loc7_.gameObject.getComponent(Animator).Display;
                  if(_loc15_)
                  {
                     this.gameObject.addChild(_loc15_);
                  }
               }
               this._skill9Time = GameFrame.time;
               SimpleTextLog.getIns().log2("血量" + _loc7_.userVo.charId,_loc7_.userVo.hp,_loc7_.userVo.hpMax);
            }
            if(_loc3_ <= 0)
            {
               _loc3_ = 1;
            }
            for each(var _loc18_:SkillConfigVO in _loc7_.userVo.configVo.skills)
            {
               _loc18_.level = _loc3_;
            }
            if(_loc7_.userVo.charId == 2042 || _loc7_.userVo.charId == 2043 || _loc7_.userVo.charId == 2052 || _loc7_.userVo.charId == 2053)
            {
               _loc10_ = UserVO(this.userVo).equipments.ornament;
               if(_loc10_)
               {
                  if(!UserVO(_loc7_.userVo).equipments)
                  {
                     UserVO(_loc7_.userVo).equipments = new Equipment();
                     UserVO(_loc7_.userVo).equipments.ornament = _loc10_;
                  }
               }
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
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:Boolean = false;
         var _loc6_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc6_ && _loc6_.id == 1302210 && param1.skillConfig.type == 1 || _loc4_)
         {
            if(param2 && param2.userVo && param2.userVo.isDie && param2.userVo.configVo.friendlyAiId > 0)
            {
               _loc5_ = BattleModelManager.getIns().getRandom("ts");
               if(_loc5_ <= 0.15 || _loc4_)
               {
                  summon([param2.userVo.charId],param2.userVo.configVo.friendlyAiId);
               }
            }
         }
         this.checkOnAttackedSecret(param1,param2);
      }
      
      override public function getFixedAdditional(param1:SkillParam) : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc3_ && _loc3_.id == 1302210 && param1.skillConfig.id == getSkillConfigVoByAnimationName("skill3").id)
         {
            if(_skill3CurrTime >= _skill3MaxTime)
            {
               return 1;
            }
         }
         if(_loc3_ && _loc3_.id == 1302210 && param1.skillConfig.type == 1 || _loc2_)
         {
            return 0.2;
         }
         return super.getFixedAdditional(param1);
      }
      
      public function summon(param1:Array, param2:int) : void
      {
         var _loc3_:SkillParam = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = new SkillParam();
            _loc3_.x = _loc3_.y = 0;
            _loc3_.type = 9;
            _loc3_.arrowNum = 1;
            _loc3_.shootFrame = 0;
            _loc3_.summonMonster = param1[_loc4_];
            _loc3_.summonCoord = new Rectangle(0,0,0,0);
            _loc3_.summonCoordType = 1;
            _loc3_.summonSurvivalTime = 60;
            _loc3_.summonAIid = param2;
            addSkillEntity(_loc3_,this.GetPosition().clone(),this.GetDirection().clone(),null,0);
            _loc4_++;
         }
      }
      
      private function getFs() : GameObject
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:ManEntity = null;
         _loc3_ = 0;
         while(_loc3_ < this.gameObject.childrensGameObject.length)
         {
            _loc1_ = this.gameObject.childrensGameObject[_loc3_];
            _loc2_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc2_ && _loc2_.isDie == false && _loc2_.userVo)
            {
               if(_loc2_.userVo.charId == 2032)
               {
                  return _loc1_;
               }
            }
            _loc3_++;
         }
         return null;
      }
      
      private function getChild20522042() : Vector.<CharEntity>
      {
         var _loc5_:int = 0;
         var _loc1_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc2_:Vector.<CharEntity> = new Vector.<CharEntity>();
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("tschild" + this.userVo.Id);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            _loc3_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc3_ && _loc3_.isDie == false && _loc3_.userVo)
            {
               _loc2_.push(_loc3_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function getChild2042() : Vector.<CharEntity>
      {
         var _loc4_:int = 0;
         var _loc1_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc2_:Vector.<CharEntity> = new Vector.<CharEntity>();
         _loc4_ = 0;
         while(_loc4_ < this.gameObject.childrensGameObject.length)
         {
            _loc1_ = this.gameObject.childrensGameObject[_loc4_];
            _loc3_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc3_ && _loc3_.isDie == false && _loc3_.userVo)
            {
               if(_loc3_.userVo.charId == 2042 || _loc3_.userVo.charId == 2043)
               {
                  _loc2_.push(_loc3_);
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function getKingKongs() : Vector.<CharEntity>
      {
         var _loc4_:int = 0;
         var _loc1_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc2_:Vector.<CharEntity> = new Vector.<CharEntity>();
         _loc4_ = 0;
         while(_loc4_ < this.gameObject.childrensGameObject.length)
         {
            _loc1_ = this.gameObject.childrensGameObject[_loc4_];
            _loc3_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc3_ && _loc3_.isDie == false && _loc3_.userVo)
            {
               if(_loc3_.userVo.charId == 2052 || _loc3_.userVo.charId == 2053)
               {
                  _loc2_.push(_loc3_);
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function getIce2033() : GameObject
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:ManEntity = null;
         _loc3_ = 0;
         while(_loc3_ < this.gameObject.childrensGameObject.length)
         {
            _loc1_ = this.gameObject.childrensGameObject[_loc3_];
            _loc2_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc2_ && _loc2_.isDie == false && _loc2_.userVo)
            {
               if(_loc2_.userVo.charId == 2033)
               {
                  return _loc1_;
               }
            }
            _loc3_++;
         }
         return null;
      }
      
      override protected function onCanNotSkillInSky(param1:String) : void
      {
         if(getRealSkillAc(param1) == "skill6" && CurrentState == "skill6")
         {
            ToAttack(param1);
         }
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
         var _loc1_:GameObject = getFs();
         if(_loc1_)
         {
            _loc1_.Destroy();
         }
      }
      
      override public function Destroy() : void
      {
         if(_skill3)
         {
            _skill3.skillDefault = _skill3.skillDefault2;
            _skill3 = null;
         }
         if(_skill6)
         {
            _skill6.skillDefault = _skill6.skillDefault2;
            _skill6 = null;
         }
         this.removeSkill11Buffs();
         if(_skill11Skillconfig)
         {
            _skill11Skillconfig.inUsing = false;
         }
         if(sound_skill6)
         {
            sound_skill6.stop();
            sound_skill6 = null;
         }
         super.Destroy();
      }
      
      public function OnNextScreen() : void
      {
         var _loc1_:GameObject = getFs();
         if(_loc1_)
         {
            _loc1_.Destroy();
         }
      }
      
      override public function GetCurrentActionState() : String
      {
         var _loc1_:String = super.GetCurrentActionState();
         if(_loc1_ == "skill3_1")
         {
            _loc1_ = "skill3";
         }
         return _loc1_;
      }
      
      protected function checkOnAttackedSecret(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc5_:int = 0;
         var _loc4_:CheatVO = null;
         var _loc10_:Object = null;
         var _loc7_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc8_:Array = null;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = param1.takeSecretSkills || [];
         SimpleTextLog.getIns().log2("skills=",_loc3_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc10_ = _loc4_.custom || {};
            _loc10_ = _loc10_.onAttackedByTs;
            if(_loc10_ && _loc10_.trigger == 2 && _loc10_.skillId == param1.skillConfig.id)
            {
               _loc7_ = _loc10_.baseRatio + (param1.skillConfig.getRealLevel() * 5 - param2.userVo.level) * _loc10_.volatilityRatio;
               _loc7_ = Math.min(_loc7_,_loc10_.maxRatio);
               _loc7_ = Math.max(_loc7_,0);
               SimpleTextLog.getIns().log2("cus=",JSON.stringify(_loc10_));
               _loc11_ = GameFrame.battleModelManager.getRandom("trigger2");
               SimpleTextLog.getIns().log2("ra=" + _loc7_,"rnd=" + _loc11_,"skill.level=" + param1.skillConfig.getRealLevel(),"hur.userVo.level=" + param2.userVo.level);
               _loc9_ = Number(_loc4_.SecretObj.time || -45);
               _loc13_ = Number(_loc10_.cd || 0);
               SimpleTextLog.getIns().log2("cd=" + _loc13_,"lastReleaseTime=" + _loc9_,"nowtime=" + GameFrame.time);
               if(_loc11_ <= _loc7_ && GameFrame.time - _loc9_ >= _loc13_)
               {
                  _loc8_ = [];
                  _loc14_ = param1.skillConfig.getRealLevel();
                  if(_loc14_ >= CommonConfig.maxSkillLevel)
                  {
                     _loc14_ = CommonConfig.maxSkillLevel;
                  }
                  _loc12_ = 0;
                  while(_loc12_ < _loc10_.buffIds.length)
                  {
                     _loc6_ = _loc10_.buffIds[_loc12_] * 100 + int((_loc14_ - 1) / _loc10_.buffLevInterval[_loc12_]) + 1;
                     BuffManager.getIns().createBuffs(_loc6_,this,param2,null,null,null,{"skc":param1.skillConfig});
                     _loc12_++;
                  }
                  this.currCvo = _loc4_;
                  this.currCvoState = this.CurrentState;
               }
            }
            _loc5_++;
         }
      }
      
      override public function getSecretSkillBuffToMyCamp(param1:SkillParam) : Array
      {
         var _loc10_:int = 0;
         var _loc6_:CheatVO = null;
         var _loc7_:Object = null;
         var _loc5_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         var _loc2_:Array = param1.takeSecretSkills || [];
         SimpleTextLog.getIns().log2("skills=",_loc2_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc10_];
            _loc7_ = _loc6_.custom || {};
            if(_loc7_.buffToMyCamp && _loc7_.skillId == param1.skillConfig.id)
            {
               _loc5_ = [];
               _loc9_ = param1.skillConfig.getRealLevel();
               if(_loc9_ >= CommonConfig.maxSkillLevel)
               {
                  _loc9_ = CommonConfig.maxSkillLevel;
               }
               _loc8_ = 0;
               while(_loc8_ < _loc7_.buffToMyCamp.length)
               {
                  _loc3_ = _loc7_.buffToMyCamp[_loc8_] * 100 + int((_loc9_ - 1) / _loc7_.buffLevInterval[_loc8_]) + 1;
                  _loc4_.push(_loc3_);
                  _loc8_++;
               }
            }
            _loc10_++;
         }
         return _loc4_;
      }
      
      override public function playSound(param1:String) : void
      {
         if(param1 == "skill6")
         {
            if(!this.sound_skill6)
            {
               sound_skill6 = playLoopSound("skill6");
            }
         }
         else
         {
            super.playSound(param1);
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         if(param3.skillConfig.isWing || param3.skillConfig.owner)
         {
            return;
         }
         if(param3.shootAssetLink == "effect_Xp_1_4")
         {
            playSound("effect_Xp_1_4");
         }
      }
   }
}

