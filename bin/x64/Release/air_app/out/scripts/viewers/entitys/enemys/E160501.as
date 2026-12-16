package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E160501 extends MonsterEntity
   {
      
      private var _isRuning:Boolean;
      
      private var _target:GameObject;
      
      private var _runDirX:int;
      
      private var _attack3Max:int;
      
      private var _skill5Custom:Object;
      
      private var _runVel:Vector2D = new Vector2D();
      
      private var _skill5Release:Boolean;
      
      public function E160501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc5_:Number = NaN;
         _loc5_ = NaN;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Rectangle = null;
         var _loc3_:int = 0;
         super.doInAdvance(param1);
         if(this.CurrentState == "skill5")
         {
            if(!this._skill5Custom)
            {
               this._skill5Custom = this.getSkillByAc("skill5").custom || {};
            }
            if(this._animator.currentFrame >= 20)
            {
               if(this._isRuning == false)
               {
                  _loc5_ = Number(_skill5Custom.speed || 500);
                  this._isRuning = true;
               }
               else
               {
                  if(!this._target || this._target.deleted)
                  {
                     this._target = null;
                     this.getTarget();
                  }
                  if(this._target)
                  {
                     this._skill5Release = true;
                     this.checkDir();
                     _loc5_ = Number(_skill5Custom.speed || 500);
                     _loc6_ = int(_skill5Custom.rex || 300);
                     _loc4_ = int(_skill5Custom.rey || 300);
                     _loc2_ = new Rectangle(this.GetPosition().x - _loc4_ / 2,this.GetPosition().y - _loc6_ / 2,_loc4_,_loc6_);
                     if(_loc2_.contains(this._target.Position.x,this._target.Position.y))
                     {
                        _runVel.x *= -1;
                        this.gameObject.AddOtherVelocity(_runVel.clone());
                        this._runVel.x = 0;
                        this.hide();
                        _loc3_ = int(_skill5Custom.attack3Max || 10);
                        this._attack3Max = GameFrame.battleModelManager.getRandom("e160501-attak3") * _loc3_;
                        this._attack3Max++;
                        SimpleTextLog.getIns().log2("this._attack3Max",this._attack3Max);
                        this.ToAttack("attack3");
                     }
                  }
               }
            }
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:GameObject = null;
         if(param1 != "attack3")
         {
            this._skill5Release = false;
         }
         super.ToAttack(param1,param2);
         if(param1 == "skill5")
         {
            this._isRuning = false;
            this._target = null;
            this._runDirX = 0;
            _loc3_ = this.getTarget();
            if(_loc3_)
            {
               this._target = _loc3_;
               this.adjustDir();
            }
         }
      }
      
      private function getTarget() : GameObject
      {
         var _loc2_:GameObject = null;
         var _loc9_:int = 0;
         var _loc6_:UserVO = null;
         var _loc3_:ScreenRangeConfigVO = null;
         var _loc1_:Rectangle = null;
         var _loc7_:Vector.<GameObject> = undefined;
         var _loc8_:int = 0;
         var _loc4_:Array = [];
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc9_ = 0;
            while(_loc9_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc6_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc9_]);
               if(_loc6_ && _loc6_.isDie == false && _loc6_.isNotJoinBattle == false)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc6_);
                  if(GameFrame.battleModelManager.levelInfo.Config.isHalo())
                  {
                     _loc3_ = this.gameObject.screenRangeConfigVo;
                     _loc1_ = new Rectangle(_loc3_.x,_loc3_.y,_loc3_.width,_loc3_.height);
                     if(_loc1_.contains(_loc2_.Position.x,_loc2_.Position.y))
                     {
                        _loc4_.push(_loc2_);
                     }
                  }
                  else
                  {
                     _loc4_.push(_loc2_);
                  }
               }
               _loc9_++;
            }
         }
         var _loc5_:int = GameFrame.battleModelManager.getRandom("e160501") * _loc4_.length;
         if(_loc4_.length > 0)
         {
            _loc2_ = _loc4_[_loc5_];
         }
         if(!_loc2_)
         {
            _loc2_ = UserModelManager.getIns().getPlayerHorses();
            if(!_loc2_)
            {
               _loc7_ = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  if(_loc7_[_loc8_].tags.indexOf("player") > -1)
                  {
                     _loc2_ = _loc7_[_loc8_];
                     break;
                  }
                  _loc8_++;
               }
            }
         }
         return _loc2_;
      }
      
      private function adjustDir() : void
      {
         var _loc1_:GameObject = this._target;
         var _loc3_:Vector2D = _loc1_.Position.clone();
         var _loc2_:Vector2D = this.GetPosition().clone();
         var _loc5_:Vector2D = _loc3_.subtract(_loc2_);
         var _loc4_:Vector2D = Vector2D.right;
         if(_loc5_.x < 0)
         {
            _loc4_.x = -1;
         }
         this.gameObject.SetDirection(_loc4_);
      }
      
      private function checkDir() : void
      {
         var _loc4_:Number = NaN;
         var _loc1_:GameObject = this._target;
         var _loc3_:Vector2D = _loc1_.Position.clone();
         var _loc2_:Vector2D = this.GetPosition().clone();
         var _loc6_:Vector2D = _loc3_.subtract(_loc2_);
         var _loc5_:Vector2D = Vector2D.right;
         if(_loc6_.x < 0)
         {
            _loc5_.x = -1;
         }
         if(this._runDirX != _loc5_.x)
         {
            _loc4_ = Number(_skill5Custom.speed || 500);
            this._runVel.x *= -1;
            this.gameObject.AddOtherVelocity(this._runVel);
            this.gameObject.SetDirection(_loc5_);
            this._runDirX = _loc5_.x;
            this._runVel.x = _loc4_ * this._runDirX;
            this.gameObject.AddOtherVelocity(this._runVel);
         }
      }
      
      override protected function toNextAttack() : void
      {
         var _loc3_:ManEntity = null;
         var _loc2_:Number = NaN;
         var _loc4_:AIControl = null;
         var _loc1_:Vector.<IAIUnit> = undefined;
         if(_target && this._skill5Release)
         {
            if(!this._skill5Custom)
            {
               this._skill5Custom = this.getSkillByAc("skill5").custom || {};
            }
            if(_target.isDie || _target.deleted)
            {
               this._attack3Max = 0;
            }
            _loc3_ = _target.getComponent(ManEntity) as ManEntity;
            if(_loc3_ && _loc3_.userVo)
            {
               _loc2_ = Number(_skill5Custom.hpPer || 0);
               if(_loc3_.userVo.hp / _loc3_.userVo.allhpMax <= _loc2_)
               {
                  this._attack3Max = 0;
               }
            }
            _loc4_ = this.gameObject.getComponent(AIControl) as AIControl;
            _loc1_ = _loc4_.GetManInAttackRangeView("attack3");
            if(_loc1_.length < 1)
            {
               SimpleTextLog.getIns().log2("有人在attack3攻击范围内=false");
               this._attack3Max = 0;
            }
         }
         if(CurrentState == "attack3" && this._attack3Max > 0)
         {
            ToPlayIdle();
            ToAttack("attack3");
            this._attack3Max--;
         }
         else
         {
            this.show();
            super.toNextAttack();
         }
      }
      
      private function hide() : void
      {
         this.CanAI = false;
         this.PauseCurrentAI();
         this.ClearCurrentAI();
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(this.CurrentState == "skill5")
         {
            if(this._runVel.x != 0)
            {
               _runVel.x *= -1;
               this.gameObject.AddOtherVelocity(_runVel.clone());
               this._runVel.x = 0;
            }
            this._skill5Release = true;
         }
         super.onAnimationPlayCompleteAfter();
      }
      
      private function show() : void
      {
         var _loc1_:int = 0;
         this.CanAI = true;
         this.StartCurrentAI();
         this.needWudiEffect = true;
         _loc1_ = 0;
         while(_loc1_ < this.wudiObjec.length)
         {
            if(this.wudiObjec[_loc1_] == 1)
            {
               this.wudiObjec.splice(_loc1_,1);
               break;
            }
            _loc1_++;
         }
      }
   }
}

