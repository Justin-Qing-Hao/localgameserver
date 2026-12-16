package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.BodyUserData;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Shape;
   import flash.geom.Rectangle;
   import flash.media.SoundChannel;
   import models.managers.UserModelManager;
   import nape.geom.Vec2;
   import nape.shape.Polygon;
   import prefabs.scripts.BattleItemEntity;
   
   public class SkillControl extends ComponentBase
   {
      
      protected var _shootTime:Number;
      
      protected var _shootMilliSecond:Number;
      
      protected var ani:Animator;
      
      private var _effLink:String;
      
      private var _acName:String;
      
      private var _skill:SkillParam;
      
      private var _shootTotalTime:Number = -100;
      
      private var _collider:Rectangle = new Rectangle();
      
      private var _debugshape:Shape;
      
      private var _collideds:Vector.<EntityBase> = new Vector.<EntityBase>();
      
      private var _stayTime:int;
      
      private var _oldp:Vector2D;
      
      private var _isCollided:Boolean;
      
      protected var _colliders:Vector.<BodyUserData> = new Vector.<BodyUserData>();
      
      protected var _nowFrame:int = 0;
      
      protected var _abs:Vector.<ABRectConfigVO>;
      
      protected var _followMan:EntityBase;
      
      protected var _followAcState:String;
      
      protected var _startFrame:int;
      
      protected var _parent:CharEntity;
      
      protected var _parentState:String;
      
      protected var _enabled:Boolean;
      
      private var pos:Vector2D;
      
      protected var manres:ManResourceVO;
      
      protected var rigidbody:RigidBody;
      
      protected var _direction:Vector2D;
      
      private var loopMode:int;
      
      private var k:int = 0;
      
      private var _scalePer:Number = 0;
      
      private var _hasHit:Boolean;
      
      private var _stopMoveTime:Number = 0;
      
      private var _lastRec:Rectangle;
      
      private var _sleepTime:Number = 0;
      
      private var _loopSound:SoundChannel;
      
      public function SkillControl(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         this.manres = param4;
         this.pos = param5;
         this._parent = param1;
         this._skill = param3;
         this._effLink = param2;
         this._direction = param6;
         this.loopMode = param7;
         super();
      }
      
      public function ResetShootTime() : void
      {
         this._shootTime = GameFrame.time;
         this._shootMilliSecond = GameFrame.millisecond;
      }
      
      public function get effLink() : String
      {
         return _effLink;
      }
      
      public function get skill() : SkillParam
      {
         return _skill;
      }
      
      override public function Awake() : void
      {
         if(_parentState != null)
         {
            if(this._parent.CurrentState != _parentState)
            {
               Destroy1();
               return;
            }
         }
         _shootTime = GameFrame.time;
         _shootMilliSecond = GameFrame.millisecond;
         super.Awake();
         ani = gameObject.getComponent(Animator) as Animator;
         rigidbody = gameObject.getComponent(RigidBody) as RigidBody;
         if(this.skill.type == 1 || this.skill.followParentPostion)
         {
            this.followParentPosition();
         }
         if(this.skill.scaleX != this.skill.scaleTo && this.skill.scaleTo != 1)
         {
            _scalePer = (this.skill.scaleTo - this.skill.scaleX) / this.skill.shootTime / 30;
         }
         doInAdvance(0);
      }
      
      protected function followParentPosition() : void
      {
         var _loc1_:Vector2D = this._parent.GetPosition().clone();
         _loc1_.x += this._skill.x * this._parent.GetDirection().x;
         _loc1_.y += this._skill.y;
         if(rigidbody)
         {
            this.rigidbody.position = _loc1_;
         }
         this.gameObject.Position = _loc1_;
         this._direction.x = this.gameObject.DirectionX;
      }
      
      private function updateManPosBySkill() : void
      {
         var _loc3_:Vector2D = this.gameObject.Position.clone();
         var _loc2_:Vector2D = this._parent.gameObject.Position.clone();
         this._parent.gameObject.setPosition(_loc3_);
         var _loc1_:Vector2D = _loc3_.subtract(_loc2_);
         _loc1_.normalize();
         if(_loc1_.x > 0)
         {
            this._parent.gameObject.SetDirection(Vector2D.right);
         }
         else
         {
            this._parent.gameObject.SetDirection(Vector2D.left);
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc6_:Number = NaN;
         var _loc5_:Vector2D = null;
         var _loc10_:int = 0;
         super.doInAdvance(param1);
         if(skill.noSleep)
         {
            this._sleepTime += param1;
            if(this._sleepTime >= 1)
            {
               if(this.rigidbody)
               {
                  _loc4_ = this.rigidbody.position;
                  this.rigidbody.position = new Vector2D();
                  this.rigidbody.position = _loc4_;
               }
            }
         }
         if(_parentState != null)
         {
            if(this._parent.CurrentState != _parentState)
            {
               Destroy1();
               if(this.skill.immDestroy)
               {
                  return;
               }
            }
         }
         if(this._hasHit && this.skill.attackedStopMove > 0)
         {
            _stopMoveTime += param1;
            if(_stopMoveTime >= this.skill.attackedStopMove)
            {
               if(this.rigidbody)
               {
                  this.rigidbody.Velocity = Vector2D.zero;
               }
            }
         }
         var _loc7_:Boolean = true;
         var _loc11_:Boolean = false;
         if(getAbs() && getAbs().length > 0 && getAbs()[0].polyPoints != null)
         {
            _loc7_ = false;
            _loc11_ = true;
         }
         if(_loc7_)
         {
            reBuilBodyBox();
         }
         else if(_loc11_)
         {
            reBuilBodyPoly();
         }
         try
         {
            if(this.skill.adjustSpeed && this.skill.adjustSpeedTarget)
            {
               _loc3_ = this.skill.adjustSpeedTarget.subtract(this.gameObject.Position);
               if(_loc3_.length < this.skill.shootSpeed / 30)
               {
                  _loc8_ = _loc3_.length * Math.cos(this._direction.angle);
                  _loc9_ = _loc3_.length * Math.sin(this._direction.angle);
                  _loc2_ = GameFrame.normalToBodyVelocity(_loc8_,_loc9_);
                  if(rigidbody)
                  {
                     rigidbody.Velocity = _loc2_;
                  }
               }
            }
         }
         catch(error:Error)
         {
         }
         k = k + 1;
         if(this.skill.type == 1 || this.skill.followParentPostion)
         {
            if(this.skill.type == 1)
            {
               this.gameObject.SetDirection(this._parent.GetDirection().clone());
            }
            this.followParentPosition();
         }
         if(this.skill.updateManPosBySkill)
         {
            this.updateManPosBySkill();
         }
         if(isNaN(this._skill.rotationBySelfSpeed) == false && this._skill.rotationBySelfSpeed != 0)
         {
            _loc6_ = this._skill.rotationBySelfSpeed;
            if(this._skill.rotationBySelfSpeedDifferDir)
            {
               _loc6_ *= this._direction.x;
            }
            this.rigidbody.rotation += MathUtils.jiaoDu2Hudu(_loc6_) / 30;
         }
         if(loopMode == 0 && ani && ani.isComplete)
         {
            DestroyOnAnimationComplete();
            Destroy1();
         }
         else if(loopMode == 1)
         {
            if(GameFrame.time - _shootTime >= this._skill.shootTime || GameFrame.millisecond - _shootMilliSecond >= this._skill.shootTime * 1000)
            {
               if(this.skill.isBackTomeOnTimeUp)
               {
                  backToParent();
               }
               else if(this.skill.loopNum > 0)
               {
                  this.backToParent();
               }
               else if(this.skill.shootCompleteStatyTime > 0)
               {
                  this.skill.shootCompleteStatyTime -= param1;
                  _loc5_ = this.rigidbody.Velocity;
                  _loc5_.x = _loc5_.y = 0;
                  this.rigidbody.Velocity = _loc5_;
               }
               else
               {
                  Destroy1();
               }
            }
         }
         if(_scalePer != 0)
         {
            this.ani.Display.scaleX += _scalePer;
            this.ani.Display.scaleY = this.ani.Display.scaleX;
         }
         if(this._parent && this._parent.gameObject && (this._parent.gameObject.deleted || this._parent.gameObject.canNotSkill))
         {
            Destroy1();
         }
         if(ani && _skill.shakeFrame && _skill.shakeFrame.length > 0)
         {
            _loc10_ = 0;
            while(_loc10_ < _skill.shakeFrame.length)
            {
               if(_skill.shakeFrame[_loc10_] != 0)
               {
                  if(ani.currentFrame == _skill.shakeFrame[_loc10_])
                  {
                     Camera2.Ins.Shake();
                  }
               }
               _loc10_++;
            }
         }
      }
      
      private function reBuilBodyPoly() : void
      {
         var _loc4_:ABRectConfigVO = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:Vector.<ABRectConfigVO> = getAbs();
         var _loc6_:int = ani.currentFrame;
         if(_loc6_ >= _loc1_.length)
         {
            _loc6_ = _loc1_.length - 1;
         }
         if(_loc1_.length == 1)
         {
            _loc6_ = 0;
         }
         _loc4_ = _loc1_[_loc6_];
         var _loc8_:Array = _loc4_.polyPoints;
         if(!_loc8_)
         {
            _loc8_ = [[0,-9999],[1,-9998],[0,-9998]];
         }
         else
         {
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc8_.length)
            {
               if(_loc8_[_loc5_][0] == 0 && _loc8_[_loc5_][1] == 0)
               {
                  _loc3_++;
               }
               _loc5_++;
            }
            if(_loc3_ == _loc8_.length)
            {
               _loc8_ = [[0,-9999],[1,-9998],[0,-9998]];
            }
         }
         var _loc2_:Polygon = rigidbody.body.shapes.at(0) as Polygon;
         _loc2_.localVerts.clear();
         _loc7_ = 0;
         while(_loc7_ < _loc8_.length)
         {
            _loc2_.localVerts.add(new Vec2(_loc8_[_loc7_][0],_loc8_[_loc7_][1]));
            _loc7_++;
         }
      }
      
      protected function reBuilBodyBox() : void
      {
         var _loc5_:ABRectConfigVO = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Rectangle = null;
         var _loc6_:int = 0;
         var _loc1_:Boolean = false;
         var _loc3_:Number = NaN;
         _loc3_ = NaN;
         var _loc9_:Rectangle = null;
         var _loc4_:Vector.<ABRectConfigVO> = getAbs();
         if(_loc4_)
         {
         }
         if(needSizeBodyByABConfig() && ani && _loc4_ && _loc4_.length > 1)
         {
            ani.currentFrame;
            _loc6_ = ani.currentFrame;
            if(_loc6_ >= _loc4_.length)
            {
               _loc6_ = _loc4_.length - 1;
            }
            _loc5_ = _loc4_[_loc6_];
            _loc1_ = true;
            if(_lastRec)
            {
               _loc1_ = !_loc5_.rec.equals(_lastRec);
            }
            if(_loc1_)
            {
               _loc8_ = _loc5_.width;
               _loc7_ = _loc5_.height;
               _loc2_ = _loc5_.rec.clone();
               if(this.skill.scaleX != 1 && this.skill.scaleX > 0)
               {
                  _loc2_.x *= this.skill.scaleX;
                  _loc2_.width *= this.skill.scaleX;
               }
               if(this.skill.scaleY != 1 && this.skill.scaleY > 0)
               {
                  _loc2_.y *= this.skill.scaleY;
                  _loc2_.height *= this.skill.scaleY;
               }
               if(_loc8_ == 0)
               {
                  _loc8_ = 1;
                  _loc2_.x = 99999;
               }
               if(_loc7_ == 0)
               {
                  _loc7_ = 1;
               }
               if(getDirx() == -1)
               {
                  _loc2_ = _loc2_.clone();
                  _loc3_ = _loc2_.width;
                  _loc2_.x = -_loc2_.right;
                  _loc2_.width = _loc3_;
               }
               if(rigidbody)
               {
                  rigidbody.setSize(_loc2_);
               }
               _lastRec = _loc5_.rec;
            }
         }
         else if(needSizeBodyByABConfig() && ani && _loc4_ && _loc4_.length == 1)
         {
            ani.currentFrame;
            _loc5_ = _loc4_[0];
            _loc8_ = _loc5_.width;
            _loc7_ = _loc5_.height;
            _loc2_ = _loc5_.rec.clone();
            if(this.skill.scaleX != 1 && this.skill.scaleX > 0)
            {
               _loc2_.x *= this.skill.scaleX;
               _loc2_.width *= this.skill.scaleX;
            }
            if(this.skill.scaleY != 1 && this.skill.scaleY > 0)
            {
               _loc2_.y *= this.skill.scaleY;
               _loc2_.height *= this.skill.scaleY;
            }
            if(_loc8_ == 0)
            {
               _loc8_ = 1;
               _loc2_.x = 99999;
            }
            if(_loc7_ == 0)
            {
               _loc7_ = 1;
            }
            if(getDirx() == -1)
            {
               _loc2_ = _loc2_.clone();
               _loc3_ = _loc2_.width;
               _loc2_.x = -_loc2_.right;
               _loc2_.width = _loc3_;
            }
            if(rigidbody)
            {
               rigidbody.setSize(_loc2_);
            }
            _abs.length = 0;
         }
         else if(rigidbody && !_loc4_)
         {
            _loc9_ = new Rectangle(99999,0,2,2);
            rigidbody.setSize(_loc9_);
         }
      }
      
      private function getDirx() : int
      {
         return this._direction.x;
      }
      
      protected function DestroyOnAnimationComplete() : void
      {
      }
      
      protected function backToParent() : void
      {
         var _loc7_:Vector2D = null;
         var _loc5_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:Vector2D = null;
         var _loc1_:GameObject = this._parent.gameObject;
         if(_loc1_)
         {
            this.skill.isBackTomeOnTimeUp = false;
            _shootTime = GameFrame.time;
            _shootMilliSecond = GameFrame.millisecond;
            _loc7_ = _loc1_.Position.clone();
            _loc7_.x = _loc7_.x + this.getDirx() * this.skill.backTomeOffse.x;
            _loc7_.y += this.skill.backTomeOffse.y;
            _loc5_ = _loc7_.subtract(this.gameObject.Position);
            _loc4_ = this._skill.backTomeSpeed;
            if(isNaN(_loc4_))
            {
               _loc4_ = this._skill.shootSpeed;
            }
            if(isNaN(this._skill.backTomeSpeed) && isNaN(this._skill.backTomeTime) == false)
            {
               _loc4_ = _loc5_.length / this._skill.backTomeTime;
            }
            this._skill.shootSpeed = _loc4_;
            _loc3_ = _loc5_.length / this._skill.shootSpeed;
            if(isNaN(this._skill.backTomeTime) == false)
            {
               _loc3_ = this._skill.backTomeTime;
            }
            _loc6_ = _loc4_ * Math.cos(_loc5_.angle);
            _loc8_ = _loc4_ * Math.sin(_loc5_.angle);
            this._skill.shootTime = _loc3_;
            this.gameObject.setMaxVelocity(Vector2D.weak(_loc6_,_loc8_));
            _loc2_ = GameFrame.normalToBodyVelocity(_loc6_,_loc8_);
            rigidbody.Velocity = _loc2_;
            rigidbody.gravMass = 0;
         }
      }
      
      public function getAbs() : Vector.<ABRectConfigVO>
      {
         if(!_abs)
         {
            _abs = this.manres.getAbRects(this._effLink);
         }
         return _abs;
      }
      
      protected function needSizeBodyByABConfig() : Boolean
      {
         return true;
      }
      
      protected function Destroy1() : void
      {
         var _loc1_:Number = NaN;
         var _loc3_:Vector2D = null;
         var _loc2_:CharEntity = null;
         if(this.gameObject.flagDelete)
         {
            return;
         }
         if(this._skill.next && this._skill.attackedNext == false)
         {
            if(this._skill.next.attackedNumShareParent)
            {
               this._skill.next.gameobjectId = this.gameObject.Id;
            }
            _loc1_ = this._skill.next.shootFrame * (1 / GameFrame.FPS);
            if(this._skill.next.useParentDirection)
            {
               this._parent.releaseSkillParam(this._skill.next,this.gameObject.Position.clone(),this._parent.GetDirection().clone());
            }
            else
            {
               _loc3_ = this.gameObject.Direction.clone();
               this._parent.releaseSkillParam(this._skill.next,this.gameObject.Position.clone(),_loc3_);
            }
         }
         if(this._skill.next2 && this._skill.attackedNext2 == false)
         {
            if(this._skill.next2.attackedNumShareParent)
            {
               this._skill.next2.gameobjectId = this.gameObject.Id;
            }
            _loc1_ = this._skill.next2.shootFrame * (1 / GameFrame.FPS);
            if(this._skill.next2.useParentDirection)
            {
               this._parent.releaseSkillParam(this._skill.next2,this.gameObject.Position.clone(),this._parent.GetDirection().clone());
            }
            else
            {
               this._parent.releaseSkillParam(this._skill.next2,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
            }
         }
         this.gameObject.FlagDelete();
         if(this._parent && this._parent.gameObject)
         {
            _loc2_ = this._parent.gameObject.getComponent(CharEntity) as CharEntity;
            if(_loc2_)
            {
               _loc2_.OnSkillControlBaseDestroy(this.skill,this.gameObject);
            }
         }
         if(this.skill && this.skill.immDestroy)
         {
            this.gameObject.Destroy();
         }
      }
      
      public function get skillConfigVo() : SkillConfigVO
      {
         return _skill.skillConfig;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         if(deleted)
         {
            return;
         }
         super.OnCollisionEnter(param1);
         if(param1.body == this.rigidbody)
         {
            if(this._skill.bullet && this._skill.bullet2 == false)
            {
               Destroy1();
            }
            else if(this._skill.bullet && this._skill.bullet2 == true)
            {
               OnSensorEnter(param1);
            }
            else if(this._skill.bullet3 == true)
            {
               OnSensorEnter(param1);
            }
            else if(this._skill.bullet4 == true)
            {
               OnSensorEnter(param1);
            }
            else if(this._skill.bullet5 == true)
            {
               OnSensorEnter(param1);
            }
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc3_:BattleItemEntity = null;
         var _loc2_:BattleItemEntity = null;
         super.OnSensorEnter(param1);
         if(param1.body == this.rigidbody)
         {
            if(this.skill && this.skill.skillConfig && this.skill.skillConfig.id == 1106101 && param1.otherGameObject)
            {
               if(this.skill.shootAssetLink == "skill10_6")
               {
                  _loc3_ = param1.otherGameObject.getComponent(BattleItemEntity) as BattleItemEntity;
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            if(this._parent && this._parent.manConfig && UserModelManager.isYy(this._parent.manConfig.id))
            {
               _loc2_ = param1.otherGameObject.getComponent(BattleItemEntity) as BattleItemEntity;
               if(_loc2_ && !_loc2_.isCanHurtByRoleAttack(this.gameObject.tags,this._skill.skillConfig))
               {
                  return;
               }
            }
            if(isNaN(this._skill.delayDestroy))
            {
               this._skill.delayDestroy = 0;
            }
            if(this._skill.bullet && this._skill.bullet2 == false)
            {
               this.rigidbody.Velocity = Vector2D.zero;
               if(param1.otherBody.collisionGroup == 256)
               {
                  this.rigidbody.gravMass = 0;
                  this._skill.shootThrough = 0;
               }
            }
            else if(this._skill.bullet && this._skill.bullet2 == true)
            {
               if(param1.otherGameObject.tags.indexOf("wall") > -1 || param1.otherGameObject.tags.indexOf("ground") > -1 || param1.otherGameObject.tags.indexOf("floor") > -1 || param1.otherGameObject.tags.indexOf("platform") > -1 || param1.otherGameObject.tags.indexOf("edgeRole") > -1)
               {
                  this.rigidbody.Velocity = Vector2D.zero;
                  if(param1.otherBody.collisionGroup == 256 || param1.otherBody.collisionGroup == 1024 || param1.otherBody.collisionGroup == 512 || param1.otherBody.collisionGroup == 16384)
                  {
                     this.rigidbody.gravMass = 0;
                     this._skill.shootThrough = 0;
                     param1.otherGameObject.OnBullet(param1.gameObject);
                  }
               }
            }
            else if(this._skill.bullet3)
            {
               if(param1.otherGameObject.tags.indexOf("ground") > -1 || param1.otherGameObject.tags.indexOf("floor") > -1 || param1.otherGameObject.tags.indexOf("platform") > -1)
               {
                  this.rigidbody.Velocity = Vector2D.zero;
                  this.rigidbody.gravMass = 0;
                  this._skill.shootThrough = 0;
                  param1.otherGameObject.OnBullet(param1.gameObject);
               }
            }
            else if(this._skill.bullet4)
            {
               if(param1.otherGameObject.tags.indexOf("ground") > -1)
               {
                  this.rigidbody.Velocity = Vector2D.zero;
                  this.rigidbody.gravMass = 0;
                  this._skill.shootThrough = 0;
                  param1.otherGameObject.OnBullet(param1.gameObject);
               }
            }
            else if(this._skill.bullet5)
            {
               if(param1.otherGameObject.tags.indexOf("wall") > -1)
               {
                  this.rigidbody.Velocity = Vector2D.zero;
                  this.rigidbody.gravMass = 0;
                  param1.otherGameObject.OnBullet(param1.gameObject);
               }
            }
            if(this._skill.shootThrough == false)
            {
               if(this._skill.delayDestroy > 0)
               {
                  GameFrame.juggler.delayCall(Destroy1,this._skill.delayDestroy);
               }
               else if(this.skill.isBackTomeOnHit)
               {
                  backToParent();
               }
               else
               {
                  Destroy1();
                  toNext(param1);
               }
            }
            else
            {
               toNext(param1);
            }
            _hasHit = true;
         }
      }
      
      private function toNext(param1:Collision2D) : void
      {
         var _loc2_:Number = NaN;
         if(_hasHit)
         {
            return;
         }
         if(this._skill.next && this._skill.attackedNext)
         {
            _loc2_ = this._skill.next.shootFrame * (1 / GameFrame.FPS);
            this._skill.next.currentStateID = this._skill.currentStateID;
            this._skill.lastHurtGameObject = param1.otherGameObject;
            this._skill.next.parent = this._skill;
            if(this._skill.next.useParentDirection)
            {
               this._parent.releaseSkillParam(this._skill.next,this.gameObject.Position.clone(),this._parent.GetDirection().clone());
            }
            else
            {
               this._parent.releaseSkillParam(this._skill.next,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
            }
         }
         if(this._skill.next2 && this._skill.attackedNext2)
         {
            _loc2_ = this._skill.next2.shootFrame * (1 / GameFrame.FPS);
            this._skill.next2.currentStateID = this._skill.currentStateID;
            this._skill.next2.parent = this._skill;
            this._skill.lastHurtGameObject = param1.otherGameObject;
            if(this._skill.next2.useParentDirection)
            {
               this._parent.releaseSkillParam(this._skill.next2,this.gameObject.Position.clone(),this._parent.GetDirection().clone());
            }
            else
            {
               this._parent.releaseSkillParam(this._skill.next2,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
            }
         }
      }
      
      public function SetFollowState(param1:String) : void
      {
         this._parentState = param1;
      }
      
      public function ToTimeUp() : void
      {
         this.Destroy1();
      }
      
      override public function OnDestroy() : void
      {
         if(this._parent && this.gameObject)
         {
            SkillEntity.DelByGameObjectId(this._parent.Id,this.gameObject.Id);
         }
         if(_loopSound)
         {
            _loopSound.stop();
            _loopSound = null;
         }
         super.OnDestroy();
      }
      
      public function addLoopSound(param1:SoundChannel) : void
      {
         _loopSound = param1;
      }
   }
}

