package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.StringUtil;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.events.AnimationEvent;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   
   public class BattleItemEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      public var ani:Animator;
      
      private var _hitNum:int = 0;
      
      private var _playhit:Boolean;
      
      private var atkDirx:int;
      
      private var atkPos:Vector2D;
      
      private var _hitVelocity:Vector2D;
      
      private var _hitMoveDir:int;
      
      private var _hitMoveTime:Number;
      
      private var rigidbody:RigidBody;
      
      private var _currMoves:Array = [];
      
      private var hitMoveRectangle:Rectangle;
      
      private var afterHiNumTriggerNames:Array;
      
      private var hitNumTriggerNames:Array;
      
      private var _isover:Boolean;
      
      private var hitSwitchDir:Array;
      
      private var hitMoveOtherNamesa:Array;
      
      public function BattleItemEntity(param1:ObjectVO)
      {
         var _loc3_:Point = null;
         var _loc2_:Array = null;
         this._objectVo = param1;
         if(this._objectVo.properties.hasOwnProperty("hitEffOffset"))
         {
            _loc3_ = StringUtil.stringToPoint(this._objectVo.properties.hitEffOffset);
            this._objectVo.properties.hitEffOffset = _loc3_;
         }
         else
         {
            this._objectVo.properties.hitEffOffset = new Point();
         }
         if(this._objectVo.properties.hasOwnProperty("hitVelocity"))
         {
            _loc2_ = this._objectVo.properties.hitVelocity.split(";");
            this._hitVelocity = new Vector2D(_loc2_[0],_loc2_[1]);
            this._hitMoveDir = this._objectVo.properties.hitMoveDir;
            this._hitMoveTime = this._objectVo.properties.hitMoveTime;
         }
         if(this._objectVo.properties.hasOwnProperty("hitMoveRectangle"))
         {
            this.hitMoveRectangle = MathUtils.fromStringToRectange(this._objectVo.properties.hitMoveRectangle);
         }
         if(this._objectVo.properties.hasOwnProperty("hitNumTriggerNames"))
         {
            this.hitNumTriggerNames = this._objectVo.properties.hitNumTriggerNames.split(";");
         }
         super();
      }
      
      public function get objectVo() : ObjectVO
      {
         return _objectVo;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         ani = this.gameObject.getComponent(Animator) as Animator;
         if(ani is DragonBoneAnimator)
         {
            DragonBoneAnimator(ani).armature.addEventListener("animationFrameEvent",aniFrameEvent);
            DragonBoneAnimator(ani).armature.addEventListener("complete",aniCompleteEvent);
         }
         this.rigidbody = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(this.hitMoveRectangle)
         {
            this.hitMoveRectangle.x += this.gameObject.Position.x;
         }
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         DragonBoneAnimator(ani).armature.removeEventListener("animationFrameEvent",aniFrameEvent);
         if(this._objectVo.properties.hasOwnProperty("eventTriggerNames"))
         {
            _loc4_ = this._objectVo.properties.eventTriggerNames.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               _loc3_.TriggerIn(this.gameObject);
               _loc5_++;
            }
         }
      }
      
      protected function aniCompleteEvent(param1:AnimationEvent) : void
      {
         if(ani && this._objectVo.properties.hasOwnProperty("afterDeadTriggerNames") && ani.currentAnimationName == "dead")
         {
            DragonBoneAnimator(ani).armature.removeEventListener("complete",aniCompleteEvent);
            todestroy();
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Object = null;
         var _loc2_:Vector2D = null;
         var _loc3_:int = 0;
         super.doInAdvance(param1);
         if(ani && ani.currentAnimationName == "dead")
         {
            if(ani.isComplete)
            {
               todestroy();
            }
         }
         if(_playhit)
         {
            onHit();
         }
         if(this._currMoves.length > 0)
         {
            _loc4_ = this._currMoves[0];
            if(_loc4_.hasOwnProperty("frame") == false)
            {
               _loc4_.frame = 30;
            }
            this.gameObject.setMaxVelocity(Vector2D.weak(int(this._hitVelocity.x),int(this._hitVelocity.y)));
            _loc2_ = GameFrame.normalToBodyVelocity(this._hitVelocity.x,this._hitVelocity.y);
            if(_loc4_.frame > 0)
            {
               if(this._hitMoveDir == -1)
               {
                  if(_loc4_.attdir != 0)
                  {
                     _loc3_ = int(_loc4_.attdir);
                     _loc3_ *= -1;
                     _loc2_.x *= _loc3_;
                  }
               }
               else if(this._hitMoveDir == 1)
               {
                  _loc2_.x *= _loc4_.attdir;
                  _loc2_.y *= _loc4_.attdir;
               }
               else if(this._hitMoveDir == 0)
               {
                  _loc2_.x *= _loc4_.attdir;
                  _loc2_.y *= _loc4_.attdir;
               }
            }
            else
            {
               _loc2_.setXY(0,0);
               this._currMoves.shift();
            }
            if(this._objectVo.properties.hasOwnProperty("hitMoveRectangle"))
            {
               if(rigidbody && rigidbody.body)
               {
                  if(this.gameObject.Position.x < this.hitMoveRectangle.x)
                  {
                     this.gameObject.setPosition(new Vector2D(this.hitMoveRectangle.x,this.gameObject.Position.y));
                     _loc2_.x = 0;
                  }
                  else if(this.gameObject.Position.x > this.hitMoveRectangle.x + this.hitMoveRectangle.width)
                  {
                     this.gameObject.setPosition(new Vector2D(this.hitMoveRectangle.x + this.hitMoveRectangle.width,this.gameObject.Position.y));
                     _loc2_.x = 0;
                  }
               }
            }
            if(_loc2_.length > 0)
            {
               if(this._objectVo.properties.hasOwnProperty("canDestroy") == false)
               {
                  _loc2_.zero();
               }
            }
            if(rigidbody)
            {
               rigidbody.Velocity = _loc2_;
            }
            _loc4_.frame--;
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc5_:SkillControl = null;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         _loc5_ = null;
         var _loc4_:GameObject = null;
         var _loc2_:CharEntity = null;
         super.OnSensorEnter(param1);
         if(param1.otherGameObject.other)
         {
            if(param1.otherGameObject.other.hasOwnProperty("hitBattleItemNum"))
            {
               if(param1.otherGameObject.other.hitBattleItemNum < 1)
               {
                  return;
               }
            }
         }
         if(param1.otherGameObject.tags.indexOf("magicWeapon") > -1)
         {
            return;
         }
         if(param1.otherGameObject.tag == "trigger")
         {
            return;
         }
         if(this._objectVo.properties["limitRole"])
         {
            if(!(param1.otherGameObject.tags.indexOf("player") > -1 || param1.otherGameObject.tags.indexOf("horse") > -1))
            {
               return;
            }
         }
         if(this._objectVo.properties["limitAttack"])
         {
            if(param1.otherGameObject.tags.indexOf("skill") < 0)
            {
               return;
            }
            _loc5_ = param1.otherGameObject.getComponent(SkillControl) as SkillControl;
            if(_loc5_ && _loc5_.skillConfigVo && _loc5_.skillConfigVo.actionName && _loc5_.skillConfigVo.actionName.toLocaleLowerCase().indexOf("attack") < 0)
            {
               return;
            }
            if(_loc5_ && _loc5_.skillConfigVo && !_loc5_.skillConfigVo.actionName)
            {
               return;
            }
         }
         if(this._objectVo.properties["limitSkills"])
         {
            if(param1.otherGameObject.tags.indexOf("skill") < 0)
            {
               return;
            }
            _loc3_ = this._objectVo.properties["limitSkills"].split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc3_[_loc6_] = int(_loc3_[_loc6_]);
               _loc6_++;
            }
            _loc5_ = param1.otherGameObject.getComponent(SkillControl) as SkillControl;
            if(!_loc5_)
            {
               return;
            }
            if(_loc5_ && _loc5_.skillConfigVo && _loc3_.indexOf(_loc5_.skillConfigVo.id) < 0)
            {
               return;
            }
         }
         if(this._objectVo.properties["mid"] > 0)
         {
            _loc4_ = param1.otherGameObject.parentGameObject;
            if(_loc4_)
            {
               _loc2_ = _loc4_.getComponent(CharEntity) as CharEntity;
               if(_loc2_ && _loc2_.manConfig && _loc2_.manConfig.id != this._objectVo.properties["mid"])
               {
                  return;
               }
            }
         }
         atkDirx = 1;
         atkPos = param1.otherGameObject.Position.clone();
         if(param1.otherGameObject.parentGameObject)
         {
            atkDirx = param1.otherGameObject.parentGameObject.DirectionX;
            atkPos = param1.otherGameObject.parentGameObject.Position.clone();
         }
         if(param1.otherGameObject.other)
         {
            if(param1.otherGameObject.other.hasOwnProperty("hitBattleItemNum"))
            {
               param1.otherGameObject.other.hitBattleItemNum--;
            }
         }
         OnHurt(0);
      }
      
      override public function OnHurt(param1:int) : void
      {
         var _loc2_:int = 0;
         super.OnHurt(param1);
         if(this._objectVo.properties["canDestroy"])
         {
            _loc2_ = 0;
            _loc2_ = int(this._objectVo.properties["hitDirection"]);
            if(_loc2_ == 1)
            {
               if(atkDirx != -1 || atkPos.x <= this.gameObject.Position.x)
               {
                  return;
               }
            }
            else if(_loc2_ == -1)
            {
               if(atkDirx != 1 || atkPos.x >= this.gameObject.Position.x)
               {
                  return;
               }
            }
            this.gameObject.addChild(GameFrame.battleModelManager.getHurtEffectAll(this._objectVo.properties.hitEffOffset));
            onHit();
            EventManager.emit("evt_OnHurt",{"gameObject":this.gameObject});
         }
      }
      
      private function onHit() : void
      {
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc1_:String = null;
         var _loc5_:GameObject = null;
         _loc1_ = null;
         _loc5_ = null;
         var _loc7_:int = 0;
         _loc1_ = null;
         var _loc4_:GameObject = null;
         var _loc2_:Class = null;
         var _loc8_:* = undefined;
         this._objectVo.properties.hitNum--;
         this._hitNum++;
         if(this._objectVo.properties.hasOwnProperty("aniNum"))
         {
            if(this._hitNum > this._objectVo.properties.aniNum)
            {
               this._hitNum = this._objectVo.properties.aniNum;
            }
         }
         if(this.hitNumTriggerNames)
         {
            if(this._hitNum == int(this.hitNumTriggerNames[0]))
            {
               this.trigger([this.hitNumTriggerNames[1]]);
            }
         }
         if(this._objectVo.properties.hitNum < 0)
         {
            this._objectVo.properties.hitNum = 0;
         }
         if(this._objectVo.properties.hitNum == 0)
         {
            if(!this._isover)
            {
               if(this._objectVo.properties.hitNum0TriggerNames)
               {
                  _loc3_ = this._objectVo.properties.hitNum0TriggerNames.split(";");
                  this.trigger(_loc3_);
               }
               if(this._objectVo.properties.hitNum0ActiveNames)
               {
                  activeNames();
               }
               hurtOver();
               _playhit = false;
            }
         }
         else
         {
            if(ani)
            {
               ani.Play("idle" + _hitNum);
            }
            if(this._objectVo.properties.hasOwnProperty("hitTriggerNames"))
            {
               _loc6_ = this._objectVo.properties["hitTriggerNames"].split(";");
               _loc9_ = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  _loc1_ = _loc6_[_loc9_];
                  _loc5_ = GameObject.FindGameObjectByName(_loc1_);
                  if(_loc5_)
                  {
                     _loc5_.TriggerIn(this.gameObject);
                  }
                  _loc9_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("afterHiNumTriggerNames"))
            {
               if(this._objectVo.properties.afterHiNumTriggerNames)
               {
                  if(!this.afterHiNumTriggerNames)
                  {
                     this.afterHiNumTriggerNames = this._objectVo.properties.afterHiNumTriggerNames.split(";");
                     this.afterHiNumTriggerNames[0] = int(this.afterHiNumTriggerNames[0]);
                  }
                  this.afterHiNumTriggerNames[0]--;
                  if(this.afterHiNumTriggerNames[0] <= 0)
                  {
                     _loc1_ = this.afterHiNumTriggerNames[1];
                     if(_loc1_ != "")
                     {
                        _loc5_ = GameObject.FindGameObjectByName(_loc1_);
                        if(_loc5_)
                        {
                           _loc5_.Destroy();
                        }
                     }
                  }
               }
            }
         }
         if(objectVo.properties.hasOwnProperty("hitSwitchDir"))
         {
            if(!hitSwitchDir || hitSwitchDir.length == 0)
            {
               hitSwitchDir = objectVo.properties.hitSwitchDir.split(";");
            }
            atkDirx = hitSwitchDir.shift();
         }
         if(isNaN(this._hitMoveTime) == false)
         {
            this._currMoves.push({
               "time":this._hitMoveTime,
               "attdir":atkDirx
            });
            if(objectVo.properties.hasOwnProperty("hitMoveOtherNames"))
            {
               if(!hitMoveOtherNamesa)
               {
                  hitMoveOtherNamesa = objectVo.properties.hitMoveOtherNames.split(";");
               }
               _loc7_ = 0;
               while(_loc7_ < hitMoveOtherNamesa.length)
               {
                  _loc1_ = hitMoveOtherNamesa[_loc7_];
                  _loc4_ = GameObject.FindGameObjectByName(_loc1_);
                  if(_loc4_ && _loc4_.objectVo)
                  {
                     _loc2_ = getDefinitionByName(_loc4_.objectVo.properties.script) as Class;
                     _loc8_ = _loc4_.getComponent(_loc2_);
                     _loc8_.hitMove(this.gameObject,atkDirx);
                  }
                  _loc7_++;
               }
            }
         }
         EventManager.emit("evt_onHit");
      }
      
      public function TriggerMove() : void
      {
         this.atkDirx = 1;
         onHit();
      }
      
      public function ResetHitSwitchDir(param1:int) : void
      {
         this.hitSwitchDir = [param1];
      }
      
      private function hurtOver() : void
      {
         this._isover = true;
         var _loc1_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         _loc1_.active = false;
         if(ani && ani.hasAnimation("dead"))
         {
            ani.Play("dead");
         }
         else
         {
            todestroy();
         }
      }
      
      private function todestroy() : void
      {
         if(this._objectVo.properties["afterDeadTriggerNames"])
         {
            afterDeadTrigger();
         }
         if(this._objectVo.properties["afterDeadOpenDoor"])
         {
            openDoor();
         }
         if(this._objectVo.properties["afterDeadDestoryTriggerNames"])
         {
            triggerDestroy();
         }
         this.gameObject.Destroy();
      }
      
      private function openDoor() : void
      {
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         var _loc2_:GatewayEntity = null;
         var _loc4_:Array = this._objectVo.properties["afterDeadOpenDoor"].split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(GatewayEntity) as GatewayEntity;
               _loc2_.Open();
            }
            _loc5_++;
         }
      }
      
      private function activeNames() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties.hitNum0ActiveNames.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               _loc2_.active = true;
            }
            _loc4_++;
         }
      }
      
      private function triggerDestroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadDestoryTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_ != "")
            {
               _loc2_ = GameObject.FindGameObjectByName(_loc1_);
               if(_loc2_)
               {
                  _loc2_.Destroy();
               }
            }
            _loc4_++;
         }
      }
      
      private function afterDeadTrigger() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               _loc2_.TriggerIn(this.gameObject);
            }
            _loc4_++;
         }
      }
      
      private function trigger(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = param1[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc3_)
            {
               _loc3_.TriggerIn(this.gameObject);
            }
            _loc4_++;
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this._objectVo.properties.hasOwnProperty("triggerInToDead"))
         {
            if(this._objectVo.properties.triggerInToDead == true)
            {
               _playhit = true;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("triggerToHit"))
         {
            if(this._objectVo.properties.triggerToHit == true)
            {
               this.onHit();
            }
         }
      }
      
      public function isCanHurtByRoleAttack(param1:Vector.<String>, param2:SkillConfigVO) : Boolean
      {
         if(this._objectVo.properties["limitRole"])
         {
            if(this._objectVo.properties["limitAttack"])
            {
               if(param1.indexOf("skill") < 0)
               {
                  return false;
               }
               if(param2 && param2.actionName && param2.actionName.toLocaleLowerCase().indexOf("attack") < 0)
               {
                  return false;
               }
               if(param2 && !param2.actionName)
               {
                  return false;
               }
            }
         }
         return true;
      }
   }
}

