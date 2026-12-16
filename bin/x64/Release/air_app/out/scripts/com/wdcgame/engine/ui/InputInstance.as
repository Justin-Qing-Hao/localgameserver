package com.wdcgame.engine.ui
{
   import com.wdcgame.engine.animation.IAnimatable;
   
   public class InputInstance implements IAnimatable
   {
      
      public var name:String;
      
      private var _keyinput:KeyboradInput;
      
      public function InputInstance()
      {
         super();
         _keyinput = new KeyboradInput();
      }
      
      public function onKeyDown(param1:uint, param2:int = 0) : void
      {
         if(name == "0" && (param1 == 69 || param1 == 81))
         {
         }
         _keyinput.HandleKeyDown(param1);
      }
      
      public function onKeyUp(param1:uint) : void
      {
         if(name == "0")
         {
         }
         _keyinput.HandleKeyUp(param1);
      }
      
      public function getLastPressDirectionXKeyCode(param1:uint, param2:uint) : int
      {
         return _keyinput.getLastPressDirectionXKeyCode(param1,param2);
      }
      
      public function GetKeyDown(param1:uint) : Boolean
      {
         return _keyinput.justPressed(_keyinput.getKeyName(param1));
      }
      
      public function GetKeyDownCharr(param1:String) : Boolean
      {
         param1 = param1.toUpperCase();
         return _keyinput.justPressed(param1);
      }
      
      public function GetDuble(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:Boolean = _keyinput.getDouble(_keyinput.getKeyName(param1));
         if(!_loc3_)
         {
            _loc3_ = _keyinput.getDouble(_keyinput.getKeyName(param2));
            if(_loc3_)
            {
               this.SetDuble(param1);
            }
         }
         return _loc3_;
      }
      
      public function SetDuble(param1:uint, param2:Boolean = true) : void
      {
         return _keyinput.setDouble(_keyinput.getKeyName(param1),param2);
      }
      
      public function GetKey(param1:uint) : Boolean
      {
         return _keyinput.pressed(_keyinput.getKeyName(param1));
      }
      
      public function GetKeyUp(param1:uint) : Boolean
      {
         return _keyinput.justReleased(_keyinput.getKeyName(param1));
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(param1 == -1)
         {
            this._keyinput.reset();
            return;
         }
         _keyinput.advanceTime(param1);
      }
   }
}

