package prefabs.scripts.roles.bls
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.skill.Skill5Control;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.media.SoundChannel;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.DragonBoneManager;
   import models.managers.UserModelManager;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.UserVO;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   
   public class Bl extends ManEntity
   {
      
      public static var OPEN_YY:Boolean = false;
      
      private var _skill5:Boolean;
      
      private var _newWeapon:Boolean;
      
      private var _hasReleaseSkill:Boolean;
      
      private var _lastSkill3Buff:Array;
      
      private var _lastSkill5Buff:Array;
      
      private var currCvoState:Object;
      
      private var currCvo:CheatVO;
      
      private var _skill3Scale:Number = 0;
      
      private var _skill3PressKey:String;
      
      private var _skill3CurrTime:Number = 0;
      
      private var _skill3MaxTime:Number = 0.5;
      
      private var sword3:GameObject;
      
      private var swords:Vector.<DragonBoneAnimator> = new Vector.<DragonBoneAnimator>();
      
      private var swordCurrTime:Number = 0;
      
      private var swordCount:Number = 0;
      
      private var swordMaxTime:Number = 0;
      
      private var delayUpdateSwordTime:Number = 0;
      
      private var _manFrameControl:ManFrameControl;
      
      private var _showSword:Boolean;
      
      private var _skill1OnSkyNum:int;
      
      private var _skill6OnSkyNum:int;
      
      private var sword3_full:DragonBoneAnimator;
      
      private var sword3_release:DragonBoneAnimator;
      
      private var skill7cd:Number = 0;
      
      private var skill7_ji_cheatVO:CheatVO;
      
      private var _swordTimeScale:Number = 1;
      
      private var _powerMaxScale:Number = 1;
      
      private var skill5cd:Number = 0;
      
      private var sound_skill3:SoundChannel;
      
      private var _skillConfig5:SkillConfigVO;
      
      public function Bl(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc2_:Vector.<SkillConfigVO> = undefined;
         var _loc4_:int = 0;
         super.Awake();
         if(DragonBoneAnimator(this._animator))
         {
            DragonBoneAnimator(this._animator).fixedTime = true;
         }
         _manFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
         ToPlayIdle();
         if(this.userVo.charId == 2017 || this.userVo.charId == 2087)
         {
            this.checkShowSword();
         }
         var _loc3_:Array = [1007010,1007020,1007030,1007040,1007060,1007070,1107010,1107020,1107030,1107032,1107040,1107060,1107090,1107100,1207110,1107042];
         for each(var _loc1_:SkillConfigVO in this.manConfig.skills)
         {
            if(_loc3_.indexOf(_loc1_.id) > -1)
            {
               _loc1_.addXpBySkillId = _loc1_.id + 1;
            }
            _loc2_ = _loc1_.subs;
            if(_loc2_ && _loc2_.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  if(_loc3_.indexOf(_loc2_[_loc4_].id) > -1)
                  {
                     _loc2_[_loc4_].addXpBySkillId = _loc2_[_loc4_].id + 1;
                     break;
                  }
                  _loc4_++;
               }
            }
            if(_loc1_.actionName == "skill3" && _loc1_.custom)
            {
               _skill3MaxTime = _loc1_.custom.maxTime || _skill3MaxTime;
            }
         }
         if(Bl.OPEN_YY)
         {
            this.userVo.isYinYangSkillEffect = this.userVo.isYinYang;
         }
         else
         {
            this.userVo.isYinYang = true;
            this.userVo.isYinYangSkillEffect = true;
         }
      }
      
      private function takeSword() : void
      {
         var _loc8_:int = 0;
         var _loc2_:DragonBoneAnimator = null;
         var _loc6_:NativeFactory = null;
         var _loc3_:int = 0;
         var _loc5_:Armature = null;
         var _loc7_:GameObject = null;
         _loc7_ = null;
         _loc7_ = null;
         this.sword3 = new GameObject();
         this.sword3.Awake();
         this.sword3.zSort = this.gameObject.zSort - 1;
         this.sword3.orientation = "scalex";
         GameFrame.scene.addChild(this.sword3);
         this.swordMaxTime = 5;
         this.swordCount = 3;
         var _loc4_:Object = getSkillConfigVoByAnimationName("SkillPassive1").custom;
         if(_loc4_)
         {
            this.swordMaxTime = _loc4_.swordMaxTime || this.swordMaxTime;
         }
         this.swordCurrTime = 0;
         var _loc9_:Array = [new Vector2D(-90,-100),new Vector2D(-55,-120),new Vector2D(-20,-140)];
         var _loc1_:Array = [0,0,0];
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc2_ = new DragonBoneAnimator();
            _loc6_ = manRes.DragonFactorys[0];
            _loc3_ = 0;
            while(_loc3_ < manRes.ArmatureDragonArr.length)
            {
               if(manRes.ArmatureDragonArr[_loc3_].indexOf("skill9_2") > -1)
               {
                  _loc6_ = manRes.ArmatureDragonArr[_loc3_][0];
                  break;
               }
               _loc3_++;
            }
            _loc5_ = _loc6_.buildArmature("skill9_2");
            _loc2_.addArmature(_loc5_);
            DragonBoneManager.getIns().addOtherArmature(_loc5_);
            _loc2_.Fps = 30;
            _loc2_.init();
            _loc7_ = new GameObject();
            _loc7_.rotation = _loc1_[_loc8_];
            _loc7_.addComponent(_loc2_);
            _loc7_.setPosition(_loc9_[_loc8_]);
            this.swords.push(_loc2_);
            _loc7_.noZsort = true;
            this.sword3.addChildAt(_loc7_,0);
            _loc7_.start();
            _loc7_.Awake();
            if(_loc8_ == 0)
            {
               _loc2_ = new DragonBoneAnimator();
               _loc5_ = _loc6_.buildArmature("skill9_2_1");
               _loc2_.addArmature(_loc5_);
               DragonBoneManager.getIns().addOtherArmature(_loc5_);
               _loc2_.Fps = 30;
               _loc2_.init();
               _loc7_ = new GameObject();
               _loc7_.rotation = _loc1_[_loc8_];
               _loc7_.addComponent(_loc2_);
               _loc7_.setPosition(_loc9_[_loc8_]);
               _loc7_.noZsort = true;
               this.sword3.addChild(_loc7_);
               _loc7_.start();
               _loc7_.Awake();
               this.sword3_full = _loc2_;
               _loc7_.active = false;
               _loc2_ = new DragonBoneAnimator();
               _loc5_ = _loc6_.buildArmature("skill9_2_2");
               _loc2_.addArmature(_loc5_);
               DragonBoneManager.getIns().addOtherArmature(_loc5_);
               _loc2_.Fps = 30;
               _loc2_.init();
               _loc7_ = new GameObject();
               _loc7_.rotation = _loc1_[_loc8_];
               _loc7_.addComponent(_loc2_);
               _loc7_.setPosition(_loc9_[_loc8_]);
               _loc7_.noZsort = true;
               this.sword3.addChild(_loc7_);
               _loc7_.start();
               _loc7_.Awake();
               this.sword3_release = _loc2_;
               _loc7_.active = false;
            }
            _loc8_++;
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc5_:SkillConfigVO = null;
         var _loc6_:int = 0;
         var _loc4_:Boolean = false;
         super.toAttack(param1,param2);
         if(_skill5 && _newWeapon)
         {
            _loc3_ = getSkillByAc(param1);
            if(_loc3_)
            {
               this.calCd(_loc3_,param1);
            }
         }
         if(CurrentState == "skill5")
         {
            _skill5 = true;
            _newWeapon = true;
            skill5cd = GameFrame.time;
            _skillConfig5 = param2;
         }
         if(CurrentState == "skill1")
         {
            if(!this.onGround)
            {
               _skill1OnSkyNum = _skill1OnSkyNum + 1;
               if(_skill1OnSkyNum > 0)
               {
                  getSkillByAc("skill1").enabled = false;
               }
            }
         }
         if(CurrentState == "skill6")
         {
            if(!this.onGround)
            {
               _skill6OnSkyNum = _skill6OnSkyNum + 1;
               if(_skill6OnSkyNum > 0)
               {
                  getSkillByAc("skill6").enabled = false;
               }
            }
         }
         if(CurrentState == "skill3")
         {
            _loc5_ = getSkillByAc("skill3");
            _loc5_.hurtHp = 0;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.subs.length)
            {
               _loc5_.subs[_loc6_].hurtHp = 0;
               _loc6_++;
            }
         }
         else if(CurrentState == "skill7" || CurrentState == "skill11")
         {
            this.releaseYinYangBuff(param2.custom,param2.getRealLevel());
         }
         else if(CurrentState == "skill9")
         {
            if(this.swordCount > 0)
            {
               updateSword(this.swordMaxTime);
            }
         }
         else if(CurrentState == "skill10")
         {
            _loc4_ = getSkill10Take17101001();
            if(this.swordCount > 0 && _loc4_)
            {
               updateSword(this.swordMaxTime * 0.2);
            }
         }
         else if(CurrentState == "skill12")
         {
            checkAddPower(param2);
         }
         releaseSword();
      }
      
      private function getSkill10Take17101001() : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         var _loc4_:SkillConfigVO = getSkillByAc("skill10");
         var _loc2_:Array = this.getIsTakeSecret(_loc4_) as Array;
         if(!_loc2_)
         {
            return false;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc1_ = int(_loc3_.id);
            if(_loc1_ == 17101001)
            {
               return true;
            }
            _loc5_++;
         }
         return false;
      }
      
      private function checkAddPower(param1:SkillConfigVO) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc6_:Object = null;
         var _loc5_:Object = null;
         var _loc3_:Array = this.getIsTakeSecret(param1) as Array;
         if(_loc3_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc7_];
               _loc2_ = int(_loc4_.id);
               _loc6_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
               if(_loc6_ && _loc6_.custom && _loc6_.custom.indexOf("releaseAddPowerNum") > -1)
               {
                  _loc5_ = JSON.parse(_loc6_.custom).s;
                  this.onAddReleaseAddPowerNum(param1,_loc5_.releaseAddPowerNum);
               }
               _loc7_++;
            }
         }
      }
      
      private function releaseYinYangBuff(param1:Object, param2:int) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         if(UserModelManager.isLeiTing(this.userVo.charId))
         {
            _loc3_ = [];
            if(param1)
            {
               if(param2 >= CommonConfig.maxSkillLevel)
               {
                  param2 = CommonConfig.maxSkillLevel;
               }
               _loc4_ = 0;
               if(this.userVo.isYinYang && param1.yinBuffs)
               {
                  _loc4_ = 0;
                  while(_loc4_ < param1.yinBuffs.length)
                  {
                     if(param1.yinBuffsLevInterval)
                     {
                        _loc3_.push(param1.yinBuffs[_loc4_] * 100 + (int((param2 - 1) / param1.yinBuffsLevInterval[0] + 1)));
                     }
                     else
                     {
                        _loc3_.push(param1.yinBuffs[_loc4_]);
                     }
                     _loc4_++;
                  }
               }
               if(!this.userVo.isYinYang && param1.yangBuffs)
               {
                  _loc4_ = 0;
                  while(_loc4_ < param1.yangBuffs.length)
                  {
                     if(param1.yangBuffsLevInterval)
                     {
                        _loc3_.push(param1.yangBuffs[_loc4_] * 100 + (int((param2 - 1) / param1.yangBuffsLevInterval[0] + 1)));
                     }
                     else
                     {
                        _loc3_.push(param1.yangBuffs[_loc4_]);
                     }
                     _loc4_++;
                  }
               }
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  BuffManager.getIns().createBuffs(_loc3_[_loc4_],this,null);
                  _loc4_++;
               }
            }
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Boolean = false;
         var _loc3_:String = getRealSkillAc(param1);
         if(_skill5 && _newWeapon)
         {
            if(_loc3_ == "skill5")
            {
               if(GameFrame.time - skill5cd >= 0.5)
               {
                  _newWeapon = false;
                  _loc5_ = getSkillConfigVo(param1);
                  removeSKill5(_loc5_);
                  skill5cd = GameFrame.time;
               }
               return;
            }
         }
         if(_manFrameControl && _loc3_ == "skill7")
         {
            _loc4_ = _manFrameControl.getKeyW();
            if(_loc4_ && GameFrame.time - skill7cd >= 0.5)
            {
               this.userVo.isYinYang = !this.userVo.isYinYang;
               this.userVo.isYinYangSkillEffect = !this.userVo.isYinYangSkillEffect;
               SimpleTextLog.getIns().log2("this.userVo.isYinYang=" + this.userVo.isYinYang);
               toAttack("skill7_1",getSkillConfigVo(param1).subs[0]);
               replaceBuff(getSkillConfigVo(param1).custom);
               skill7cd = GameFrame.time;
               return;
            }
         }
         if(_manFrameControl && _loc3_ == "skill1")
         {
            if(!this.onGround && _skill1OnSkyNum > 0)
            {
               return;
            }
         }
         if(_manFrameControl && _loc3_ == "skill6")
         {
            if(!this.onGround && _skill6OnSkyNum > 0)
            {
               return;
            }
         }
         super.ToAttack(param1,param2);
         if(CurrentState == "skill3" && _loc3_ == "skill3")
         {
            _skill3CurrTime = 0;
            _skill3PressKey = param1;
         }
      }
      
      private function replaceBuff(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc10_:Array = null;
         var _loc12_:SkillConfigVO = null;
         var _loc13_:int = 0;
         var _loc2_:Vector.<BuffVO> = undefined;
         var _loc6_:int = 0;
         var _loc11_:BuffVO = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:IBuff = null;
         var _loc4_:BuffVO = null;
         SimpleTextLog.getIns().log2(JSON.stringify(param1));
         var _loc3_:Array = param1.replaceBuffs;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc10_ = _loc3_[_loc7_];
            _loc12_ = getSkillByAc(_loc10_[0]);
            if(_loc12_)
            {
               if(_loc12_.actionName == ActionState.SkillPassive)
               {
                  _loc12_ = getSkillConfigVo(ActionState.SkillPassive);
                  _loc12_.level = 1;
               }
               _loc13_ = _loc12_.getRealLevel();
               if(_loc13_ >= CommonConfig.maxSkillLevel)
               {
                  _loc13_ = CommonConfig.maxSkillLevel;
               }
               _loc2_ = BuffManager.getIns().getBuffsBySender(this);
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc11_ = _loc2_[_loc6_];
                  _loc5_ = 1;
                  while(_loc5_ < _loc10_.length)
                  {
                     _loc8_ = _loc10_[_loc5_] * 100 + (int((_loc13_ - 1) / 1 + 1));
                     if(_loc11_.config.id == _loc8_)
                     {
                        if(_loc5_ == 1)
                        {
                           _loc8_ = _loc10_[2] * 100 + (int((_loc13_ - 1) / 1 + 1));
                        }
                        else if(_loc5_ == 2)
                        {
                           _loc8_ = _loc10_[1] * 100 + (int((_loc13_ - 1) / 1 + 1));
                        }
                        _loc9_ = _loc11_.receiveEntity;
                        BuffManager.getIns().delBuff(_loc11_);
                        BuffManager.getIns().createBuffs(_loc8_,this,_loc9_);
                        _loc4_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc9_,_loc8_);
                        _loc4_.nowTime = _loc11_.nowTime;
                        break;
                     }
                     _loc5_++;
                  }
                  _loc6_++;
               }
            }
            _loc7_++;
         }
      }
      
      override protected function getCdEnough(param1:SkillConfigVO) : Boolean
      {
         var _loc2_:Boolean = true;
         if(this.userVo.isRobot)
         {
            return true;
         }
         if(param1.actionName && param1.actionName.indexOf("_1") > -1)
         {
            param1 = getSkillConfigVoByAnimationName(param1.actionName.split("_")[0]);
         }
         var _loc3_:Number = param1.cdper;
         if(this.userVo.isQc || this.userVo.isPvP)
         {
            _loc3_ = param1.getpkCDPer();
         }
         else if(this.userVo.isFightWorldBoss)
         {
            _loc3_ = param1.getworldBossCDPer();
         }
         if(_loc3_ < 1)
         {
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:SkillConfigVO = null;
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         var _loc7_:String = _skill3PressKey;
         if(_loc7_ == "skill1" && param1 || _loc7_ == "skill2" && param2 || _loc7_ == "skill3" && param3 || _loc7_ == "skill4" && param4 || _loc7_ == "skill5" && param5)
         {
            if(CurrentState == "skill3")
            {
               _loc6_ = getSkillConfigVo(_loc7_);
               if(_newWeapon)
               {
                  _loc6_.subs[0].level = _loc6_.level;
                  _loc6_.subs[0].parent = _loc6_;
                  toAttack("skill3_3",_loc6_.subs[0]);
               }
               else
               {
                  _loc6_.subs[1].level = _loc6_.level;
                  _loc6_.subs[1].parent = _loc6_;
                  toAttack("skill3_2",_loc6_.subs[1]);
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc2_:Boolean = false;
         var _loc1_:SkillConfigVO = null;
         var _loc3_:SkillConfigVO = null;
         super.doIn1Second();
         if(this.userVo.charId == 2017 || this.userVo.charId == 2087)
         {
            if(UserVO(this.userVo).checkTakeSkill)
            {
               UserVO(this.userVo).checkTakeSkill = false;
               _loc2_ = false;
               for each(var _loc4_:TakeSkillParam in userVo.takeSkills)
               {
                  if(_loc4_ && _loc4_.isSkill())
                  {
                     _loc1_ = UserVO(this.userVo).getSkillConfigByID(_loc4_.skid);
                     if(_loc1_.actionName == "skill5")
                     {
                        _loc2_ = true;
                     }
                  }
               }
               if(!_loc2_ && this._skill5 && _skillConfig5)
               {
                  _newWeapon = false;
                  _loc3_ = _skillConfig5;
                  removeSKill5(_loc3_);
                  skill5cd = GameFrame.time;
               }
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc3_:* = null;
         var _loc4_:Vector.<BuffVO> = undefined;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:IComponent = null;
         super.doInAdvance(param1);
         if(this.userVo.mp <= 0 && _skill5)
         {
            _loc5_ = getSkillByAc("skill5");
            removeSKill5(_loc5_);
         }
         if(this.onGround || this.isFly)
         {
            this._skill1OnSkyNum = 0;
            getSkillByAc("skill1").enabled = true;
            this._skill6OnSkyNum = 0;
            if(getSkillByAc("skill6"))
            {
               getSkillByAc("skill6").enabled = true;
            }
         }
         if(CurrentState == "skill3")
         {
            if(_skill3Scale > 0)
            {
               this._animator.advanceTime(param1 * _skill3Scale);
               _skill3CurrTime += param1 * _skill3Scale;
            }
            _skill3CurrTime += param1;
            if(this.userVo.isRobot)
            {
               if(_skill3CurrTime >= _skill3MaxTime - 0.1)
               {
                  toAttack("skill3_2",getSkillConfigVo(_skill3PressKey).subs[1]);
               }
            }
            else if(_skill3CurrTime >= _skill3MaxTime)
            {
               _skill3CurrTime = _skill3MaxTime;
               HandSkillKeyUp(true,true,true,true,true);
            }
         }
         else
         {
            if(sound_skill3)
            {
               sound_skill3.stop();
            }
            sound_skill3 = null;
            if(_lastSkill3Buff)
            {
               _loc4_ = BuffManager.getIns().getEntityBuffs(this);
               _loc8_ = 0;
               _loc8_ = 0;
               while(_loc8_ < _lastSkill3Buff.length)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     if(_lastSkill3Buff[_loc8_] == _loc4_[_loc6_].config.id)
                     {
                        BuffManager.getIns().delBuff(_loc4_[_loc6_]);
                        _loc4_.splice(_loc6_,1);
                        break;
                     }
                     _loc6_++;
                  }
                  _loc8_++;
               }
               _lastSkill3Buff = null;
            }
         }
         var _loc7_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc7_ && _loc7_.id == 1307110)
         {
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.closeRoleAllSkill)
            {
               param1 = 0;
            }
            this.delayUpdateSwordTime += param1;
            if(this.delayUpdateSwordTime >= this.swordMaxTime / 5)
            {
               updateSword(this.swordMaxTime / 5 * this._swordTimeScale);
               this.delayUpdateSwordTime -= this.swordMaxTime / 5;
            }
         }
         if(this.sword3)
         {
            this.sword3.setPositionXY(this.GetPosition().x,this.GetPosition().y);
            this.sword3.SetDirection(this.gameObject.Direction);
         }
         _loc2_ = this.gameObject.getComponent(LeiTing);
         if(_loc7_ && _loc7_.id == 1307210)
         {
            if(!_loc2_)
            {
               this.gameObject.addComponent(new LeiTing(_loc7_,this.userVo as UserVO,this));
            }
         }
         else if(_loc2_)
         {
            this.gameObject.RemoveComponent(_loc2_);
            _loc2_.Destroy();
         }
         this.checkShowSword();
      }
      
      private function checkShowSword() : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc5_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc5_ && _loc5_.id == 1307110)
         {
            _loc6_ = true;
         }
         if(!_loc6_)
         {
            _loc4_ = getSkillByAc("skill9");
            if(_loc4_)
            {
               for each(var _loc1_:TakeSkillParam in this.userVo.takeSkills)
               {
                  if(_loc1_.skid == _loc4_.id)
                  {
                     _loc6_ = true;
                     break;
                  }
               }
            }
         }
         if(!_loc6_)
         {
            _loc2_ = getSkillByAc("skill10");
            if(_loc2_)
            {
               for each(_loc1_ in this.userVo.takeSkills)
               {
                  if(_loc1_.skid == _loc2_.id)
                  {
                     _loc3_ = getSkill10Take17101001();
                     _loc6_ = _loc3_;
                     break;
                  }
               }
            }
         }
         if(_showSword && !_loc6_)
         {
            _showSword = false;
            this.removeSword();
         }
         if(!_showSword && _loc6_)
         {
            _showSword = true;
            this.takeSword();
         }
      }
      
      private function removeSword() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GameObject = null;
         _loc2_ = 0;
         while(_loc2_ < this.swords.length)
         {
            _loc1_ = this.swords[_loc2_].gameObject;
            _loc1_.Destroy();
            _loc2_++;
         }
         this.swords.length = 0;
         this.swordCurrTime = 0;
         this.swordCount = 0;
      }
      
      override public function playSound(param1:String) : void
      {
         var _loc2_:String = null;
         if(_newWeapon)
         {
            if(param1.indexOf("skill") > -1)
            {
               _loc2_ = param1 + "_1";
            }
            else
            {
               _loc2_ = param1 + "_b";
            }
            if(param1 == "skill3_3")
            {
               _loc2_ = param1;
            }
            param1 = _loc2_;
         }
         if(param1 == "skill3" || param1 == "skill3_1")
         {
            if(!this.sound_skill3)
            {
               sound_skill3 = playLoopSound("skill3");
            }
         }
         else if(param1 == "skill6_5" || param1 == "skill6_5_1")
         {
            super.playSound("skill6_5");
         }
         else
         {
            super.playSound(param1);
         }
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         var _loc2_:String = null;
         if(_newWeapon)
         {
            if(param1.indexOf("skill") > -1)
            {
               _loc2_ = param1 + "_1";
            }
            else
            {
               _loc2_ = param1 + "_b";
            }
            if(param1 == "skill3_3")
            {
               _loc2_ = param1;
            }
            param1 = _loc2_;
         }
         super.AnimatorPlay(param1);
      }
      
      override protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc2_:String = param1;
         if(_newWeapon)
         {
            if(param1.indexOf("skill") > -1)
            {
               _loc2_ = param1 + "_1";
            }
            else
            {
               _loc2_ = param1 + "_b";
            }
         }
         return super.getSkillConfigVo(_loc2_);
      }
      
      override protected function getRealSkillAc(param1:String) : String
      {
         var _loc2_:String = super.getRealSkillAc(param1);
         if(_loc2_ && (_loc2_.indexOf("_1") > -1 || _loc2_.indexOf("_b") > -1))
         {
            _loc2_ = _loc2_.split("_")[0];
         }
         return _loc2_;
      }
      
      override protected function toPlayHb(param1:String) : void
      {
         super.toPlayHb(param1);
      }
      
      override protected function releaseSKillByBuff(param1:SkillConfigVO) : void
      {
         if(param1 && getSkillByAc("skill7") && param1.id == getSkillByAc("skill7").subs[1].id)
         {
            param1 = getSkillByAc("skill7").subs[1];
            param1;
         }
         super.releaseSKillByBuff(param1);
      }
      
      override protected function getOtherBuff(param1:SkillConfigVO) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = super.getOtherBuff(param1);
         var _loc3_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(_loc3_ && _loc3_.id == 1307010)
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
            _loc4_ = int(_loc3_.buffId[0]);
            if(_loc3_.level < 1)
            {
               _loc3_.level = 1;
            }
            _loc2_.push(_loc4_ * 100 + (int((_loc5_ - 1) / _loc3_.buffLevInterval[0] + 1)));
         }
         return _loc2_;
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
            else if(param1.actionName == "skill3")
            {
               _lastSkill3Buff = _loc3_.concat();
            }
         }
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
         _skill5 = false;
         _newWeapon = false;
         this.userVo.isYinYang = false;
         this.userVo.isYinYangSkillEffect = false;
         if(CurrentState == "idle")
         {
            this.AnimatorPlay("idle");
         }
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
         _lastSkill5Buff = null;
         param1.inUsing = false;
         var _loc3_:Array = this.userVo.getSecretSkillBySkillId(param1.id) || [];
         _loc3_.push({"id":17050001},{"id":17050002});
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            _loc2_ = int(_loc3_[_loc10_].id);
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
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc5_:int = 0;
         super.onHurted(param1,param2,param3);
         if(CurrentState == "skill3")
         {
            _loc4_ = getSkillByAc("skill3");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.subs.length)
            {
               _loc4_.subs[_loc5_].hurtHp += param3.getAllDamageValue();
               _loc5_++;
            }
         }
      }
      
      override public function OnCalDamageAfterBySelf(param1:DamageInfoParam, param2:SkillParam) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc3_:Object = null;
         super.OnCalDamageAfterBySelf(param1,param2);
         SimpleTextLog.getIns().log2("skillConfig.hurtHp===",param2.skillConfig.hurtHp);
         if(param2.skillConfig.hurtHp > 0)
         {
            _loc4_ = getSkillByAc("skill3");
            _loc3_ = _loc4_.custom;
            if(_loc3_)
            {
               param1.value += Math.min(param2.skillConfig.hurtHp * _loc3_.damageRatioA,this.userVo.allatk * _loc3_.damageRatioB);
            }
         }
      }
      
      private function updateSword(param1:Number) : void
      {
         var _loc5_:DragonBoneAnimator = null;
         var _loc3_:int = 0;
         if(this.swordCurrTime >= this.swordMaxTime * this.swordCount)
         {
            return;
         }
         this.swordCurrTime += param1;
         if(this.swordCurrTime >= this.swordMaxTime * this.swordCount)
         {
            this.swordCurrTime = this.swordMaxTime * this.swordCount;
         }
         var _loc2_:Vector.<DragonBoneAnimator> = this.swords;
         if(param1 == this.swordMaxTime)
         {
            _loc3_ = this.swordCurrTime / this.swordMaxTime;
            _loc5_ = _loc2_[_loc3_ - 1];
            this.sword3_full.gameObject.active = true;
            this.sword3_full.Play("skill9_2_1");
            this.sword3_full.gameObject.setPosition(_loc5_.gameObject.Position.clone());
         }
         var _loc4_:Number = this.swordCurrTime;
         _loc2_ = this.swords.concat();
         while(_loc4_ > 0)
         {
            if(_loc4_ - swordMaxTime < 0)
            {
               _loc5_ = _loc2_[0];
               _loc5_.armature.animation.gotoAndStop("skill9_2",int(_loc4_ / swordMaxTime * 6) * 0.0333);
               break;
            }
            _loc4_ -= swordMaxTime;
            _loc5_ = _loc2_.shift();
            _loc5_.armature.animation.gotoAndStop("skill9_2",0.19980000000000003);
            if(_loc2_.length == 0)
            {
               break;
            }
         }
      }
      
      private function releaseSword() : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc1_:Vector.<DragonBoneAnimator> = undefined;
         var _loc5_:DragonBoneAnimator = null;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         if(this.swordCount < 1)
         {
            return;
         }
         if(this.swordCurrTime < this.swordMaxTime)
         {
            return;
         }
         var _loc2_:Array = ["attack1","attack1_b","attack2","attack2_b","attack3","attack3_b","attack4","attack4_b","runAttack","runAttack_b","jumpAttack","jumpAttack_b","skill1","skill1_1","skill2","skill2_1","skill3_2","skill3_3","skill4","skill4_1","skill6","skill6_1","skill10","skill10_1","skillXp1","skillXp1_1"];
         if(_loc2_.indexOf(CurrentState) > -1)
         {
            _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(1307111,true);
            RelaseSkill(_loc4_,this.GetPosition().clone(),this.GetDirection().clone());
            _loc1_ = this.swords;
            _loc3_ = this.swordCurrTime / this.swordMaxTime;
            this.swordCurrTime -= this.swordMaxTime;
            _loc5_ = _loc1_[_loc3_ - 1];
            this.sword3_release.gameObject.active = true;
            this.sword3_release.Play("skill9_2_2");
            this.sword3_release.gameObject.setPosition(_loc5_.gameObject.Position.clone());
            _loc6_ = 0;
            while(_loc6_ < _loc1_.length)
            {
               _loc5_ = _loc1_[_loc6_];
               _loc5_.armature.animation.gotoAndStop("skill9_2",0);
               _loc6_++;
            }
            this.updateSword(0);
         }
      }
      
      override protected function onAddReleaseAddPowerNum(param1:SkillConfigVO, param2:int) : void
      {
         var _loc3_:LeiTing = null;
         super.onAddReleaseAddPowerNum(param1,param2);
         _loc3_ = this.gameObject.getComponent(LeiTing) as LeiTing;
         if(_loc3_)
         {
            _loc3_.AddPower(param2);
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc4_:LeiTing = null;
         super.onAttacked(param1,param2,param3);
         this.checkOnAttackedSecret(param1,param2);
         this.checkOnAttackedSecret4(param1,param2);
         _loc4_ = this.gameObject.getComponent(LeiTing) as LeiTing;
         if(_loc4_ && _loc4_.getPowerPercent() >= 1)
         {
            _loc4_.Release(this.userVo.isYinYang);
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(sword3)
         {
            sword3.Destroy();
            sword3 = null;
         }
         if(sound_skill3)
         {
            sound_skill3.stop();
            sound_skill3 = null;
         }
      }
      
      override protected function deadFade() : void
      {
         var _loc1_:Tween = null;
         super.deadFade();
         if(sword3)
         {
            _loc1_ = new Tween(sword3,1);
            _loc1_.fadeTo(0);
            GameFrame.juggler.add(_loc1_);
         }
      }
      
      override protected function after_releaseSecretSkillBuff(param1:SkillConfigVO, param2:CheatVO) : void
      {
         super.after_releaseSecretSkillBuff(param1,param2);
         if(param2.id == 17070001)
         {
            releaseYinYangBuff(param2.custom,getSkillByAc("skill7").getRealLevel());
         }
         else if(param2.id == 17070002)
         {
            if(this.userVo.isYinYang)
            {
            }
            releaseYinYangBuff(param2.custom,getSkillByAc("skill7").getRealLevel());
         }
         else if(param2.id == 17110001 || param2.id == 17110002)
         {
            releaseYinYangBuff(param2.custom,getSkillByAc("skill11").getRealLevel());
         }
      }
      
      protected function checkOnAttackedSecret(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc3_:Array = null;
         var _loc13_:Object = null;
         var _loc4_:CheatVO = null;
         var _loc16_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc14_:* = undefined;
         var _loc20_:int = 0;
         var _loc10_:Number = NaN;
         var _loc19_:int = 0;
         var _loc9_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc11_:Array = null;
         var _loc17_:int = 0;
         if(param1.skillConfig.id == 1107071)
         {
            _loc3_ = this.getIsTakeSecret(getSkillByAc("skill7")) as Array;
            if(_loc3_)
            {
               _loc16_ = getSkillByAc("skill7").getRealLevel();
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  _loc5_ = _loc3_[_loc7_];
                  _loc8_ = int(_loc5_.id);
                  _loc6_ = SecretSkillConfigProxy.getConfigById(_loc8_,false);
                  if(_loc6_ && _loc6_.id == 17070002)
                  {
                     if(!this.skill7_ji_cheatVO)
                     {
                        _loc4_ = new CheatVO();
                        _loc4_.id = _loc6_.id;
                        _loc4_.build(_loc6_,_loc5_.level,_loc16_);
                        _loc4_.SecretObj = _loc5_;
                        this.skill7_ji_cheatVO = _loc4_;
                     }
                     else
                     {
                        _loc4_ = this.skill7_ji_cheatVO;
                     }
                     _loc14_ = _loc4_.custom;
                     if(_loc14_.buffIds)
                     {
                        _loc4_.buffs.length = 0;
                        _loc20_ = 0;
                        while(_loc20_ < _loc14_.buffIds.length)
                        {
                           if(_loc14_.buffLevInterval[_loc20_] == 1)
                           {
                              _loc19_ = _loc16_;
                              if(_loc19_ >= CommonConfig.maxSkillLevel)
                              {
                                 _loc19_ = CommonConfig.maxSkillLevel;
                              }
                              _loc10_ = _loc14_.buffIds[_loc20_] * 100 + int((_loc19_ - 1) / _loc14_.buffLevInterval[_loc20_]) + 1;
                           }
                           else
                           {
                              _loc10_ = _loc14_.buffIds[_loc20_] * 100 + 1;
                           }
                           _loc4_.buffs.push(_loc10_);
                           _loc20_++;
                        }
                     }
                  }
                  _loc7_++;
               }
               if(_loc4_)
               {
                  _loc13_ = _loc4_.custom;
                  if(_loc13_.trigger == 2 && _loc13_.skillId == param1.skillConfig.id)
                  {
                     if(this.userVo.isYinYang)
                     {
                        _loc9_ = _loc13_.baseRatio + (param1.skillConfig.getRealLevel() * 5 - param2.userVo.level) * _loc13_.volatilityRatio;
                        _loc9_ = Math.min(_loc9_,_loc13_.maxRatio);
                        _loc9_ = Math.max(_loc9_,0);
                        SimpleTextLog.getIns().log2("cus=",JSON.stringify(_loc13_));
                        _loc15_ = GameFrame.battleModelManager.getRandom("trigger2");
                        SimpleTextLog.getIns().log2("ra=" + _loc9_,"rnd=" + _loc15_,"skill.level=" + param1.skillConfig.getRealLevel(),"hur.userVo.level=" + param2.userVo.level);
                        _loc12_ = Number(_loc4_.SecretObj.time || -45);
                        _loc18_ = Number(_loc13_.cd || 0);
                        SimpleTextLog.getIns().log2("cd=" + _loc18_,"lastReleaseTime=" + _loc12_,"nowtime=" + GameFrame.time);
                        if(_loc15_ <= _loc9_ && GameFrame.time - _loc12_ >= _loc18_)
                        {
                           _loc11_ = [];
                           _loc17_ = 0;
                           while(_loc17_ < _loc4_.buffs.length)
                           {
                              BuffManager.getIns().createBuffs(_loc4_.buffs[_loc17_],this,param2);
                              _loc17_++;
                           }
                           _loc4_.SecretObj.time = GameFrame.time;
                        }
                     }
                     else
                     {
                        this.releaseYinYangBuff(_loc13_,_loc16_);
                     }
                  }
               }
            }
         }
      }
      
      protected function checkOnAttackedSecret4(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc7_:int = 0;
         var _loc4_:CheatVO = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc3_:Array = param1.takeSecretSkills || [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc7_];
            _loc5_ = _loc4_.custom || {};
            if(_loc5_.childSkills is Array)
            {
               SimpleTextLog.getIns().log2("cus=",JSON.stringify(_loc5_));
               _loc6_ = 0;
               while(_loc6_ < _loc5_.childSkills.length)
               {
                  _loc4_.buildChildArr(_loc5_.childSkills[_loc6_]);
                  trigger_1(_loc4_,_loc5_.childSkills[_loc6_],param1,param2);
                  _loc6_++;
               }
            }
            else
            {
               trigger_1(_loc4_,_loc4_.custom || {},param1,param2);
            }
            _loc7_++;
         }
      }
      
      private function trigger_1(param1:CheatVO, param2:Object, param3:SkillParam, param4:EntityBase) : void
      {
         var _loc5_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         if(param2.trigger == 2 && param2.skillId == param3.skillConfig.id)
         {
            _loc5_ = param2.baseRatio + (param3.skillConfig.getRealLevel() * 5 - param4.userVo.level) * param2.volatilityRatio;
            _loc5_ = Math.min(_loc5_,param2.maxRatio);
            _loc5_ = Math.max(_loc5_,0);
            SimpleTextLog.getIns().log2("cus=",JSON.stringify(param2));
            _loc8_ = GameFrame.battleModelManager.getRandom("trigger2");
            SimpleTextLog.getIns().log2("ra=" + _loc5_,"rnd=" + _loc8_,"skill.level=" + param3.skillConfig.getRealLevel(),"hur.userVo.level=" + param4.userVo.level);
            _loc7_ = Number(param1.SecretObj.time || -45);
            _loc10_ = Number(param2.cd || 0);
            SimpleTextLog.getIns().log2("cd=" + _loc10_,"lastReleaseTime=" + _loc7_,"nowtime=" + GameFrame.time);
            if(_loc8_ <= _loc5_ && GameFrame.time - _loc7_ >= _loc10_)
            {
               _loc6_ = [];
               _loc9_ = 0;
               while(_loc9_ < param1.buffs.length)
               {
                  BuffManager.getIns().createBuffs(param1.buffs[_loc9_],this,param4,null,null,null,{"skc":param3.skillConfig});
                  _loc9_++;
               }
               param1.SecretObj.time = GameFrame.time;
            }
         }
      }
      
      override protected function getIsTakeSecret(param1:SkillConfigVO) : Object
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Array = [1107010,1107020,1107030,1107040,1107060,1107090,1107100,1107030];
         var _loc3_:Array = [1107011,1107021,1107031,1107041,1107061,1107091,1107101,1107033];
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
      
      public function To_SwordTimeScale(param1:Number) : void
      {
         this._swordTimeScale = param1;
      }
      
      public function To_PowerMaxScale(param1:Number) : void
      {
         var _loc2_:LeiTing = null;
         this._powerMaxScale = param1;
         _loc2_ = this.gameObject.getComponent(LeiTing) as LeiTing;
         if(_loc2_)
         {
            _loc2_.powerMax = _loc2_.oldPowerMax * param1;
         }
      }
      
      override public function GetCurrentActionState() : String
      {
         var _loc1_:String = super.GetCurrentActionState();
         if(_loc1_ == "skill3_2" || _loc1_ == "skill3_3")
         {
            _loc1_ = "skill3";
         }
         return _loc1_;
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:* = null;
         if(param3.shootAssetLink == "skillXp2_2")
         {
            playSound("skillXp2_2");
         }
         else if(param3.shootAssetLink == "skill6_5")
         {
            playSound("skill6_5");
         }
         super.OnCreateSkill(param1,param2,param3);
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
         if(sound_skill3)
         {
            sound_skill3.stop();
            sound_skill3 = null;
         }
      }
      
      override public function breakAction(param1:Object, param2:SkillConfigVO, param3:String) : void
      {
         var _loc4_:Vector.<SkillEntity> = undefined;
         var _loc6_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:SkillControl = null;
         if(!param2 && !param3)
         {
            _loc4_ = SkillEntity.getByParents(this);
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc7_ = _loc4_[_loc6_].ga;
               if(_loc7_)
               {
                  _loc5_ = _loc7_.getComponent(SkillControl) as Skill5Control;
                  if(_loc5_)
                  {
                     _loc5_.ToTimeUp();
                     _loc7_.advanceTime(0);
                  }
               }
               _loc6_++;
            }
            _loc4_.length = 0;
         }
         super.breakAction(param1,param2,param3);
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
      
      override protected function getWuShuanEffectWidth() : int
      {
         return 470;
      }
      
      override protected function stopSoundEff(param1:String) : void
      {
         var _loc2_:String = null;
         if(_newWeapon)
         {
            if(param1.indexOf("skill") > -1)
            {
               _loc2_ = param1 + "_1";
            }
            else
            {
               _loc2_ = param1 + "_b";
            }
            if(param1 == "skill3_3")
            {
               _loc2_ = param1;
            }
            param1 = _loc2_;
         }
         super.stopSoundEff(param1);
      }
   }
}

