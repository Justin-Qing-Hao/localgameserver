package com.wdcgame.engine.ui
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class Input implements IAnimatable
   {
      
      private static var _input:Input;
      
      private static var _mousePosition:Vector2D = new Vector2D();
      
      private static var _keydownTemps:Dictionary = new Dictionary();
      
      private var _stage:Stage;
      
      private var _keyinput:KeyboradInput;
      
      public function Input()
      {
         super();
         _input = this;
         _keyinput = new KeyboradInput();
      }
      
      public static function Clear() : void
      {
         _input._keyinput.reset();
      }
      
      public static function getLastPressDirectionXKeyCode(param1:uint, param2:uint) : int
      {
         return _input._keyinput.getLastPressDirectionXKeyCode(param1,param2);
      }
      
      public static function GetKeyDown(param1:uint) : Boolean
      {
         return _input._keyinput.justPressed(_input._keyinput.getKeyName(param1));
      }
      
      public static function GetKeyDownCharr(param1:String) : Boolean
      {
         param1 = param1.toUpperCase();
         return _input._keyinput.justPressed(param1);
      }
      
      public static function GetKeyCharr(param1:String) : Boolean
      {
         param1 = param1.toUpperCase();
         return _input._keyinput.pressed(param1);
      }
      
      public static function GetKeyCode(param1:String) : int
      {
         return _input._keyinput.getKeyCode(param1);
      }
      
      public static function GetDuble(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:Boolean = _input._keyinput.getDouble(_input._keyinput.getKeyName(param1));
         if(!_loc3_)
         {
            _loc3_ = _input._keyinput.getDouble(_input._keyinput.getKeyName(param2));
            if(_loc3_)
            {
               Input.SetDuble(param1);
            }
         }
         return _loc3_;
      }
      
      public static function SetDuble(param1:uint) : void
      {
         return _input._keyinput.setDouble(_input._keyinput.getKeyName(param1));
      }
      
      public static function GetKey(param1:uint) : Boolean
      {
         return _input._keyinput.pressed(_input._keyinput.getKeyName(param1));
      }
      
      public static function GetKeyUp(param1:uint) : Boolean
      {
         return _input._keyinput.justReleased(_input._keyinput.getKeyName(param1));
      }
      
      public static function GetMouseDown(param1:uint) : Boolean
      {
         return GetKeyDown(param1);
      }
      
      public static function GetMouse(param1:uint) : Boolean
      {
         return GetKey(param1);
      }
      
      public static function GetMouseUp(param1:uint) : Boolean
      {
         return GetKeyUp(param1);
      }
      
      public static function OnKeyDown(param1:uint, param2:Function) : void
      {
         _keydownTemps[param1] = param2;
      }
      
      public static function AddMouseDown(param1:GameObject, param2:Function) : void
      {
         param1.addEventListener("click",param2);
      }
      
      public static function RemoveMouseDown(param1:GameObject, param2:Function) : void
      {
         param1.removeEventListener("click",param2);
      }
      
      public static function get mousePosition() : Vector2D
      {
         _mousePosition.x = _input._stage.mouseX;
         _mousePosition.y = _input._stage.mouseY;
         return _mousePosition;
      }
      
      public function Init(param1:Stage) : void
      {
         _stage = param1;
         param1.addEventListener("keyDown",onKeyDown);
         param1.addEventListener("keyUp",onKeyUp);
         param1.addEventListener("mouseDown",onMouseDown);
         param1.addEventListener("mouseUp",onMouseUp);
      }
      
      public function Destroy() : void
      {
         _stage.removeEventListener("keyDown",onKeyDown);
         _stage.removeEventListener("keyUp",onKeyUp);
         _stage.removeEventListener("mouseDown",onMouseDown);
         _stage.removeEventListener("mouseUp",onMouseUp);
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         _keyinput.HandleKeyDown(0);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         _keyinput.HandleKeyUp(0);
      }
      
      private function onRightMouseDown(param1:MouseEvent) : void
      {
         _keyinput.HandleKeyDown(1);
      }
      
      private function onRightMouseUp(param1:MouseEvent) : void
      {
         _keyinput.HandleKeyUp(1);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc3_:Function = null;
         if(_keydownTemps[param1.keyCode] != null)
         {
            _loc3_ = _keydownTemps[param1.keyCode];
            for(var _loc2_:String in _keydownTemps)
            {
               delete _keydownTemps[_loc2_];
            }
            _loc3_.call();
         }
         _keyinput.HandleKeyDown(param1.keyCode);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         _keyinput.HandleKeyUp(param1.keyCode);
      }
      
      public function advanceTime(param1:Number) : void
      {
         _keyinput.advanceTime(param1);
      }
   }
}

