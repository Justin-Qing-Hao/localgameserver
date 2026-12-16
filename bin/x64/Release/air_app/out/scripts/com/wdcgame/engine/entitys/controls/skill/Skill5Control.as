package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill5Control extends SkillControl
   {
      
      private var _parentGameObject:GameObject;
      
      private var _parentRigidboy:RigidBody;
      
      private var _enabledGravfalse:Boolean;
      
      private var _switchActionDelay:DelayedCall;
      
      private var _needHitWall:Boolean;
      
      private var _hasHitNum:int;
      
      private var _hasHit:Boolean;
      
      private var hitBody:RigidBody;
      
      public function Skill5Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Skill5HitGameObject = null;
         this._hasHitNum = 0;
         this._parentGameObject = this._parent.gameObject;
         this._parentRigidboy = this._parent.gameObject.getComponent(RigidBody) as RigidBody;
         if(_parentGameObject)
         {
            if(skill.gravity == 0)
            {
               _parentRigidboy.Velocity = new Vector2D(0,0);
               _enabledGravfalse = true;
               _parentGameObject.setPosition(new Vector2D(_parentGameObject.Position.x,int(_parentGameObject.Position.y)));
               _parentRigidboy.enableGrav(false);
            }
            _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity);
         }
         if(skill.hitBody)
         {
            hitBody = new RigidBody("kc",this._parentRigidboy.position.clone());
            _loc3_ = 50;
            if(skill.hitBodyRadius > 0)
            {
               _loc3_ = skill.hitBodyRadius;
            }
            hitBody.addCircleCollider(_loc3_,0,-_loc3_ / 2);
            _loc2_ = 1024;
            if(_parentRigidboy.collisionGroup == 2)
            {
               hitBody.collisionGroup = CollisionGroup.SKILL_ROLE;
               _loc2_ |= 1048576;
            }
            else if(hitBody.collisionGroup == 128)
            {
               hitBody.collisionGroup = CollisionGroup.SKILL_MONSTER;
               _loc2_ |= 524288;
            }
            hitBody.collisionMask = _loc2_;
            hitBody.setSensor(true,hitBody.collisionGroup,_loc2_);
            _loc1_ = new Skill5HitGameObject(this.onColliMan);
            _loc1_.addComponent(hitBody);
            _loc1_.Awake();
            _loc1_.Position = this._parentGameObject.Position.clone();
         }
         super.Awake();
      }
      
      private function onColliMan() : void
      {
         this.Destroy1();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         _loc2_ = null;
         if(skill.hitWallSwitchAction)
         {
            if(this._parent.GetHitWall())
            {
               if(this._parent.GetDirection().x == 1 && this._parent.GetHitWallDirection().x == 1 || this._parent.GetDirection().x == -1 && this._parent.GetHitWallDirection().x == -1)
               {
                  this._shootTime = -100;
                  this._shootMilliSecond -= 100000;
                  this._needHitWall = true;
               }
            }
         }
         else if(skill.hitWallTurnDirection)
         {
            if(this._parent.GetHitWall())
            {
               if(_hasHitNum == 0 && _hasHit == false)
               {
                  _hasHit = true;
                  _loc2_ = this._parent.GetHitWallDirection();
                  _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity.multiply(-1));
                  this._parentGameObject.SetDirection(new Vector2D(_loc2_.x > 0 ? -1 : 1,0));
                  this.gameObject.maxVelocity.x = Math.abs(this.gameObject.maxVelocity.x) * this._parentGameObject.DirectionX;
                  _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity);
               }
               _hasHitNum = _hasHitNum + 1;
            }
         }
         super.doInAdvance(param1);
         if(_hasHitNum >= 2 && _hasHit)
         {
            _hasHitNum = 0;
            _hasHit = false;
         }
         if(this.skill.adjustSpeed && this.skill.adjustSpeedTarget)
         {
            _loc2_ = this.skill.adjustSpeedTarget.subtract(this._parentGameObject.Position);
            if(_loc2_.length < this.skill.shootSpeed / 30)
            {
               this._parentGameObject.setPosition(this.skill.adjustSpeedTarget);
               _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity.multiply(-1));
               _parentRigidboy.Velocity = Vector2D.zero;
               this.gameObject.maxVelocity.setXY(0,0);
               this.Destroy1();
            }
         }
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
      }
      
      private function switchAction(param1:EntityBase) : void
      {
         param1.ClearCurrentAI();
         param1.ToIdle();
         param1.ToAttack(skill.hitWallSwitchAction);
      }
      
      override public function Destroy() : void
      {
         var _loc1_:CharEntity = null;
         var _loc2_:Array = null;
         if(hitBody && hitBody.gameObject)
         {
            hitBody.gameObject.Destroy();
         }
         hitBody = null;
         if(_parentGameObject)
         {
            _parentGameObject.AddOtherVelocity(this.gameObject.maxVelocity.multiply(-1));
            _loc1_ = _parentGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc1_)
            {
               if(this.skill.shootStopAssetLink)
               {
                  if(this.skill.followParent)
                  {
                     if(this.skill.shootStopCheckAc)
                     {
                        _loc2_ = this.skill.shootStopCheckAc.split(",");
                        if(_loc2_.indexOf(this._parent.CurrentState) > -1)
                        {
                           _loc1_.OnSkillControlDestroy(this.skill.shootStopAssetLink);
                        }
                     }
                     else if(this._parent.CurrentState == _parentState)
                     {
                        _loc1_.OnSkillControlDestroy(this.skill.shootStopAssetLink);
                     }
                  }
               }
            }
            if(_enabledGravfalse)
            {
               if(_parent.buff_still == false)
               {
                  _parentRigidboy.enableGrav(true);
               }
            }
            if(skill.setVel)
            {
               if(_parentRigidboy && _parentRigidboy.body)
               {
                  _parentRigidboy.Velocity = new Vector2D(skill.setVel.x,skill.setVel.y);
               }
            }
         }
         super.Destroy();
         if(this._needHitWall)
         {
            _switchActionDelay = GameFrame.juggler.delayCall(switchAction,skill.hitWallSwitchDelay,this._parent);
         }
      }
   }
}

