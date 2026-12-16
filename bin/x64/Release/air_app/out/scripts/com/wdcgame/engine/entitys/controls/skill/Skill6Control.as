package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Skill6Control extends SkillControl
   {
      
      private var _parentGameObject:GameObject;
      
      private var _parentRigidboy:RigidBody;
      
      private var c:CharEntity;
      
      private var _addspeed:Vector2D;
      
      private var noDelay:Boolean;
      
      private var _cleared:Boolean;
      
      public function Skill6Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc4_:Vector2D = null;
         var _loc7_:GameObject = null;
         var _loc1_:Vector.<GameObject> = undefined;
         var _loc10_:int = 0;
         var _loc9_:Point = null;
         var _loc8_:Vector2D = null;
         var _loc5_:Point = null;
         var _loc2_:Rectangle = null;
         var _loc6_:int = 0;
         var _loc11_:Number = NaN;
         this._parentGameObject = this._parent.gameObject;
         this._parentRigidboy = this._parent.gameObject.getComponent(RigidBody) as RigidBody;
         if(isNaN(this.skill.delayDestroy))
         {
            noDelay = true;
         }
         else if(this.skill.delayDestroy == 0)
         {
            noDelay = true;
         }
         var _loc3_:int = 1;
         if(_parentGameObject)
         {
            c = _parentGameObject.getComponent(CharEntity) as CharEntity;
            _loc3_ = this._parentGameObject.DirectionX;
            if(this.skill.jumpToOffseScreen)
            {
               _loc3_ = 1;
               _loc4_ = new Vector2D(this.skill.jumpToOffseScreen.x + this._parentGameObject.screenRangeConfigVo.x,this._parentGameObject.Position.y);
               _loc4_ = _loc4_.subtract(this._parentGameObject.Position);
               if(_loc4_.x < 0)
               {
                  _loc3_ = -1;
               }
               this.skill.shootTime = _loc4_.length / this.skill.speedX;
               if(this._parentGameObject.DirectionX != _loc3_)
               {
                  c.SetDirection(Vector2D.weak(_loc3_,0));
               }
            }
            if(this.skill.isToTarget)
            {
               _loc10_ = 0;
               _loc9_ = this.skill.targetOffset;
               if(!_loc9_)
               {
                  _loc9_ = new Point();
               }
               if(this.skill.locatePostionType == 7)
               {
                  _loc7_ = GameFrame.battleModelManager.getManInFrontFarNoMeCamp(this._parent.gameObject.DirectionX,this._parent.gameObject.campId,this._parent.gameObject.Position.x,this._parent.hasNoHideEffect());
                  if(_loc7_)
                  {
                     _loc8_ = _loc7_.Position.clone();
                     _loc8_.x = _loc8_.x + _loc9_.x * _loc3_;
                     _loc8_.y += _loc9_.y;
                  }
               }
               else if(skill.locatePostionType == 6)
               {
                  _loc7_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this._parent.gameObject.DirectionX,this._parentGameObject.campId,this._parentGameObject.Position.x,this._parent.hasNoHideEffect());
                  if(_loc7_)
                  {
                     _loc8_ = _loc7_.Position.clone();
                     _loc8_.x = _loc8_.x + _loc9_.x * _loc3_;
                     _loc8_.y += _loc9_.y;
                  }
               }
               else if(skill.locatePostionType == 5)
               {
                  _loc1_ = GameFrame.battleModelManager.getManNoMeCampHatred(this._parentGameObject);
                  _loc10_ = 0;
                  if(_loc10_ < _loc1_.length)
                  {
                     _loc7_ = _loc1_[_loc10_];
                  }
                  if(_loc7_)
                  {
                     _loc8_ = _loc7_.Position.clone();
                     _loc8_.x = _loc8_.x + _loc9_.x * _loc3_;
                     _loc8_.y += _loc9_.y;
                  }
               }
               else if(skill.locatePostionType == 16)
               {
                  _loc1_ = GameFrame.battleModelManager.getManNoMeCamp(this._parentGameObject.campId,this._parent.hasNoHideEffect());
                  _loc10_ = 0;
                  while(_loc10_ < _loc1_.length)
                  {
                     _loc7_ = _loc1_[_loc10_];
                     if(_loc7_)
                     {
                        _loc5_ = new Point(_loc7_.Position.x,_loc7_.Position.y);
                        _loc5_ = _loc7_.localToGlobal(new Point());
                        _loc2_ = new Rectangle(0,0,940,600);
                        if(_loc2_.containsPoint(_loc5_))
                        {
                           break;
                        }
                        _loc7_ = null;
                     }
                     _loc10_++;
                  }
                  if(_loc7_)
                  {
                     _loc8_ = _loc7_.Position.clone();
                     _loc8_.x = _loc8_.x + _loc9_.x * _loc3_;
                     _loc8_.y += _loc9_.y;
                  }
               }
               else if(skill.locatePostionType == 2)
               {
                  _loc8_ = new Vector2D();
                  if(this.skill.locateFixedPostion.x != 0)
                  {
                     _loc8_.x = this.skill.locateFixedPostion.x;
                  }
                  if(this.skill.locateFixedPostion.y != 0)
                  {
                     _loc8_.y = this.skill.locateFixedPostion.y;
                  }
               }
               if(_loc8_)
               {
                  _loc4_ = _loc8_.subtract(this._parent.gameObject.Position);
                  if(skill.turnDirectionByTarget)
                  {
                     if(skill.turnDirectionByTargetUseMePos)
                     {
                        this._parent.SetDirection(new Vector2D(_loc4_.x > 0 ? 1 : -1,0));
                     }
                     _loc3_ = this._parentGameObject.DirectionX;
                  }
                  if(_loc9_.length != 0)
                  {
                     this.skill.speedX = Math.abs(_loc4_.x) / this.skill.shootTime;
                  }
                  else
                  {
                     this.skill.speedX = Math.abs(_loc4_.x) / this.skill.shootTime;
                  }
               }
            }
            _loc6_ = this.skill.jumpSpeed;
            _loc11_ = c.getJumpPercent();
            if(_loc11_ != 1)
            {
               _loc6_ *= _loc11_;
            }
            c.SetBodyVelocity(0,_loc6_);
            _addspeed = new Vector2D(this.skill.speedX,0);
            _addspeed.x *= _loc3_;
            _parentGameObject.AddOtherVelocity(_addspeed);
         }
         super.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.skill.onGroundStop)
         {
            if(c.onGround)
            {
               this.Destroy1();
            }
         }
         if(GameFrame.time - _shootTime >= this.skill.shootTime || GameFrame.millisecond - _shootMilliSecond >= this.skill.shootTime * 1000)
         {
            if(noDelay)
            {
               Destroy1();
            }
            else
            {
               clearspeed();
               c.body.allowMove(false);
               this.skill.delayDestroy -= param1;
               if(this.skill.delayDestroy <= 0)
               {
                  if(_parent.buff_still == false)
                  {
                     c.body.allowMove(true);
                  }
                  noDelay = true;
                  Destroy1();
               }
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override public function Destroy() : void
      {
         var _loc1_:CharEntity = null;
         if(_parentGameObject)
         {
            clearspeed();
            _loc1_ = _parentGameObject.getComponent(CharEntity) as CharEntity;
            if(!noDelay && _loc1_)
            {
               _loc1_.body.allowMove(true);
               noDelay = true;
            }
            if(_loc1_)
            {
               if(this.skill.shootStopAssetLink)
               {
                  if(this.skill.followParent)
                  {
                     if(this._parent.CurrentState == _parentState)
                     {
                        _loc1_.OnSkillControlDestroy(this.skill.shootStopAssetLink);
                     }
                  }
               }
            }
         }
         super.Destroy();
      }
      
      private function clearspeed() : void
      {
         if(_cleared)
         {
            return;
         }
         _cleared = true;
         _addspeed.x *= -1;
         _parentGameObject.AddOtherVelocity(_addspeed);
      }
      
      override protected function Destroy1() : void
      {
         if(noDelay)
         {
            super.Destroy1();
         }
      }
      
      override public function ToTimeUp() : void
      {
         this.skill.delayDestroy = 0;
         _shootTime = -2147483647;
         doInAdvance(0);
      }
   }
}

