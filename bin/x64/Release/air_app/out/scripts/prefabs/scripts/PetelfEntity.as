package prefabs.scripts
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.ai.actions.DogFollowAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import viewers.container.BattleMapBase;
   
   public class PetelfEntity extends MonsterEntity
   {
      
      private var _walkAI:Boolean;
      
      protected var _followFlyAI:DogFollowAI;
      
      private var _parChar:ManEntity;
      
      private var _scale:Number;
      
      private var _skills:Vector.<SkillConfigVO> = new Vector.<SkillConfigVO>();
      
      public var itemVo:ItemVo;
      
      private var parUserVo:UserVO;
      
      private var _followOffset:Array;
      
      private var isCloseSkillEffect:Boolean;
      
      private var hasReleaseAppear:Boolean;
      
      public function PetelfEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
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
            _loc1_.curCd = 0;
            _skills.push(_loc1_);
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
      
      protected function canFollow() : Boolean
      {
         return true;
      }
      
      override protected function startToAttackAppear() : void
      {
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:Vector.<IAIUnit> = undefined;
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc5_:Boolean = false;
         if(!hasReleaseAppear)
         {
            if(this.parChar)
            {
               if(this.parChar.userVo.isPetPk)
               {
                  if(this.parChar.CanAI)
                  {
                     super.startToAttackAppear();
                     hasReleaseAppear = true;
                  }
               }
               else
               {
                  super.startToAttackAppear();
                  hasReleaseAppear = true;
               }
            }
         }
         super.doInAdvance(param1);
         if(!this.isInAttacking)
         {
            this.gameObject.SetDirection(this.gameObject.parentGameObject.Direction);
         }
         if(this.gameObject.visible == false)
         {
            this.gameObject.visible = true;
         }
         if(this.gameObject.parentGameObject.deleted || this.gameObject.parentGameObject.isDie)
         {
            this.gameObject.FlagDelete();
         }
         this.userVo.advanceTime(param1);
         if(_scale == 1 && !this.isInAttacking && _skills.length > 0)
         {
            _loc3_ = true;
            _loc2_ = this.GetManInAttackRangeView("skill1");
            if(_loc3_)
            {
               _loc6_ = 0;
               while(_loc6_ < this._skills.length)
               {
                  _loc4_ = this._skills[_loc6_];
                  _loc5_ = getCdEnough(_loc4_);
                  if(_loc5_)
                  {
                     _loc2_ = this.GetManInAttackRangeView(_loc4_.actionName);
                     if(_loc2_.length > 0)
                     {
                        this.startToAttack(_loc4_);
                     }
                  }
                  _loc6_++;
               }
            }
         }
         if(canFollow())
         {
            Follow();
            if(_followFlyAI)
            {
               this._followFlyAI.advanceTime(param1);
            }
         }
         if(CurrentState == "walk")
         {
            if(this.body && this.body.Velocity.x < 1 && (parChar && parChar.CurrentState == "idle"))
            {
            }
         }
      }
      
      protected function startToAttack(param1:SkillConfigVO) : void
      {
         if(BattleMapBase.Ins.isKeyReady)
         {
            ToAttack(param1.actionName);
         }
      }
      
      protected function Follow() : void
      {
         if(!this._followFlyAI)
         {
            parChar = this.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
            this._followFlyAI = new DogFollowAI(this,this.gameObject.parentGameObject,new Point(_followOffset[0] * this._scale,_followOffset[1]),this.manConfig.walkSpeed);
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
      
      public function SetFollowOffset(param1:Array) : void
      {
         param1[0] = int(param1[0]);
         param1[1] = int(param1[1]);
         _followOffset = param1;
      }
      
      public function setNewPos(param1:Number, param2:Number) : void
      {
         if(this._followFlyAI)
         {
            this._followFlyAI.ResetPos(new Vector2D(param1,param2));
         }
      }
      
      override public function SetDirection(param1:Vector2D) : void
      {
         if(manConfig.fixedDirection != 0)
         {
            return;
         }
         super.SetDirection(param1);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(_followFlyAI)
         {
            _followFlyAI.destroy();
         }
         _followFlyAI = null;
         _parChar = null;
         _skills = null;
         parUserVo = null;
      }
      
      override protected function onAddSkillEntity(param1:SkillEntity) : void
      {
         this.gameObject.noSkin = BattleModelManager.closePetElfEffect;
         if(isCloseSkillEffect || BattleModelManager.closePetElfEffect)
         {
            param1.closeDisplay();
         }
      }
   }
}

