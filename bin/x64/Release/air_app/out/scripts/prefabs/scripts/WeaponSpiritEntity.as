package prefabs.scripts
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.ai.actions.DogFollowAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import viewers.container.BattleMapBase;
   
   public class WeaponSpiritEntity extends MonsterEntity
   {
      
      private var _walkAI:Boolean;
      
      protected var _followFlyAI:DogFollowAI;
      
      private var _parChar:ManEntity;
      
      private var _scale:Number;
      
      private var _skills:Vector.<SkillConfigVO> = new Vector.<SkillConfigVO>();
      
      public var itemVo:ItemVo;
      
      private var parUserVo:UserVO;
      
      private var _followOffset:Array;
      
      public function WeaponSpiritEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _scale = 1;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.isTown)
         {
            _scale = 0.765;
         }
         var _loc1_:SkillConfigVO = getSkillByAc("skill1");
         if(_loc1_)
         {
            _loc1_.actionName = "skill1";
            _skills.push(_loc1_);
         }
         var _loc4_:SkillConfigVO = getSkillByAc("skill2");
         if(_loc4_)
         {
            _loc4_.actionName = "skill2";
            _skills.push(_loc4_);
         }
         var _loc5_:SkillConfigVO = getSkillByAc("skill3");
         if(_loc5_)
         {
            _loc5_.actionName = "skill3";
            _skills.push(_loc5_);
         }
         var _loc3_:SkillConfigVO = getSkillByAc("skill5");
         if(_loc3_)
         {
            _loc3_.actionName = "skill5";
            _skills.push(_loc3_);
         }
         var _loc2_:SkillConfigVO = getSkillByAc("skill4");
         if(_loc2_)
         {
            _loc2_.actionName = "skill4";
            _skills.push(_loc2_);
         }
         this._animator.Display.scaleX = this._animator.Display.scaleY = this._scale;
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
         var _loc3_:Boolean = false;
         var _loc2_:Vector.<IAIUnit> = undefined;
         var _loc7_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc6_:Boolean = false;
         this.FollowUvo(this.parUserVo);
         if(this.parChar && (this.parChar.isDie || this.parChar.isInDuzi))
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
         super.doInAdvance(param1);
         this.userVo.advanceTime(param1);
         var _loc4_:Boolean = true;
         if(this.gameObject.childrensGameObject && this.gameObject.childrensGameObject.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < this.gameObject.childrensGameObject.length)
            {
               if(this.gameObject.childrensGameObject[_loc8_].isDie == false)
               {
                  _loc4_ = false;
                  break;
               }
               _loc8_++;
            }
            if(_loc4_ == false && this.userVo.configVo.summonHideMySelf)
            {
               this.gameObject.visible = false;
               return;
            }
         }
         if(!this.isInAttacking)
         {
            this.gameObject.SetDirection(this.gameObject.parentGameObject.Direction.clone());
         }
         if(this.gameObject.visible == false)
         {
            this.gameObject.visible = true;
         }
         if(_scale == 1 && !this.isInAttacking)
         {
            _loc3_ = true;
            _loc2_ = this.GetManInAttackRangeView("skill1");
            if(_loc3_)
            {
               _loc7_ = 0;
               while(_loc7_ < this._skills.length)
               {
                  _loc5_ = this._skills[_loc7_];
                  _loc6_ = getCdEnough(_loc5_);
                  if(_loc6_)
                  {
                     _loc2_ = this.GetManInAttackRangeView(_loc5_.actionName);
                     if(_loc2_.length > 0)
                     {
                        this.startToAttack(_loc5_);
                     }
                  }
                  _loc7_++;
               }
            }
         }
         if(this.canFollow())
         {
            Follow();
            if(_followFlyAI)
            {
               this._followFlyAI.advanceTime(param1);
            }
         }
      }
      
      protected function canFollow() : Boolean
      {
         return true;
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         super.RelaseSkill(param1,param2,param3);
      }
      
      protected function startToAttack(param1:SkillConfigVO) : void
      {
         if(BattleMapBase.Ins.isKeyReady)
         {
            ToAttack(param1.actionName);
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:int = 0;
         if(this.parChar && this.parChar.userVo)
         {
            this.userVo.CloneUvoAllProperty(this.parChar.userVo);
            UserVO(this.userVo).setTakeSkill(-1,-1,ActionState.SkillPassive);
            if(this.parChar.userVo.takeSkills[ActionState.SkillPassive] && this.parChar.userVo.takeSkills[ActionState.SkillPassive].skid == 1303110)
            {
               _loc3_ = this.parChar.userVo.hitCombo;
               UserVO(this.userVo).hitCombo = _loc3_;
               UserVO(this.userVo).setTakeSkill(1303110,-1,ActionState.SkillPassive);
            }
         }
         super.toAttack(param1,param2);
         SimpleTextLog.getIns().log2("this.userVo.allhit=" + this.userVo.allhit,"this.userVo.allatk=" + this.userVo.allatk,"this.userVo.allcritical=" + this.userVo.allcritical,"this.userVo.alldodge=" + this.userVo.alldodge,"this.userVo.allguardian=" + this.userVo.allguardian,"this.userVo.allhpMax=" + this.userVo.allhpMax,"this.userVo.alllucky=" + this.userVo.alllucky,"this.userVo.allmpMax=" + this.userVo.allmpMax,"this.userVo.allphyDef=" + this.userVo.allphyDef,"this.userVo.allreHP=" + this.userVo.allreHP,"this.userVo.allreMP=" + this.userVo.allreMP,"this.userVo.alltoughness=" + this.userVo.alltoughness);
      }
      
      public function FollowUvo(param1:UserVO) : void
      {
         this.parUserVo = param1;
         var _loc2_:GameObject = GameFrame.battleModelManager.getEntityByUservoId(param1.Id);
         if(!_loc2_)
         {
            _loc2_ = GameObject.FindGameObjectByName(param1.userId + "_" + param1.ps);
         }
         if(_loc2_)
         {
            this.parChar = _loc2_.getComponent(ManEntity) as ManEntity;
            this.gameObject.parentGameObject = _loc2_;
            if(this._followFlyAI)
            {
               this._followFlyAI.parent = _loc2_;
            }
         }
      }
      
      protected function Follow() : void
      {
         var _loc1_:Vector2D = null;
         if(!this._followFlyAI)
         {
            parChar = this.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
            this._followFlyAI = new DogFollowAI(this,this.gameObject.parentGameObject,new Point(_followOffset[0] * this._scale,_followOffset[1]),this.manConfig.walkSpeed);
         }
         _loc1_ = this.gameObject.parentGameObject.Position.clone();
         _loc1_.x += this.gameObject.parentGameObject.DirectionX * _followOffset[0] * this._scale;
         _loc1_.y += _followOffset[1] * this._scale;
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
            _loc4_.userVo.addXpUservo = this.userVo.addXpUservo;
            _loc4_.userVo.addXpUservoRatio = this.userVo.addXpUservoRatio;
            _loc4_.userVo.addXiXueUservo = this.userVo.addXiXueUservo;
            _loc4_.userVo.addXiMpUservo = this.userVo.addXiMpUservo;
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
      
      override public function GetParent() : IAIUnit
      {
         return this.parChar;
      }
      
      public function SetFollowOffset(param1:Array) : void
      {
         _followOffset = param1;
      }
      
      public function setNewPos(param1:Number, param2:Number) : void
      {
         if(this._followFlyAI)
         {
            this._followFlyAI.ResetPos(new Vector2D(param1,param2));
         }
      }
      
      override protected function createBaiTiEffect(param1:Number) : void
      {
      }
      
      override protected function createDuEffect(param1:Number) : void
      {
      }
      
      override protected function createHideEffect(param1:Number) : void
      {
      }
      
      override protected function createWuDiEffect(param1:Number) : void
      {
      }
   }
}

