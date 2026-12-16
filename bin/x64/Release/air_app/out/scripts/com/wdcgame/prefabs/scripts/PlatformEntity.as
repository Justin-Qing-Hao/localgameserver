package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   
   public class PlatformEntity extends ComponentBase
   {
      
      private var _properties:PlatformData;
      
      private var rigid:RigidBody;
      
      private var _endPoint:Vector2D;
      
      private var _startPoint:Vector2D;
      
      private var _objectVo:ObjectVO;
      
      private var _isEnd:Boolean;
      
      private var maxBodySpeed:Number;
      
      private var _moveTime:Number = 0;
      
      private var _tempEndPoint:Vector2D;
      
      private var _ani:Animator;
      
      private var _stateArr:Array;
      
      private var _aniLoopMode:Array;
      
      private var _currentState:String;
      
      private var _stayTime:Number;
      
      private var _delayTime:Number = 0;
      
      private var delayTriggerNames:Array;
      
      private var delayMove:Number = 0;
      
      private var moveOtherNames:Array;
      
      private var moveOtherOffset:Object;
      
      private var checkIsOnGroundOnff:Boolean;
      
      private var whoTriggerTags:Array;
      
      private var isPlayerOn:Boolean;
      
      private var onMans:Array = [];
      
      private var _checkFrame4:int = 0;
      
      private var _downSpeed:Number;
      
      private var _upSpeed:Number;
      
      private var _swicthState:int = 1;
      
      public function PlatformEntity(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
         this._properties = new PlatformData();
         var _loc3_:Object = param1.properties;
         for(var _loc2_:String in _loc3_)
         {
            if(this._properties.hasOwnProperty(_loc2_))
            {
               this._properties[_loc2_] = _loc3_[_loc2_];
            }
         }
         this._downSpeed = this._properties.speed;
         if(_loc3_.hasOwnProperty("upSpeed"))
         {
            this._upSpeed = _loc3_.upSpeed;
         }
         var _loc4_:int = 0;
         if(_loc3_.hasOwnProperty("howMove_target") && _loc3_.howMove_target == true)
         {
            _loc4_ = 1;
         }
         this._properties.type = _loc4_;
         initData();
      }
      
      public function get platformData() : PlatformData
      {
         return _properties;
      }
      
      public function get objectVo() : ObjectVO
      {
         return _objectVo;
      }
      
      public function set objectVo(param1:ObjectVO) : void
      {
         _objectVo = param1;
      }
      
      private function initData() : void
      {
         if(isNaN(this._properties.moveAngle) == false)
         {
            this._properties.moveDir = Vector2D.right;
            this._properties.moveDir.angle = MathUtils.jiaoDu2Hudu(this._properties.moveAngle);
         }
         else
         {
            this._properties.moveDir = Vector2D.zero;
         }
         if(isNaN(this._properties.moveTime))
         {
            this._properties.moveTime = 1.7976931348623157e+308;
         }
         if(isNaN(this._properties.targetX) == false && isNaN(this._properties.targetY) == false)
         {
            _endPoint = new Vector2D(this._properties.targetX + objectVo.width / 2,this._properties.targetY + objectVo.height / 2);
            _tempEndPoint = _endPoint.clone();
         }
         if(isNaN(this._properties.stayTime))
         {
            this._properties.stayTime = 0;
         }
         if(this.objectVo.properties.moveOtherNames)
         {
            this.moveOtherNames = this.objectVo.properties.moveOtherNames.split(";");
         }
         var _loc1_:Vector2D = GameFrame.normalToBodyVelocity(this._properties.speed,0);
         maxBodySpeed = _loc1_.x;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         rigid = this.gameObject.getComponent(RigidBody) as RigidBody;
         _startPoint = this.gameObject.Position.clone();
         _ani = this.gameObject.getComponent(Animator) as Animator;
         if(_ani)
         {
            _stateArr = String(objectVo.properties["states"]).split(";");
            if(objectVo.properties.hasOwnProperty("aniLoopMode"))
            {
               _aniLoopMode = String(objectVo.properties["aniLoopMode"]).split(";");
            }
            else
            {
               _aniLoopMode = [2];
            }
            play();
         }
         this.checkIsOnGroundOnff = false;
         if(this.objectVo.properties.hasOwnProperty("checkIsOnGroundOnff"))
         {
            this.checkIsOnGroundOnff = this.objectVo.properties.checkIsOnGroundOnff;
         }
         this.whoTriggerTags = String(this._objectVo.properties.whoTriggerTag).split(";");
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
         _currentState = param1;
         _ani.GodAndPlay(param1,param2);
      }
      
      override public function get active() : Boolean
      {
         return super.active;
      }
      
      override public function set useKeyE(param1:Object) : void
      {
         super.useKeyE = param1;
         this._properties.onOff = !this._properties.onOff;
         if(!this._properties.onOff)
         {
            this.rigid.Velocity = Vector2D.zero;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc4_:GameObject = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         _loc2_ = null;
         var _loc5_:Number = NaN;
         _loc6_ = 0;
         _loc4_ = null;
         super.doInAdvance(param1);
         if(this.checkIsOnGroundOnff)
         {
            this._checkFrame4++;
            if(this._checkFrame4 >= 4)
            {
               this._checkFrame4 = 0;
               this.checkUpDown();
            }
         }
         if(moveOtherNames && !this.moveOtherOffset)
         {
            this.moveOtherOffset = {};
            _loc6_ = 0;
            while(_loc6_ < moveOtherNames.length)
            {
               _loc4_ = GameObject.FindGameObjectByName(moveOtherNames[_loc6_]);
               if(_loc4_)
               {
                  _loc2_ = _loc4_.Position.subtract(this.gameObject.Position);
                  this.moveOtherOffset[moveOtherNames[_loc6_]] = _loc2_;
               }
               _loc6_++;
            }
         }
         if(this.delayMove > 0)
         {
            this.delayMove -= param1;
            if(this.delayMove <= 0)
            {
               this.start();
            }
            return;
         }
         if(!this._properties.onOff)
         {
            return;
         }
         if(isNaN(this._stayTime) == false)
         {
            this._stayTime -= param1;
            if(this._stayTime >= 0)
            {
               return;
            }
            this._stayTime = NaN;
         }
         if(_isEnd)
         {
            if(_tempEndPoint.equals(_endPoint))
            {
               _tempEndPoint = _startPoint;
            }
            else if(_tempEndPoint.equals(_startPoint))
            {
               _tempEndPoint = _endPoint;
            }
            this.gameObject.SendMessage("movend",[this._properties,this._tempEndPoint]);
            _isEnd = false;
         }
         switch(this._properties.type)
         {
            case 0:
               if(!this._properties.moveDir)
               {
                  if(isNaN(this._properties.moveAngle))
                  {
                     throw new Error("moveAngle=NaN");
                  }
               }
               _loc3_ = this._properties.moveDir.multiply(this._properties.speed);
               _loc3_ = GameFrame.normalToBodyVelocity(_loc3_.x,_loc3_.y);
               rigid.Velocity = _loc3_;
               break;
            case 1:
               if(_tempEndPoint)
               {
                  _loc2_ = _tempEndPoint.subtract(this.gameObject.Position);
                  _loc5_ = _tempEndPoint.dist(this.gameObject.Position);
                  if(_loc5_ < this._properties.speed / GameFrame.FPS)
                  {
                     _loc2_.setXY(0,0);
                     this.rigid.position = new Vector2D(_tempEndPoint.x,_tempEndPoint.y);
                     _isEnd = true;
                  }
                  else
                  {
                     _loc2_.normalize();
                     _loc2_ = _loc2_.multiply(this._properties.speed);
                  }
                  _loc3_ = GameFrame.normalToBodyVelocity(_loc2_.x,_loc2_.y);
                  this.rigid.Velocity = _loc3_;
                  if(moveOtherNames)
                  {
                     _loc6_ = 0;
                     while(_loc6_ < moveOtherNames.length)
                     {
                        _loc4_ = GameObject.FindGameObjectByName(moveOtherNames[_loc6_]);
                        if(_loc4_)
                        {
                           _loc4_.setPosition(this.gameObject.Position.add(moveOtherOffset[moveOtherNames[_loc6_]]));
                        }
                        _loc6_++;
                     }
                  }
               }
         }
         this._moveTime += param1;
         if(this._moveTime >= this._properties.moveTime || _isEnd)
         {
            this.rigid.Velocity = Vector2D.zero;
            if(this._properties.moveNum > 0)
            {
               this._properties.moveNum--;
               if(this._properties.moveNum == 0)
               {
                  this._properties.onOff = false;
               }
               else
               {
                  this._properties.moveDir = this._properties.moveDir.multiply(-1);
               }
            }
            else if(this._properties.moveNum == 0)
            {
               this._properties.onOff = false;
            }
            else if(this._properties.moveNum == -1)
            {
               this._properties.moveDir = this._properties.moveDir.multiply(-1);
            }
            this._stayTime = this._properties.stayTime;
            this._moveTime = 0;
         }
         if(this.objectVo.properties.hasOwnProperty("delayTriggerNames"))
         {
            this._delayTime += param1;
            if(!this.delayTriggerNames)
            {
               this.delayTriggerNames = this.objectVo.properties.delayTriggerNames.split(";");
               this.delayTriggerNames[0] = Number(this.delayTriggerNames[0]);
            }
            if(this._delayTime >= this.delayTriggerNames[0])
            {
               delete this.objectVo.properties.delayTriggerNames;
               toTriggerDelay();
            }
         }
      }
      
      private function toTriggerDelay() : void
      {
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = [this.delayTriggerNames[1]];
         var _loc4_:int = 0;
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
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.objectVo.properties.hasOwnProperty("onTriggerPlay"))
         {
            if(this.objectVo.properties.onTriggerPlay)
            {
               this.play();
            }
         }
         if(this.objectVo.properties.hasOwnProperty("delayMove"))
         {
            this.delayMove = this.objectVo.properties.delayMove;
            return;
         }
         start();
      }
      
      private function start() : void
      {
         this._properties.onOff = !this._properties.onOff;
         if(this._properties.onOff)
         {
            this._moveTime = 0;
         }
         else
         {
            this.rigid.Velocity = Vector2D.zero;
         }
      }
      
      public function off() : void
      {
         _tempEndPoint = _startPoint;
         _isEnd = false;
         this._properties.onOff = false;
         if(this.checkIsOnGroundOnff)
         {
            this._properties.speed = this._upSpeed;
         }
         this.start();
      }
      
      public function on() : void
      {
         _tempEndPoint = _endPoint;
         _isEnd = false;
         this._properties.onOff = false;
         if(this.checkIsOnGroundOnff)
         {
            this._properties.speed = this._downSpeed;
         }
         this.start();
      }
      
      public function switchOnOff() : void
      {
         if(this._swicthState == 1)
         {
            this.on();
         }
         else if(this._swicthState == -1)
         {
            this.off();
         }
         this._swicthState *= -1;
      }
      
      override public function OnCollisionOnGoing(param1:Collision2D) : void
      {
         var _loc3_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:ManEntity = null;
         super.OnCollisionEnter(param1);
         if(!this.checkIsOnGroundOnff)
         {
            return;
         }
         if(param1.body == this.rigid)
         {
            _loc6_ = 0;
            _loc2_ = false;
            _loc5_ = 0;
            while(_loc5_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc5_]) > -1)
               {
                  _loc2_ = true;
               }
               _loc5_++;
            }
            _loc4_ = param1.otherGameObject.getComponent(ManEntity) as ManEntity;
            if(_loc2_)
            {
               if(this.onMans.indexOf(_loc4_) == -1)
               {
                  this.onMans.push(_loc4_);
               }
            }
         }
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:ManEntity = null;
         var _loc6_:int = 0;
         super.OnCollisionExit(param1);
         if(param1.body == this.rigid)
         {
            _loc7_ = 0;
            _loc2_ = false;
            _loc5_ = 0;
            while(_loc5_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc5_]) > -1)
               {
                  _loc2_ = true;
               }
               _loc5_++;
            }
            _loc4_ = param1.otherGameObject.getComponent(ManEntity) as ManEntity;
            if(_loc2_)
            {
               _loc6_ = 0;
               while(_loc6_ < this.onMans.length)
               {
                  if(this.onMans[_loc6_] == _loc4_)
                  {
                     break;
                  }
                  _loc6_++;
               }
            }
         }
      }
      
      private function checkUpDown() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:int = 0;
         var _loc2_:CharEntity = null;
         _loc3_ = 0;
         while(_loc3_ < this.onMans.length)
         {
            _loc2_ = this.onMans[_loc3_];
            if(_loc2_)
            {
               if(!(_loc2_.isDie || _loc2_.deleted))
               {
                  if(_loc2_.currStandBody == this.rigid.body && _loc2_.body.position.y < this.rigid.position.y && _loc2_.body.position.y >= this.rigid.position.y - this.rigid.body.bounds.height / 2 - 10)
                  {
                     _loc1_ = true;
                  }
               }
            }
            _loc3_++;
         }
         if(this.isPlayerOn != _loc1_)
         {
            this.isPlayerOn = _loc1_;
            if(this.isPlayerOn)
            {
               this.on();
            }
            else
            {
               this.off();
            }
         }
      }
   }
}

import com.wdcgame.utils.Vector2D;

class PlatformData
{
   
   public var targetX:Number;
   
   public var targetY:Number;
   
   public var speed:Number;
   
   public var moveDir:Vector2D;
   
   public var moveAngle:Number;
   
   public var moveNum:int;
   
   public var moveTime:Number;
   
   public var active:Boolean;
   
   public var type:int;
   
   public var onOff:Boolean;
   
   public var stayTime:Number;
   
   public function PlatformData()
   {
      super();
   }
}
