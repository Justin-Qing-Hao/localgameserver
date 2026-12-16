package prefabs.scripts.roles
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Bone;
   import models.CheatVO;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.ExpConfigVO;
   import models.vo.UserVO;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   
   public class Wk extends ManEntity
   {
      
      private var _skill5:Boolean;
      
      private var _hasReleaseSkill:Boolean;
      
      private var _lastSkill5Buff:Array;
      
      private var currCvoState:Object;
      
      private var currCvo:CheatVO;
      
      private var noSummonCount:int = 0;
      
      private var _lastPressTime:Number = -1;
      
      private var _manFrameControl:ManFrameControl;
      
      private var skill5cd:Number = 0;
      
      public function Wk(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         ToPlayIdle();
         _manFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc4_:SkillConfigVO = null;
         if(_skill5)
         {
            _loc5_ = getRealSkillAc(param1);
            if(_loc5_ == "skill5")
            {
               if(GameFrame.time - skill5cd >= 0.5)
               {
                  _loc4_ = getSkillConfigVo(param1);
                  removeSKill5(_loc4_);
                  skill5cd = GameFrame.time;
               }
               return;
            }
         }
         if(isInAttacking)
         {
            _loc3_ = getRealSkillAc(param1);
            if(CurrentState == "skill4" && _loc3_ == "skill4")
            {
               _loc4_ = getSkillConfigVo(param1).subs[0];
               _loc4_.parent = getSkillConfigVo(param1);
               _loc3_ = "skill4_1";
               toAttack(_loc3_,_loc4_);
               return;
            }
            if(CurrentState == "skill10" && _loc3_ == "skill10")
            {
               if(_animator && _animator.currentFrame >= 13 && _animator.currentFrame <= 24)
               {
                  _loc4_ = getSkillConfigVo(param1).subs[0];
                  _loc3_ = "skill10_1";
                  toAttack(_loc3_,_loc4_);
                  return;
               }
            }
            else if(CurrentState == "skill12" && _loc3_ == "skill12")
            {
               if(_animator && _animator.currentFrame >= 39 && _animator.currentFrame <= 50)
               {
                  _loc4_ = getSkillConfigVo(param1).subs[0];
                  _loc4_.parent = getSkillConfigVo(param1);
                  _loc3_ = "skill12_1";
                  toAttack(_loc3_,_loc4_);
                  return;
               }
            }
            if(this.userVo.isTransforming)
            {
               if(CurrentState == "skill3" && _loc3_ == "skill3")
               {
                  if(_animator && _animator.currentFrame >= 4 && _animator.currentFrame <= 17)
                  {
                     _loc4_ = getSkillConfigVo(param1).subs[0];
                     _loc3_ = "skill3_1";
                     toAttack(_loc3_,_loc4_);
                     return;
                  }
               }
            }
         }
         _loc3_ = getRealSkillAc(param1);
         if(this.userVo.isTransforming)
         {
            if(_loc3_ == "skill2")
            {
               if(this.userVo.hp / this.userVo.allhpMax <= 0.15)
               {
                  return;
               }
            }
         }
         else if(_loc3_ == "skill9")
         {
            if(this.userVo.hp / this.userVo.allhpMax <= 0.15)
            {
               return;
            }
         }
         super.ToAttack(param1,param2);
      }
      
      private function removeSKill5(param1:SkillConfigVO) : void
      {
         var _loc6_:Array = null;
         var _loc8_:Vector.<BuffVO> = undefined;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:CheatVO = null;
         var _loc7_:Array = null;
         if(param1.level < 1)
         {
            return;
         }
         if(_lastSkill5Buff)
         {
            _loc6_ = _lastSkill5Buff;
         }
         else
         {
            _loc6_ = param1.getMybuff();
            if(_loc6_)
            {
               _loc6_ = _loc6_.concat(getSkill5MyBuff());
            }
         }
         var _loc11_:int = 0;
         if(_loc6_)
         {
            _loc8_ = BuffManager.getIns().getEntityBuffs(this);
            _loc11_ = 0;
            while(_loc11_ < _loc6_.length)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc8_.length)
               {
                  if(_loc6_[_loc11_] == _loc8_[_loc9_].config.id)
                  {
                     BuffManager.getIns().delBuff(_loc8_[_loc9_]);
                     _loc8_.splice(_loc9_,1);
                     break;
                  }
                  _loc9_++;
               }
               _loc11_++;
            }
         }
         _skill5 = false;
         _lastSkill5Buff = null;
         param1.inUsing = false;
         var _loc3_:Array = [11050001,11050002,11050003];
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            _loc2_ = int(_loc3_[_loc10_]);
            _loc5_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
            if(_loc5_)
            {
               _loc4_ = new CheatVO();
               _loc4_.build(_loc5_,0,param1.getRealLevel());
               if(_loc4_.custom)
               {
                  _loc7_ = _loc4_.custom.buffIds || [];
                  BuffManager.getIns().removeEntityBuffsByNoLv(this,_loc7_);
               }
            }
            _loc10_++;
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc7_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc12_:int = 0;
         var _loc11_:GameObject = null;
         var _loc9_:Wk = null;
         var _loc4_:String = null;
         var _loc10_:MoYuanEntity = null;
         var _loc6_:SkillConfigVO = null;
         var _loc8_:SkillConfigVO = null;
         if(param1 == "skill12")
         {
            if(_manFrameControl)
            {
               _loc7_ = _manFrameControl.getKeyW();
               _loc3_ = _manFrameControl.getKeyS();
               if(_loc7_ || _loc3_)
               {
                  param1 = "skill12_3";
                  param2 = param2.subs[2];
               }
            }
         }
         super.toAttack(param1,param2);
         if(CurrentState == "skill5")
         {
            _skill5 = true;
            skill5cd = GameFrame.time;
         }
         var _loc5_:Boolean = false;
         _loc12_ = 0;
         while(_loc12_ < this.gameObject.childrensGameObject.length)
         {
            _loc11_ = this.gameObject.childrensGameObject[_loc12_];
            _loc9_ = _loc11_.getComponent(Wk) as Wk;
            _loc4_ = param1;
            if(_loc9_ && _loc9_.isDie == false)
            {
               if(param1 == "skill4_1")
               {
                  _loc9_.hasReleaseSkill = false;
               }
               if(_loc9_.hasReleaseSkill == false)
               {
                  param2 = _loc9_.getSkillConfigVoByAnimationName(param1);
                  if(!param2 && param1 == "skill12")
                  {
                     param2 = _loc9_.getSkillConfigVoByAnimationName("skill12_2");
                     _loc4_ = "skill12_2";
                  }
                  if(!param2 && param1 == "skill12_3")
                  {
                     param2 = _loc9_.getSkillConfigVoByAnimationName("skill12_2");
                     _loc4_ = "skill12_2";
                  }
                  if(param2)
                  {
                     if(_loc5_)
                     {
                        _loc9_.userVo.addXpUservoRatio = 0;
                     }
                     _loc9_.toAttack(_loc4_,param2);
                     _loc9_.hasReleaseSkill = true;
                     _loc5_ = true;
                  }
               }
            }
            _loc10_ = _loc11_.getComponent(MoYuanEntity) as MoYuanEntity;
            if(_loc10_ && param1 != "skillXp" && param1 != "skillXp1" && param1 != "skillXp2")
            {
               _loc6_ = _loc10_.getSkillConfigVoByAnimationName(param1);
               if(_loc6_)
               {
                  _loc10_.toAttack(param1,_loc6_);
               }
               else
               {
                  SimpleTextLog.getIns().log("找不到技能=" + param1);
               }
            }
            _loc12_++;
         }
         if(param1 == "skill12_3")
         {
            _loc8_ = getSkillByAc("skill12");
            if(_loc8_)
            {
               this.calCd(_loc8_,param1);
            }
            playSound("skill12_3");
         }
         if(param1 == "skill7")
         {
            playSound("skill7_b");
         }
         else if(param1 == "skill12_1")
         {
            playSound("skill12_1");
         }
      }
      
      override protected function getSkillByAc(param1:String) : SkillConfigVO
      {
         var _loc2_:* = null;
         if(this.userVo && this.userVo.isTransforming)
         {
            return this.userVo.configVo.skills[param1];
         }
         return super.getSkillByAc(param1);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.doInAdvance(param1);
         if(this.userVo.mp <= 0 && _skill5)
         {
            _loc2_ = getSkillByAc("skill5");
            removeSKill5(_loc2_);
         }
         if(GameData.isDevelopLocal && !this.summonSkill)
         {
            ApplicationFacade.getInstance().sendNotification("NF_WK_FS",this.gameObject.childrensGameObject.length);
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
      
      override protected function updateKeyDir() : void
      {
         super.updateKeyDir();
         if(CurrentState == "skill4_1")
         {
            if(_keyDir.x != this.GetDirection().x)
            {
               _keyDir.x = 0;
            }
         }
      }
      
      override protected function canWalkByState() : Boolean
      {
         var _loc1_:Boolean = super.canWalkByState();
         if(_loc1_)
         {
            if(CurrentState == "skill4_1")
            {
               if(_animator.CurrentTime >= 0.3)
               {
                  _loc1_ = false;
               }
            }
         }
         if(CurrentState == "skill12")
         {
            if(_animator.CurrentTime >= 0.4 && _animator.CurrentTime < 1.1333333333333333)
            {
               _loc1_ = true;
            }
            else
            {
               _loc1_ = false;
            }
         }
         return _loc1_;
      }
      
      override public function onRaySkill(param1:Object, param2:Object) : void
      {
         super.onRaySkill(param1,param2);
         var _loc3_:Bone = DragonBoneAnimator(this._animator).armature.getBone("mz_头2");
         if(_loc3_)
         {
            _loc3_.node.set_rotation(param2.rotation);
            if(param2.direction.x == -1)
            {
               _loc3_.node.set_rotation(3.141592653589793 - param2.rotation);
            }
            _loc3_.invalidUpdate();
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.OnSummon(param1);
         var _loc4_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc4_ && _loc4_.userVo)
         {
            this.takeSecretSkillToSummon(_loc4_,"skill7");
         }
         if(param1 && param1.tag != "player1")
         {
            return;
         }
         if(_keyDir.x != 0)
         {
            _loc3_ = this.GetPosition().clone();
            _loc2_ = param1.Position.clone();
            this.gameObject.setPosition(_loc2_);
            param1.setPosition(_loc3_);
         }
      }
      
      override public function onRaySkillDestroy(param1:Object) : void
      {
         super.onRaySkillDestroy(param1);
         var _loc2_:Bone = DragonBoneAnimator(this._animator).armature.getBone("mz_头2");
         if(_loc2_)
         {
            _loc2_.node.set_rotation(0);
            _loc2_.invalidUpdate();
         }
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc7_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc4_:SkillConfigVO = null;
         super.onDamage(param1);
         var _loc9_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc9_ && _loc9_.id == 1301210)
         {
            _loc7_ = 5;
            if(_loc9_.custom && _loc9_.custom.pveDamageRatio)
            {
               _loc7_ = Number(_loc9_.custom.pveDamageRatio);
            }
            _loc2_ = 4;
            if(_loc9_.custom && _loc9_.custom.pvpDamageRatio)
            {
               _loc2_ = Number(_loc9_.custom.pvpDamageRatio);
            }
            _loc6_ = 0;
            if(_loc9_.custom && _loc9_.custom.pveRatio)
            {
               _loc6_ = Number(_loc9_.custom.pveRatio);
            }
            _loc10_ = 0;
            if(_loc9_.custom && _loc9_.custom.pvpRatio)
            {
               _loc10_ = Number(_loc9_.custom.pvpRatio);
            }
            _loc5_ = -param1 * _loc7_ / this.userVo.allhpMax;
            _loc5_ = _loc5_ * (1 + _loc6_ * noSummonCount);
            if(this.userVo.isPvP || this.userVo.isPvP2)
            {
               _loc5_ = -param1 * _loc2_ / this.userVo.allhpMax;
               _loc5_ = _loc5_ * (1 + _loc10_ * noSummonCount);
            }
            _loc8_ = BattleModelManager.getIns().getRandom("WK.onDamage");
            SimpleTextLog.getIns().log3("damage=",param1,"ratio=" + _loc5_,"rnd=" + _loc8_);
            if(_loc5_ > 0)
            {
               this.noSummonCount++;
            }
            if(_loc8_ < _loc5_)
            {
               _loc4_ = getSkillConfigVoByAnimationName("skill7");
               for each(var _loc3_:TakeSkillParam in this.userVo.takeSkills)
               {
                  if(_loc3_.skid == _loc4_.id)
                  {
                     RelaseSkill(_loc4_,this.GetPosition().clone(),this.GetDirection().clone());
                     this.noSummonCount = 0;
                     break;
                  }
               }
            }
         }
      }
      
      override public function GetIsTransforming() : Boolean
      {
         return this.userVo.isTransforming;
      }
      
      override protected function ReleaseMyBuff(param1:SkillConfigVO) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         super.ReleaseMyBuff(param1);
         var _loc3_:Array = param1.getMybuff();
         param1.name;
         if(_loc3_)
         {
            if(param1.actionName == "skill5")
            {
               _lastSkill5Buff = _loc3_.concat();
               _loc2_ = getSkill5MyBuff();
               if(_loc2_)
               {
                  _lastSkill5Buff = _lastSkill5Buff.concat(_loc2_);
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.length)
                  {
                     BuffManager.getIns().createBuffs(_loc2_[_loc4_],this,null);
                     _loc4_++;
                  }
               }
            }
         }
      }
      
      override public function Transforming(param1:Object, param2:Object, param3:int, param4:UserVO = null) : void
      {
         var _loc8_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:Wk = null;
         var _loc6_:MoYuanEntity = null;
         super.Transforming(param1,param2,param3,param4);
         _loc8_ = 0;
         while(_loc8_ < this.gameObject.childrensGameObject.length)
         {
            _loc7_ = this.gameObject.childrensGameObject[_loc8_];
            _loc5_ = _loc7_.getComponent(Wk) as Wk;
            _loc6_ = _loc7_.getComponent(MoYuanEntity) as MoYuanEntity;
            if(_loc6_)
            {
               _loc6_.Close();
            }
            _loc8_++;
         }
      }
      
      override protected function TransformingBack() : void
      {
         super.TransformingBack();
         if(!_skill5)
         {
            removeSKill5(getSkillByAc("skill5"));
         }
         else
         {
            getSkillByAc("skill5").inUsing = true;
         }
      }
      
      public function ToRemoveSkill5() : void
      {
         var _loc1_:SkillConfigVO = null;
         if(this._skill5)
         {
            _loc1_ = getSkillByAc("skill5");
            removeSKill5(_loc1_);
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         this.checkOnAttackedSecret(param1,param2);
      }
      
      protected function checkOnAttackedSecret(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc12_:int = 0;
         var _loc7_:CheatVO = null;
         var _loc8_:Object = null;
         var _loc4_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc5_:Array = null;
         var _loc10_:int = 0;
         var _loc3_:Array = param1.takeSecretSkills || [];
         _loc12_ = 0;
         while(_loc12_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc12_];
            _loc8_ = _loc7_.custom || {};
            if(_loc8_.trigger == 2 && _loc8_.skillId == param1.skillConfig.id)
            {
               _loc4_ = _loc8_.baseRatio + (param1.skillConfig.getRealLevel() * 5 - param2.userVo.level) * _loc8_.volatilityRatio;
               _loc4_ = Math.min(_loc4_,_loc8_.maxRatio);
               _loc4_ = Math.max(_loc4_,0);
               _loc9_ = GameFrame.battleModelManager.getRandom("trigger2");
               _loc6_ = Number(_loc7_.SecretObj.time || -45);
               _loc11_ = Number(_loc8_.cd || 0);
               if(_loc9_ <= _loc4_ && GameFrame.time - _loc6_ >= _loc11_)
               {
                  _loc5_ = [];
                  _loc10_ = 0;
                  while(_loc10_ < _loc7_.buffs.length)
                  {
                     BuffManager.getIns().createBuffs(_loc7_.buffs[_loc10_],this,param2,null,null,null,{"skc":param1.skillConfig});
                     _loc10_++;
                  }
                  this.currCvo = _loc7_;
                  this.currCvoState = this.CurrentState;
               }
            }
            _loc12_++;
         }
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         super.onAnimationPlayCompleteAfter();
      }
      
      override protected function checkTakeSecretSkill(param1:SkillParam, param2:int = 0) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = [1101060,1101590,1101600,1101601,1101050];
         var _loc4_:Array = [1101260,1101290,1101300,1101301,1101400];
         if(param1.skillConfigToSecret)
         {
            _loc5_ = _loc4_.indexOf(param1.skillConfigToSecret.id);
            if(_loc5_ > -1)
            {
               param1.skillConfigToSecret = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_[_loc5_]);
            }
         }
         super.checkTakeSecretSkill(param1,param2);
      }
      
      override protected function getIsTakeSecret(param1:SkillConfigVO) : Object
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Array = [1101060,1101590,1101600,1101601,1101050];
         var _loc3_:Array = [1101260,1101290,1101300,1101301,1101400];
         if(param1)
         {
            _loc6_ = param1.id;
            _loc5_ = _loc3_.indexOf(_loc6_);
            if(_loc5_ > -1)
            {
               _loc6_ = int(_loc2_[_loc5_]);
            }
            if(_loc6_ == 1101601)
            {
               _loc6_ = 1101600;
            }
            if(_loc6_ == 1101622)
            {
               _loc6_ = 1101620;
            }
            _loc4_ = this.userVo.getSecretSkillBySkillId(_loc6_);
            if(_loc4_)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      private function takeSecretSkillToSummon(param1:CharEntity, param2:String) : void
      {
         var _loc18_:Array = null;
         var _loc19_:Object = null;
         var _loc16_:int = 0;
         var _loc6_:CheatVO = null;
         var _loc3_:Number = NaN;
         var _loc12_:ExpConfigVO = null;
         _loc12_ = null;
         _loc16_ = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Array = null;
         var _loc15_:int = 0;
         var _loc7_:Object = null;
         var _loc13_:Object = null;
         param1.userVo.secretSkillTag = 2;
         var _loc20_:SkillConfigVO = this.getSkillConfigVoByAnimationName(param2);
         var _loc14_:SkillParam = new SkillParam();
         _loc14_.skillConfig = _loc20_;
         _loc14_.skillConfigToSecret = _loc20_;
         this.checkTakeSecretSkill(_loc14_,2);
         if(_loc14_.takeSecretSkills)
         {
            _loc18_ = [];
            _loc19_ = {};
            _loc16_ = 0;
            while(_loc16_ < _loc14_.takeSecretSkills.length)
            {
               _loc6_ = _loc14_.takeSecretSkills[_loc16_];
               for(var _loc11_:String in _loc6_.attrs)
               {
                  _loc3_ = _loc6_.attrs[_loc11_] * this.userVo[_loc11_];
                  if(_loc11_ == "lucky")
                  {
                     _loc12_ = UserModelManager.getIns().getExpConfig(this.userVo.level);
                     _loc3_ = (this.userVo.lucky + _loc12_.luckyMax * 2) * _loc14_.getCheatValue("lucky");
                  }
                  else if(_loc11_ == "critical")
                  {
                     _loc12_ = UserModelManager.getIns().getExpConfig(this.userVo.level);
                     _loc3_ = (this.userVo.critical + _loc12_.criticalMax * 2) * _loc14_.getCheatValue("critical");
                  }
                  var _loc21_:String = _loc11_;
                  var _loc22_:Number = param1.userVo[_loc21_] + _loc3_;
                  param1.userVo[_loc21_] = _loc22_;
               }
               _loc16_++;
            }
            UserVO(param1.userVo).updateSecretSkill(_loc19_);
         }
         var _loc17_:UserVO = this.userVo as UserVO;
         var _loc9_:Array = [[1101010,1101110],[1101020,1101120],[1101030,1101130],[1101040,1101140],[1101080,1101180],[1101620,1101220]];
         _loc16_ = 0;
         while(_loc16_ < _loc9_.length)
         {
            _loc5_ = int(_loc9_[_loc16_][1]);
            _loc8_ = int(_loc9_[_loc16_][0]);
            _loc4_ = _loc17_.getSecretSkillBySkillId(_loc8_);
            if(_loc4_)
            {
               _loc15_ = 0;
               while(_loc15_ < _loc4_.length)
               {
                  _loc7_ = _loc4_[_loc15_];
                  if(_loc7_)
                  {
                     _loc13_ = SecretSkillConfigProxy.getConfigById(_loc7_.id,false);
                     if(_loc13_)
                     {
                        if(!_loc13_.skillAttrT && _loc13_.paramLink)
                        {
                           if(_loc13_.paramLink == "param1")
                           {
                              for each(var _loc10_:SkillConfigVO in param1.userVo.configVo.skills)
                              {
                                 if(_loc10_.id == _loc5_)
                                 {
                                    _loc10_.data = _loc10_.datas[1];
                                 }
                              }
                           }
                        }
                     }
                  }
                  _loc15_++;
               }
            }
            _loc16_++;
         }
      }
      
      override public function toWushuan() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Vector.<BuffVO> = undefined;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         if(!this.userVo.isUsingWuShuan)
         {
            _loc2_ = true;
         }
         super.toWushuan();
         if(this.userVo.isUsingWuShuan && _loc2_)
         {
            this._lastPressTime = GameFrame.time;
         }
         else if(this.userVo.isUsingWuShuan)
         {
            if(GameFrame.time - this._lastPressTime > 3)
            {
               if(_TransformingTimeUpDelay)
               {
                  _loc5_ = 0;
                  _loc3_ = BuffManager.getIns().getEntityBuffs(this);
                  _loc1_ = [6001001,6001001,23000201];
                  _loc5_ = 0;
                  while(_loc5_ < _loc1_.length)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _loc3_.length)
                     {
                        if(_loc1_[_loc5_] == _loc3_[_loc4_].config.id)
                        {
                           BuffManager.getIns().delBuff(_loc3_[_loc4_]);
                           _loc3_.splice(_loc4_,1);
                           break;
                        }
                        _loc4_++;
                     }
                     _loc5_++;
                  }
                  GameFrame.juggler.remove(_TransformingTimeUpDelay);
                  TransformingBack();
                  _TransformingTimeUpDelay = null;
               }
            }
         }
      }
      
      private function getSkill5MyBuff() : Array
      {
         var _loc6_:int = 0;
         var _loc1_:Number = NaN;
         var _loc4_:Array = [];
         var _loc5_:SkillConfigVO = getSkillByAc("skill5");
         if(!_loc5_.custom)
         {
            return _loc4_;
         }
         var _loc2_:Array = _loc5_.custom.myBuff;
         var _loc3_:Array = _loc5_.custom.myBuffLevInterval;
         if(this.userVo.isPvP || this.userVo.isPvP2)
         {
            _loc2_ = _loc5_.custom.pvpMyBuff || [];
            _loc3_ = _loc5_.custom.pvpMyBuffLevInterval || [];
         }
         var _loc7_:int = _loc5_.level;
         if(_loc7_ >= CommonConfig.maxSkillLevel)
         {
            _loc7_ = CommonConfig.maxSkillLevel;
         }
         if(_loc2_ && _loc2_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(!_loc3_)
               {
                  throw new Error("myBuffLevInterval=null,id=" + _loc5_.id);
               }
               _loc1_ = _loc2_[_loc6_] * 100 + int((_loc7_ - 1) / _loc3_[_loc6_]) + 1;
               if(!BuffManager.getIns().getBuffConfigById(_loc1_))
               {
                  _loc1_ = _loc2_[_loc6_] * 100 + int(0 / _loc3_[_loc6_]) + 1;
               }
               _loc4_.push(_loc1_);
               _loc6_++;
            }
         }
         return _loc4_;
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:* = null;
         if(param3.shootAssetLink == "effect_7")
         {
         }
         super.OnCreateSkill(param1,param2,param3);
      }
   }
}

