package com.wdcgame.engine.display
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import nape.callbacks.PreFlag;
   
   public class ComponentBase extends EventDispatcher implements IComponent, IAnimatable
   {
      
      private var _Display:Sprite = new Sprite();
      
      private var _gameObject:GameObject;
      
      protected var _deleted:Boolean;
      
      private var _updateEnabled:Boolean = true;
      
      private var _active:Boolean;
      
      private var _useKeyE:Object;
      
      private var _inTrigger:Boolean;
      
      private var _time1:Number = 0;
      
      public function ComponentBase()
      {
         super();
      }
      
      public function get otherVelo() : Vector2D
      {
         return null;
      }
      
      public function SendMessage(param1:String, param2:Object) : void
      {
      }
      
      public function get isinTrigger() : Boolean
      {
         return _inTrigger;
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function Destroy() : void
      {
         if(deleted)
         {
            return;
         }
         OnDestroyBefore();
         _deleted = true;
         OnDestroy();
         if(this.Display.parent && this.Display.parent.contains(this.Display))
         {
            this.Display.parent.removeChild(this.Display);
         }
         if(this.gameObject)
         {
            this.gameObject.RemoveComponent(this);
         }
      }
      
      public function OnDestroy() : void
      {
      }
      
      public function OnDestroyBefore() : void
      {
      }
      
      public function OnCollisionEnter(param1:Collision2D) : void
      {
      }
      
      public function OnCollisionOnGoing(param1:Collision2D) : void
      {
      }
      
      public function OnCollisionExit(param1:Collision2D) : void
      {
      }
      
      public function OnSensorEnter(param1:Collision2D) : void
      {
      }
      
      public function OnSensorOnGoing(param1:Collision2D) : void
      {
      }
      
      public function OnSensorExit(param1:Collision2D) : void
      {
      }
      
      public function get Display() : Sprite
      {
         return _Display;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_deleted)
         {
            return;
         }
         doInAdvance(param1);
         _time1 += param1;
         if(_time1 >= 1)
         {
            _time1 -= 1;
            doIn1Second();
         }
      }
      
      protected function doIn1Second() : void
      {
      }
      
      protected function doInAdvance(param1:Number) : void
      {
      }
      
      public function get gameObject() : GameObject
      {
         return _gameObject;
      }
      
      public function set gameObject(param1:GameObject) : void
      {
         _gameObject = param1;
      }
      
      public function Awake() : void
      {
      }
      
      public function get isDie() : Boolean
      {
         return this.gameObject.isDie;
      }
      
      public function set isDie(param1:Boolean) : void
      {
         if(this.gameObject)
         {
            this.gameObject.isDie = param1;
         }
      }
      
      public function get updateEnabled() : Boolean
      {
         return _updateEnabled;
      }
      
      public function set updateEnabled(param1:Boolean) : void
      {
         _updateEnabled = param1;
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         _active = param1;
      }
      
      public function get useKeyE() : Object
      {
         return _useKeyE;
      }
      
      public function set useKeyE(param1:Object) : void
      {
         _useKeyE = param1;
      }
      
      public function UpdateVelocity(param1:Vector2D) : void
      {
      }
      
      public function setMaxVelocity(param1:Vector2D) : void
      {
      }
      
      public function AddOtherVelocity(param1:Vector2D) : void
      {
      }
      
      public function OnHurt(param1:int) : void
      {
      }
      
      public function TriggerIn(param1:Object) : void
      {
         _inTrigger = true;
      }
      
      public function TriggerOut(param1:Object) : void
      {
         _inTrigger = false;
      }
      
      public function OnFluidEnter(param1:Collision2D) : void
      {
      }
      
      public function OnFluidExit(param1:Collision2D) : void
      {
      }
      
      public function OnPreCallBack(param1:Collision2D) : void
      {
      }
      
      public function GetPreFlag() : *
      {
         return PreFlag.ACCEPT;
      }
      
      public function OnBullet(param1:GameObject) : void
      {
      }
      
      public function AfterInit() : void
      {
      }
      
      public function TriggerInPlay(param1:Object) : void
      {
      }
   }
}

