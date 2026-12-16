package prefabs.scripts.roles.yys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.ai.actions.DogFollowAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Bone;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import nape.phys.Material;
   import prefabs.scripts.HorseEntity;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   import prefabs.scripts.roles.YJ;
   import viewers.entitys.enemys.E1700401;
   
   public class YyDogEntity extends MonsterEntity
   {
      
      private var _followFlyAI:DogFollowAI;
      
      private var _skill2_1:GameObject;
      
      private var _skill2_2:GameObject;
      
      private var _skill2_2_1:GameObject;
      
      private var _skill2_4:GameObject;
      
      private var _parChar:ManEntity;
      
      private var _followDistanceX:int;
      
      private var _roleUserVo:UserVO;
      
      private var _custom:Object;
      
      private var _currPhase:int = 0;
      
      private var _scaleTo:Number;
      
      private var _scaleFrame:int;
      
      private var _oldScale:Number;
      
      private var _tempScale:Number;
      
      private var _lastPhase:int;
      
      private var _skillLv:int;
      
      private var _replaceBone:Boolean;
      
      public var nextSkill2:Boolean;
      
      private var _cloneScreen:ScreenRangeConfigVO;
      
      public function YyDogEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      public function get currPhase() : int
      {
         return _currPhase;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
         EventManager.on("evt_nextScreen",on_nextScreen);
      }
      
      private function on_nextScreen(param1:ScreenRangeConfigVO) : void
      {
         if(this.gameObject.screenRangeConfigVo)
         {
            if(!_cloneScreen)
            {
               _cloneScreen = this.gameObject.screenRangeConfigVo.clone();
            }
            _cloneScreen.x = param1.x;
            _cloneScreen.y = param1.y;
            _cloneScreen.width = param1.width;
            _cloneScreen.height = param1.height;
            this.gameObject.screenRangeConfigVo = _cloneScreen;
         }
      }
      
      public function get parChar() : ManEntity
      {
         return _parChar;
      }
      
      public function set parChar(param1:ManEntity) : void
      {
         _parChar = param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc8_:int = 0;
         var _loc4_:Boolean = false;
         var _loc3_:Vector.<IAIUnit> = undefined;
         var _loc6_:RigidBody = null;
         var _loc7_:RigidBody = null;
         var _loc2_:RigidBody = null;
         if(this.parChar && this.parChar.isDie && !isDie)
         {
            this.GoToDie();
            return;
         }
         if(this.parChar)
         {
            if(this.parChar.userVo.isQc || this.parChar.userVo.isPvP)
            {
               if(this.parChar.CanAI == false)
               {
                  return;
               }
            }
            if(!this.parChar.active)
            {
               this.gameObject.visible = false;
               return;
            }
            if(this.gameObject.visible == false)
            {
               this.gameObject.visible = true;
            }
         }
         else
         {
            parChar = this.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
            _roleUserVo = parChar.userVo as UserVO;
            this._custom = parChar.manConfig.custom;
         }
         checkReplaceArma();
         super.doInAdvance(param1);
         var _loc5_:Boolean = true;
         if(this.gameObject.childrensGameObject && this.gameObject.childrensGameObject.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < this.gameObject.childrensGameObject.length)
            {
               if(this.gameObject.childrensGameObject[_loc8_].isDie == false)
               {
                  _loc5_ = false;
                  break;
               }
               _loc8_++;
            }
            if(_loc5_ == false)
            {
               this.gameObject.visible = false;
               return;
            }
         }
         if(this.gameObject.visible == false)
         {
            this.gameObject.visible = true;
         }
         if(!this.isInAttacking)
         {
            _loc4_ = false;
            _loc3_ = this.GetManInAttackRangeView("attack1");
            if(_loc3_.length > 0 && _loc4_)
            {
               ToAttack("attack1");
            }
         }
         if(!this.isInAttacking)
         {
            Follow();
         }
         if(CurrentState == "walk")
         {
            if(_followFlyAI)
            {
               this._followFlyAI.advanceTime(param1);
            }
            if(this.body && this.body.Velocity.x < 1 && (parChar && parChar.CurrentState == "idle"))
            {
            }
         }
         if(this.manConfig.id == 2035)
         {
            if(_skill2_1 && _skill2_2)
            {
               _loc6_ = _skill2_1.getComponent(RigidBody) as RigidBody;
               _loc7_ = _skill2_2.getComponent(RigidBody) as RigidBody;
               if(_loc6_ && _loc7_)
               {
                  _loc7_.Velocity = _loc6_.Velocity;
               }
            }
            if(_skill2_4 && _skill2_2_1)
            {
               _loc6_ = _skill2_4.getComponent(RigidBody) as RigidBody;
               _loc2_ = _skill2_2_1.getComponent(RigidBody) as RigidBody;
               if(_loc6_ && _loc2_)
               {
                  _loc2_.Velocity = _loc6_.Velocity;
               }
            }
         }
      }
      
      private function checkReplaceArma() : void
      {
         var _loc6_:int = 0;
         var _loc5_:Number = NaN;
         var _loc8_:Array = null;
         var _loc2_:int = 0;
         var _loc7_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:DragonBoneAnimator = null;
         var _loc3_:Bone = null;
         var _loc1_:Boolean = false;
         if(this._animator)
         {
            _loc6_ = getPhase();
            if(_currPhase != _loc6_)
            {
               _currPhase = _loc6_;
               _scaleFrame = 10;
               _scaleTo = _custom.power.scale[_loc6_ - 1];
               if(isNaN(_oldScale))
               {
                  _scaleFrame = 0;
                  _oldScale = _scaleTo;
                  this._animator.Display.scaleX = this._animator.Display.scaleY = _scaleTo;
               }
               _tempScale = _oldScale;
               _replaceBone = true;
               EventManager.emit("onDogPhaseUpdate",this._roleUserVo);
            }
            if(_scaleFrame > 0)
            {
               _scaleFrame = _scaleFrame - 1;
               _tempScale = _loc5_ = _tempScale + (_scaleTo - _tempScale) / 10;
               if(_scaleFrame <= 0)
               {
                  _oldScale = _loc5_ = _scaleTo;
               }
               this._animator.Display.scaleX = this._animator.Display.scaleY = _loc5_;
            }
         }
         if(_replaceBone && !this.isInAttacking)
         {
            _replaceBone = false;
            if(this._custom.bones && this._custom.bones[this.manConfig.id])
            {
               _loc8_ = this._custom.bones[this.manConfig.id][0];
               _loc2_ = this._currPhase;
               if(_loc2_ > this._custom.bones[this.manConfig.id].t)
               {
                  _loc2_ = int(this._custom.bones[this.manConfig.id].t);
               }
               _loc7_ = this._custom.bones[this.manConfig.id][_loc2_];
               _loc9_ = 0;
               while(_loc9_ < _loc8_.length)
               {
                  _loc4_ = this._animator as DragonBoneAnimator;
                  _loc3_ = _loc4_.armature.getBone(_loc8_[_loc9_]);
                  if(_loc3_)
                  {
                     _loc1_ = false;
                     if(_loc7_.indexOf(_loc3_.name) > -1)
                     {
                        _loc1_ = true;
                     }
                     _loc3_.visible = _loc1_;
                  }
                  _loc9_++;
               }
            }
         }
      }
      
      private function getPhase() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = this._roleUserVo.currPowerNum;
         var _loc3_:int = 0;
         while(_loc1_ >= _custom.power.max[_loc2_])
         {
            _loc3_++;
            _loc2_++;
         }
         return _loc3_;
      }
      
      private function Follow() : void
      {
         var _loc2_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(!this._followFlyAI)
         {
            this._followFlyAI = new DogFollowAI(this,this.gameObject.parentGameObject,new Point(-this._followDistanceX,0));
         }
         _loc2_ = this.gameObject.parentGameObject.Position.clone();
         _loc2_.x -= this.gameObject.parentGameObject.DirectionX * this._followDistanceX;
         if(_loc2_.subtract(this.GetPosition()).length > 20)
         {
            _loc1_ = _loc2_.subtract(this.GetPosition());
            _loc1_.normalize();
            SetCurrentState("walk");
         }
         else if(_loc2_.subtract(this.GetPosition()).length < 6 && CurrentState == "walk")
         {
            ToIdle();
            ToWalk(Vector2D.zero);
            this.SetDirection(this.parChar.GetDirection().clone());
            this.gameObject.setPosition(_loc2_);
         }
         if(CurrentState == "idle" || CurrentState == "walk")
         {
            _loc2_ = this.gameObject.parentGameObject.Position.clone();
            if(_loc2_.subtract(this.GetPosition()).length > this._followDistanceX + 250)
            {
               if(this._followFlyAI)
               {
                  this._followFlyAI.ResetPos(this.gameObject.parentGameObject.Position.clone());
               }
               _loc2_.y -= 40;
               this.gameObject.setPosition(_loc2_);
            }
         }
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         var _loc4_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc4_ && _loc4_.userVo)
         {
            _loc4_.userVo.CloneUvoProperty(this.userVo);
            for each(var _loc3_:SkillConfigVO in _loc4_.userVo.configVo.skills)
            {
               for each(var _loc2_:SkillConfigVO in parChar.userVo.configVo.skills)
               {
                  if(_loc3_.id == _loc2_.id)
                  {
                     _loc3_.level = _loc2_.level;
                  }
               }
               if(_loc3_.level == 0)
               {
                  _loc3_.level = 1;
               }
            }
            UserVO(_loc4_.userVo).setTakeSkill(_loc4_.userVo.configVo["skill1"],-1,"skill1");
            UserVO(_loc4_.userVo).setTakeSkill(_loc4_.userVo.configVo["skill2"],-1,"skill2");
            UserVO(_loc4_.userVo).setTakeSkill(_loc4_.userVo.configVo["skill3"],-1,"skill3");
            UserVO(_loc4_.userVo).setTakeSkill(_loc4_.userVo.configVo["skill4"],-1,"skill4");
         }
      }
      
      override public function onSkill11ResetPos(param1:Number, param2:Number) : void
      {
         super.onSkill11ResetPos(param1,param2);
         if(this._followFlyAI)
         {
            this._followFlyAI.ResetPos(this.gameObject.parentGameObject.Position.clone());
         }
      }
      
      override public function OnCalFollowTargetPos(param1:Vector2D) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         super.OnCalFollowTargetPos(param1);
         if(param1.x < 0)
         {
            param1.x = 0;
            _loc3_ = Math.abs(param1.x - this.GetPosition().x);
            if(_loc3_ < 25)
            {
               this.SetDirection(this.parChar.GetDirection().clone());
               return false;
            }
         }
         else if(GameFrame.battleModelManager.levelInfo)
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo.Config.width;
            if(param1.x > _loc2_)
            {
               param1.x = _loc2_;
               _loc3_ = Math.abs(param1.x - this.GetPosition().x);
               if(_loc3_ < 25)
               {
                  this.SetDirection(this.parChar.GetDirection().clone());
                  return false;
               }
            }
         }
         return true;
      }
      
      public function ReSetPar(param1:ManEntity) : void
      {
         this.parChar = param1;
         this._followFlyAI.parent = this.gameObject.parentGameObject;
         this._followFlyAI.ResetPos(param1.GetPosition().clone());
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(this.parChar && this.parChar.userVo)
         {
            this.userVo.CloneUvoAllProperty(this.parChar.userVo);
         }
         if(param1 == "skill2")
         {
            param2 = getSkill2();
         }
         super.toAttack(param1,param2);
         if(param1 == "skill1")
         {
            _lastPhase = this._currPhase;
            _skillLv = param2.level;
            _loc4_ = 0;
            while(_loc4_ < this._custom.power.sub.length)
            {
               if(this._custom.power.sub[_loc4_][0] == this.manConfig.id)
               {
                  _loc3_ = int(this._custom.power.sub[_loc4_][1][this.currPhase - 1]);
                  this._roleUserVo.UpdatePower(_loc3_);
                  break;
               }
               _loc4_++;
            }
         }
         checkAddPower(param2);
         SimpleTextLog.getIns().log2("this.userVo.allhit=" + this.userVo.allhit,"this.userVo.allatk=" + this.userVo.allatk,"this.userVo.allcritical=" + this.userVo.allcritical,"this.userVo.alldodge=" + this.userVo.alldodge,"this.userVo.allguardian=" + this.userVo.allguardian,"this.userVo.allhpMax=" + this.userVo.allhpMax,"this.userVo.alllucky=" + this.userVo.alllucky,"this.userVo.allmpMax=" + this.userVo.allmpMax,"this.userVo.allphyDef=" + this.userVo.allphyDef,"this.userVo.allreHP=" + this.userVo.allreHP,"this.userVo.allreMP=" + this.userVo.allreMP,"this.userVo.alltoughness=" + this.userVo.alltoughness);
      }
      
      private function getSkill2() : SkillConfigVO
      {
         var _loc2_:int = 0;
         var _loc1_:SkillConfigVO = this.getSkillConfigVoByAnimationName("skill2");
         if(_loc1_)
         {
            _loc2_ = this._lastPhase;
            if(_loc2_ > 1)
            {
               _loc2_ -= 2;
               if(_loc2_ >= _loc1_.subs.length)
               {
                  _loc2_ = _loc1_.subs.length - 1;
               }
               _loc1_ = _loc1_.subs[_loc2_];
            }
            _loc1_.level = this._skillLv;
            _loc1_.addXPTotal = 0;
            _loc1_.ringCount = 0;
         }
         return _loc1_;
      }
      
      override protected function checkTakeSecretSkill(param1:SkillParam, param2:int = 0) : void
      {
         param2 = 3;
         if(!param1.skillConfigToSecret && UserVO(this.userVo).secretSkill)
         {
            param1.skillConfigToSecret = param1.skillConfig;
         }
         super.checkTakeSecretSkill(param1,param2);
         checkTakeSecretSkillRealDamage(param1);
      }
      
      protected function checkTakeSecretSkillRealDamage(param1:SkillParam) : void
      {
         var _loc7_:Boolean = false;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         if(param1.skillConfigToSecret)
         {
            _loc7_ = false;
            _loc3_ = this.getIsTakeSecret(param1.skillConfigToSecret) as Array;
            if(!_loc3_)
            {
               if(param1.skillConfig.parent)
               {
                  _loc3_ = this.userVo.getSecretSkillBySkillId(param1.skillConfigToSecret.parent.id);
                  _loc7_ = true;
               }
            }
            if(_loc3_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc3_.length)
               {
                  _loc4_ = _loc3_[_loc8_];
                  _loc2_ = int(_loc4_.id);
                  _loc5_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
                  if(_loc5_)
                  {
                     if(_loc5_.custom && _loc5_.custom != "")
                     {
                        _loc6_ = JSON.parse(_loc5_.custom).s;
                        if(_loc6_.hasOwnProperty("realDamagePercent"))
                        {
                           param1.addRealDamagePercent(_loc6_.realDamagePercent);
                        }
                     }
                  }
                  _loc8_++;
               }
            }
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:TakeSkillParam = null;
         super.onAttacked(param1,param2,param3);
         var _loc4_:Boolean = false;
         if(this.parChar)
         {
            if(this.parChar is YJ)
            {
               if(YJ(this.parChar) && YJ(this.parChar).dogCanAttack())
               {
                  _loc4_ = true;
               }
            }
            else if(this.parChar is HorseEntity)
            {
               _loc5_ = PetUserVO(this.parChar.userVo).playerUserVo.takeSkills[ActionState.SkillPassive];
               if(_loc5_)
               {
                  if(_loc5_.skid == 1304210)
                  {
                     _loc4_ = true;
                  }
               }
            }
            else if(this.parChar is E1700401)
            {
               if(E1700401(this.parChar) && E1700401(this.parChar).dogCanAttack())
               {
                  _loc4_ = true;
               }
            }
         }
         if(_loc4_)
         {
            BuffManager.getIns().createBuffs(19002001,this,param2);
            BuffManager.getIns().createBuffs(8011201,this,param2);
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:RigidBody = null;
         var _loc5_:String = this.userVo.Id + "_2_+skillid=1108040" + "_skill2_1";
         var _loc6_:String = this.userVo.Id + "_2_+skillid=1108040" + "_skill2_2";
         if(this.manConfig.id == 2035)
         {
            if(param3.shootAssetLink == "skill2_1")
            {
               _skill2_1 = param1;
               _loc4_ = param1.getComponent(RigidBody) as RigidBody;
               _loc4_.material = new Material(-1,2,2,1.6,16);
            }
            else if(param3.shootAssetLink == "skill2_2")
            {
               _skill2_2 = param1;
            }
            else if(param3.shootAssetLink == "skill2_2_1")
            {
               _skill2_2_1 = param1;
            }
            else if(param3.shootAssetLink == "skill2_4")
            {
               _skill2_4 = param1;
            }
         }
      }
      
      public function ReSetFollowDistanceX(param1:int) : void
      {
         _followDistanceX = param1;
         if(this._followFlyAI)
         {
            this._followFlyAI.ResetOffset(-param1,NaN);
         }
      }
      
      private function checkAddPower(param1:SkillConfigVO) : void
      {
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:Boolean = false;
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Array = this.getIsTakeSecret(param1) as Array;
         if(_loc4_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc9_];
               _loc2_ = int(_loc5_.id);
               _loc7_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
               _loc8_ = true;
               if(_loc7_.custom && _loc7_.custom != "")
               {
                  _loc6_ = JSON.parse(_loc7_.custom).s;
                  if(_loc6_ && _loc6_.summonMonsterId > 0)
                  {
                     _loc8_ = this.manConfig.id == _loc6_.summonMonsterId;
                  }
                  if(_loc8_ && _loc6_ && _loc6_.hasOwnProperty("releaseAddPowerNum"))
                  {
                     _loc3_ = int(_loc6_.releaseAddPowerNum);
                     this._roleUserVo.UpdatePower(_loc3_);
                  }
               }
               _loc9_++;
            }
         }
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         SimpleTextLog.getIns().log2("event=",param1.frameLabel);
         if(param1.frameLabel == "toSkill2")
         {
            ToIdle();
            toAttack("skill2",null);
         }
         else if(param1.frameLabel == "toAgainSkill2")
         {
            if(this.nextSkill2)
            {
               this.nextSkill2 = false;
               ToIdle();
               toAttack("skill2",null);
            }
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         this._roleUserVo = null;
         this._parChar = null;
         if(this._followFlyAI)
         {
            this._followFlyAI.destroy();
         }
         this._followFlyAI = null;
         this._skill2_1 = null;
         this._skill2_2 = null;
         this._skill2_2_1 = null;
         this._skill2_4 = null;
         this._custom = null;
         EventManager.off("evt_nextScreen",on_nextScreen);
      }
   }
}

