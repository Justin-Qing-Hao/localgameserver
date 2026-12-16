package prefabs.scripts
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.ai.actions.DogFollowAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.ModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import prefabs.scripts.roles.YJ;
   import utils.WManResLoader;
   import viewers.entitys.enemys.E1700401;
   
   public class YJDogEntity extends MonsterEntity
   {
      
      private var _walkAI:Boolean;
      
      private var _followFlyAI:DogFollowAI;
      
      private var _parChar:ManEntity;
      
      public var isDog:Boolean = true;
      
      private var _oldArma:DragonBoneAnimator;
      
      private var _newArma:DragonBoneAnimator;
      
      private var _currMid:int;
      
      private var _currArma:DragonBoneAnimator;
      
      public function YJDogEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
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
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:TakeSkillParam = null;
         var _loc2_:Vector.<IAIUnit> = undefined;
         if(this.parChar && this.parChar.isDie)
         {
            this.gameObject.visible = false;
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
         }
         checkReplaceArma();
         super.doInAdvance(param1);
         var _loc4_:Boolean = true;
         if(this.gameObject.childrensGameObject && this.gameObject.childrensGameObject.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < this.gameObject.childrensGameObject.length)
            {
               if(this.gameObject.childrensGameObject[_loc6_].isDie == false)
               {
                  _loc4_ = false;
                  break;
               }
               _loc6_++;
            }
            if(_loc4_ == false)
            {
               this.gameObject.visible = false;
               return;
            }
         }
         isDog = true;
         if(this.gameObject.visible == false)
         {
            this.gameObject.visible = true;
         }
         if(!this.isInAttacking)
         {
            _loc3_ = false;
            if(this.parChar)
            {
               if(this.parChar is YJ)
               {
                  if(YJ(this.parChar) && YJ(this.parChar).dogCanAttack())
                  {
                     _loc3_ = true;
                  }
               }
               else if(this.parChar is HorseEntity)
               {
                  _loc5_ = PetUserVO(this.parChar.userVo).playerUserVo.takeSkills[ActionState.SkillPassive];
                  if(_loc5_)
                  {
                     if(_loc5_.skid == 1304210)
                     {
                        _loc3_ = true;
                     }
                  }
               }
               else if(this.parChar is E1700401)
               {
                  if(E1700401(this.parChar) && E1700401(this.parChar).dogCanAttack())
                  {
                     _loc3_ = true;
                  }
               }
            }
            _loc2_ = this.GetManInAttackRangeView("attack1");
            if(_loc2_.length > 0 && _loc3_)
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
      }
      
      private function checkReplaceArma() : void
      {
         if(this._currArma && this._animator)
         {
            if(this._animator.currentAnimationName == "idle")
            {
               this.gameObject.RemoveComponent(this._animator);
               this.gameObject.addComponent(this._currArma);
               this._animator = this._currArma;
               this._currArma.Play("idle");
               this._animator.advanceTime(0);
               this._currArma = null;
            }
         }
      }
      
      private function Follow() : void
      {
         var _loc2_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(!this._followFlyAI)
         {
            parChar = this.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
            this._followFlyAI = new DogFollowAI(this,this.gameObject.parentGameObject,new Point(-50,0));
         }
         _loc2_ = this.gameObject.parentGameObject.Position.clone();
         _loc2_.x -= this.gameObject.parentGameObject.DirectionX * 50;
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
            if(_loc2_.subtract(this.GetPosition()).length > 300)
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
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         var _loc4_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc4_ && _loc4_.userVo)
         {
            isDog = false;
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
      
      public function ReSetPar(param1:ManEntity) : void
      {
         this.parChar = param1;
         this._followFlyAI.parent = this.gameObject.parentGameObject;
         this._followFlyAI.ResetPos(param1.GetPosition().clone());
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         if(this.parChar && this.parChar.userVo)
         {
            this.userVo.CloneUvoAllProperty(this.parChar.userVo);
         }
         super.toAttack(param1,param2);
         if(param1 == "skillXp2")
         {
            isDog = true;
         }
         SimpleTextLog.getIns().log2("this.userVo.allhit=" + this.userVo.allhit,"this.userVo.allatk=" + this.userVo.allatk,"this.userVo.allcritical=" + this.userVo.allcritical,"this.userVo.alldodge=" + this.userVo.alldodge,"this.userVo.allguardian=" + this.userVo.allguardian,"this.userVo.allhpMax=" + this.userVo.allhpMax,"this.userVo.alllucky=" + this.userVo.alllucky,"this.userVo.allmpMax=" + this.userVo.allmpMax,"this.userVo.allphyDef=" + this.userVo.allphyDef,"this.userVo.allreHP=" + this.userVo.allreHP,"this.userVo.allreMP=" + this.userVo.allreMP,"this.userVo.alltoughness=" + this.userVo.alltoughness);
      }
      
      override protected function checkTakeSecretSkill(param1:SkillParam, param2:int = 0) : void
      {
         param2 = 3;
         if(!param1.skillConfigToSecret && UserVO(this.userVo).secretSkill)
         {
            param1.skillConfigToSecret = param1.skillConfig;
         }
         super.checkTakeSecretSkill(param1,param2);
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
      
      public function changeResouce(param1:int) : void
      {
         var _loc5_:ResourceVO = null;
         var _loc8_:String = null;
         var _loc6_:ManResourceVO = null;
         var _loc2_:ManResourceVO = null;
         var _loc4_:ManResourceVO = null;
         var _loc7_:Array = null;
         _loc4_ = null;
         var _loc3_:DragonBoneAnimator = null;
         if(_currMid == param1)
         {
            return;
         }
         if(!_oldArma)
         {
            _oldArma = this._animator as DragonBoneAnimator;
         }
         if(param1 > 0 && !_newArma)
         {
            _loc5_ = ResourceManager.getIns().getResourceByID(ManModelManager.getIns().getManById(param1).resourceId);
            _loc8_ = _loc5_.getManNormalURL();
            _loc6_ = ManResourceManager.getIns().getResourceByURL(_loc8_);
            if(!_loc6_ || !_loc6_.isReady)
            {
               new WManResLoader(param1,changeResouce,param1);
               return;
            }
            _loc2_ = _loc6_;
            if(_loc5_.resourceType == 31)
            {
               _loc4_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
               if(!_loc4_)
               {
                  _loc7_ = ModelManager.getManResVO(manConfig.id).getManBattle12URLs();
                  if(_loc7_ && _loc7_.length > 0)
                  {
                     _loc4_ = ManResourceManager.getIns().getResourceByURL(_loc7_[0]);
                  }
               }
               _loc2_ = _loc4_;
            }
            else if(_loc5_.resourceType == 12 || _loc5_.resourceType == 120)
            {
               _loc2_ = _loc6_;
               if(_loc5_.id == 4044 || _loc5_.id == 4209 || _loc5_.id == 4543)
               {
                  _loc4_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
                  if(_loc4_)
                  {
                     _loc2_ = _loc4_;
                  }
               }
            }
            this._manRes = _loc2_;
            _loc3_ = new DragonBoneAnimator();
            _loc3_.addArmature(_loc6_.dragonFactory.buildArmature("res"));
            _newArma = _loc3_;
         }
         if(param1 > 0)
         {
            _currArma = _newArma;
         }
         else
         {
            _currArma = _oldArma;
         }
         _currMid = param1;
         checkReplaceArma();
      }
   }
}

