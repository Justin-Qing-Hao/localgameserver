package com.wdcgame.engine.display
{
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Sprite;
   
   public interface IComponent
   {
      
      function get Display() : Sprite;
      
      function advanceTime(param1:Number) : void;
      
      function Awake() : void;
      
      function AfterInit() : void;
      
      function get gameObject() : GameObject;
      
      function set gameObject(param1:GameObject) : void;
      
      function Destroy() : void;
      
      function OnDestroy() : void;
      
      function OnCollisionEnter(param1:Collision2D) : void;
      
      function OnCollisionOnGoing(param1:Collision2D) : void;
      
      function OnCollisionExit(param1:Collision2D) : void;
      
      function OnSensorEnter(param1:Collision2D) : void;
      
      function OnSensorExit(param1:Collision2D) : void;
      
      function OnSensorOnGoing(param1:Collision2D) : void;
      
      function OnFluidEnter(param1:Collision2D) : void;
      
      function OnFluidExit(param1:Collision2D) : void;
      
      function OnPreCallBack(param1:Collision2D) : void;
      
      function GetPreFlag() : *;
      
      function get active() : Boolean;
      
      function set active(param1:Boolean) : void;
      
      function get useKeyE() : Object;
      
      function set useKeyE(param1:Object) : void;
      
      function get isDie() : Boolean;
      
      function set isDie(param1:Boolean) : void;
      
      function get updateEnabled() : Boolean;
      
      function set updateEnabled(param1:Boolean) : void;
      
      function UpdateVelocity(param1:Vector2D) : void;
      
      function setMaxVelocity(param1:Vector2D) : void;
      
      function AddOtherVelocity(param1:Vector2D) : void;
      
      function OnHurt(param1:int) : void;
      
      function TriggerIn(param1:Object) : void;
      
      function TriggerInPlay(param1:Object) : void;
      
      function TriggerOut(param1:Object) : void;
      
      function SendMessage(param1:String, param2:Object) : void;
      
      function OnBullet(param1:GameObject) : void;
   }
}

