package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import nape.dynamics.InteractionFilter;
   import nape.geom.AABB;
   import nape.phys.BodyList;
   import nape.phys.Material;
   
   public class OnOffGroundEntity extends ComponentBase
   {
      
      private var _ani:Animator;
      
      private var objectVo:ObjectVO;
      
      private var _currentState:String;
      
      private var _stateArr:Array;
      
      private var _delayArr:Array;
      
      private var _aniLoopMode:Array;
      
      private var body:RigidBody;
      
      private var _standOffDelay:Number;
      
      private var _offing:Boolean;
      
      private var _isStand:Boolean;
      
      private var _whoTriggerTag:Array;
      
      private var _autoStand:Boolean;
      
      private var _delayTime:Number;
      
      private var drop_active:Boolean;
      
      private var _dropGas:Vector.<GameObject> = new Vector.<GameObject>();
      
      public function OnOffGroundEntity(param1:ObjectVO)
      {
         this.objectVo = param1;
         super();
      }
      
      public function getComplete() : Boolean
      {
         return _currentState == objectVo.properties.completeState;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _ani = this.gameObject.getComponent(Animator) as Animator;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(objectVo.properties["states"] == undefined)
         {
            throw new NullError(this.objectVo.name + "-stateArr=null");
         }
         _stateArr = String(objectVo.properties["states"]).split(";");
         _aniLoopMode = String(objectVo.properties["aniLoopMode"]).split(";");
         _delayArr = String(objectVo.properties.delay).split(";");
         _standOffDelay = _delayArr[0];
         play();
         if(this.objectVo.properties.hasOwnProperty("whoTriggerTag"))
         {
            _whoTriggerTag = this.objectVo.properties.whoTriggerTag.split(";");
         }
         _autoStand = false;
         if(this.objectVo.properties.hasOwnProperty("autoStand"))
         {
            _autoStand = this.objectVo.properties.autoStand;
         }
         this._delayTime = -1;
         if(this.objectVo.properties.hasOwnProperty("delayTime"))
         {
            this._delayTime = this.objectVo.properties.delayTime;
         }
         this.drop_active = false;
         if(this.objectVo.properties.hasOwnProperty("drop_active"))
         {
            this.drop_active = this.objectVo.properties.drop_active;
         }
         if(_autoStand)
         {
            if(this._delayTime == -1)
            {
               this._delayTime = Number(_delayArr[3]);
            }
            GameFrame.juggler.delayCall(this.toAutoStand,this._delayTime);
         }
      }
      
      private function toAutoStand() : void
      {
         _isStand = true;
         if(_standOffDelay > 0 && _offing == false)
         {
            drop();
         }
      }
      
      private function play() : void
      {
         var _loc1_:String = _stateArr.shift();
         _stateArr.push(_loc1_);
         var _loc2_:int = _aniLoopMode.shift();
         _aniLoopMode.push(_loc2_);
         setCurrentState(_loc1_,_loc2_);
      }
      
      private function setCurrentState(param1:String, param2:int) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         _currentState = param1;
         _ani.GodAndPlay(param1,param2);
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override public function OnBullet(param1:GameObject) : void
      {
         var _loc3_:SkillControl = null;
         var _loc2_:SkillParam = null;
         var _loc4_:Boolean = false;
         if(this.objectVo.properties.hasOwnProperty("destroyBySkillBullet"))
         {
            _loc3_ = param1.getComponent(SkillControl) as SkillControl;
            if(_loc3_)
            {
               _loc2_ = _loc3_.skill;
               if(_loc2_.bullet && _loc2_.bullet2)
               {
                  _loc4_ = true;
                  if(this.objectVo.properties.hasOwnProperty("drop_shootAssetLink"))
                  {
                     if(this.objectVo.properties.drop_shootAssetLink != _loc2_.shootAssetLink)
                     {
                        _loc4_ = false;
                     }
                  }
                  if(this.objectVo.properties.hasOwnProperty("open_shootAssetLink"))
                  {
                     if(this.objectVo.properties.open_shootAssetLink == _loc2_.shootAssetLink)
                     {
                        _loc4_ = false;
                     }
                  }
                  if(_loc4_)
                  {
                     if(_standOffDelay > 0 && _offing == false)
                     {
                        drop();
                     }
                  }
               }
            }
         }
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         super.OnCollisionEnter(param1);
         if(_whoTriggerTag && _whoTriggerTag.length > 0)
         {
            _loc2_ = false;
            _loc3_ = 0;
            while(_loc3_ < _whoTriggerTag.length)
            {
               if(param1.otherGameObject.tags.indexOf(_whoTriggerTag[_loc3_]) > -1)
               {
                  _loc2_ = true;
                  break;
               }
               _loc3_++;
            }
            if(!_loc2_)
            {
               return;
            }
         }
         if(param1.body == this.body && param1.normal.y < 0)
         {
            _isStand = true;
            if(_standOffDelay > 0 && _offing == false)
            {
               drop();
            }
         }
      }
      
      private function drop() : void
      {
         _offing = true;
         play();
         var _loc1_:Number = _delayArr.shift();
         _delayArr.push(_loc1_);
         GameFrame.juggler.delayCall(off,_loc1_);
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         super.OnCollisionExit(param1);
         if(_whoTriggerTag && _whoTriggerTag.length > 0)
         {
            _loc2_ = false;
            _loc3_ = 0;
            while(_loc3_ < _whoTriggerTag.length)
            {
               if(param1.otherGameObject.tags.indexOf(_whoTriggerTag[_loc3_]) > -1)
               {
                  _loc2_ = true;
                  break;
               }
               _loc3_++;
            }
            if(!_loc2_)
            {
               return;
            }
         }
         if(param1.body == this.body)
         {
            _isStand = false;
         }
      }
      
      private function off() : void
      {
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:GameObject = null;
         var _loc4_:Vector2D = null;
         var _loc5_:RigidBody = null;
         var _loc7_:Boolean = false;
         this.gameObject.active = this.drop_active;
         var _loc8_:String = this.objectVo.properties.bodys;
         if(_loc8_)
         {
            if(this.drop_active)
            {
               this.body.active = false;
            }
            _loc6_ = _loc8_.split("|");
            _loc9_ = 0;
            while(_loc9_ < _loc6_.length)
            {
               _loc3_ = _loc6_[_loc9_].split(";");
               _loc1_ = new GameObject();
               _loc4_ = this.gameObject.Position.clone();
               _loc5_ = new RigidBody("st",_loc4_);
               _loc5_.addBoxCollider(int(_loc3_[0]),int(_loc3_[1]),int(_loc3_[2]),int(_loc3_[3]));
               _loc5_.collisionGroup = this.body.collisionGroup;
               _loc5_.collisionMask = this.body.collisionMask;
               _loc5_.material = new Material(0,0,0,1,0);
               _loc1_.addComponent(_loc5_);
               _loc1_.start();
               _loc1_.Awake();
               this._dropGas.push(_loc1_);
               _loc9_++;
            }
         }
         if(this.objectVo.properties.hasOwnProperty("drop_active_body"))
         {
            _loc7_ = Boolean(this.objectVo.properties.drop_active_body);
            this.body.active = _loc7_;
         }
         var _loc2_:Number = _delayArr.shift();
         _delayArr.push(_loc2_);
         GameFrame.juggler.delayCall(appear,_loc2_);
      }
      
      private function appear() : void
      {
         if(this.deleted || this.isDie || !this.body || !this.body.body)
         {
            return;
         }
         play();
         this.gameObject.active = true;
         this.body.active = true;
         var _loc2_:int = 0;
         while(_loc2_ < _dropGas.length)
         {
            _dropGas[_loc2_].Destroy();
            _loc2_++;
         }
         _dropGas.length = 0;
         var _loc1_:Number = _delayArr.shift();
         _delayArr.push(_loc1_);
         GameFrame.juggler.delayCall(idle,_loc1_);
      }
      
      override protected function doIn1Second() : void
      {
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc1_:Vector2D = null;
         super.doIn1Second();
         var _loc3_:InteractionFilter = new InteractionFilter(256,2);
         var _loc4_:AABB = this.body.body.bounds.copy();
         var _loc5_:BodyList = Nape.Ins.space.bodiesInAABB(_loc4_,true,true,_loc3_);
         if(_loc5_.length > 0)
         {
            _loc6_ = 0;
            for(; _loc6_ < _loc5_.length; _loc6_++)
            {
               if(this.active)
               {
                  try
                  {
                     _loc2_ = _loc5_.at(_loc6_).userData.data.gameObject;
                     if(_loc2_.tag.indexOf("player") > -1 || _loc2_.tag.indexOf("pet") > -1 || _loc2_.tag.indexOf("horse") > -1)
                     {
                        _loc1_ = _loc2_.Position.clone();
                        _loc1_.y += 60;
                        _loc2_.setPosition(_loc1_);
                     }
                  }
                  catch(error:Error)
                  {
                     continue;
                  }
               }
            }
         }
      }
      
      private function idle() : void
      {
         var _loc1_:Number = NaN;
         play();
         _offing = false;
         if(this._autoStand)
         {
            _loc1_ = _delayArr.shift();
            _delayArr.push(_loc1_);
            GameFrame.juggler.delayCall(this.toAutoStand,_loc1_);
         }
         else if(_isStand)
         {
            this.drop();
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = !this.gameObject.active;
         }
      }
   }
}

