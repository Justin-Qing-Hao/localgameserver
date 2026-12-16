package com.wdcgame.engine.ui
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   
   public class KeyboradInput implements IAnimatable
   {
      
      public var ESCAPE:Boolean;
      
      public var F1:Boolean;
      
      public var F2:Boolean;
      
      public var F3:Boolean;
      
      public var F4:Boolean;
      
      public var F5:Boolean;
      
      public var F6:Boolean;
      
      public var F7:Boolean;
      
      public var F8:Boolean;
      
      public var F9:Boolean;
      
      public var F10:Boolean;
      
      public var F11:Boolean;
      
      public var F12:Boolean;
      
      public var ONE:Boolean;
      
      public var TWO:Boolean;
      
      public var THREE:Boolean;
      
      public var FOUR:Boolean;
      
      public var FIVE:Boolean;
      
      public var SIX:Boolean;
      
      public var SEVEN:Boolean;
      
      public var EIGHT:Boolean;
      
      public var NINE:Boolean;
      
      public var ZERO:Boolean;
      
      public var NUMPADONE:Boolean;
      
      public var NUMPADTWO:Boolean;
      
      public var NUMPADTHREE:Boolean;
      
      public var NUMPADFOUR:Boolean;
      
      public var NUMPADFIVE:Boolean;
      
      public var NUMPADSIX:Boolean;
      
      public var NUMPADSEVEN:Boolean;
      
      public var NUMPADEIGHT:Boolean;
      
      public var NUMPADNINE:Boolean;
      
      public var NUMPADZERO:Boolean;
      
      public var PAGEUP:Boolean;
      
      public var PAGEDOWN:Boolean;
      
      public var HOME:Boolean;
      
      public var END:Boolean;
      
      public var INSERT:Boolean;
      
      public var MINUS:Boolean;
      
      public var NUMPADMINUS:Boolean;
      
      public var PLUS:Boolean;
      
      public var NUMPADPLUS:Boolean;
      
      public var DELETE:Boolean;
      
      public var BACKSPACE:Boolean;
      
      public var TAB:Boolean;
      
      public var Q:Boolean;
      
      public var W:Boolean;
      
      public var E:Boolean;
      
      public var R:Boolean;
      
      public var T:Boolean;
      
      public var Y:Boolean;
      
      public var U:Boolean;
      
      public var I:Boolean;
      
      public var O:Boolean;
      
      public var P:Boolean;
      
      public var LBRACKET:Boolean;
      
      public var RBRACKET:Boolean;
      
      public var BACKSLASH:Boolean;
      
      public var CAPSLOCK:Boolean;
      
      public var A:Boolean;
      
      public var S:Boolean;
      
      public var D:Boolean;
      
      public var F:Boolean;
      
      public var G:Boolean;
      
      public var H:Boolean;
      
      public var J:Boolean;
      
      public var K:Boolean;
      
      public var L:Boolean;
      
      public var SEMICOLON:Boolean;
      
      public var QUOTE:Boolean;
      
      public var ENTER:Boolean;
      
      public var SHIFT:Boolean;
      
      public var Z:Boolean;
      
      public var X:Boolean;
      
      public var C:Boolean;
      
      public var V:Boolean;
      
      public var B:Boolean;
      
      public var N:Boolean;
      
      public var M:Boolean;
      
      public var COMMA:Boolean;
      
      public var PERIOD:Boolean;
      
      public var NUMPADPERIOD:Boolean;
      
      public var SLASH:Boolean;
      
      public var NUMPADSLASH:Boolean;
      
      public var CONTROL:Boolean;
      
      public var ALT:Boolean;
      
      public var SPACE:Boolean;
      
      public var UP:Boolean;
      
      public var DOWN:Boolean;
      
      public var LEFT:Boolean;
      
      public var RIGHT:Boolean;
      
      public var MOUSE0:Boolean;
      
      public var MOUSE1:Boolean;
      
      public var MOUSE2:Boolean;
      
      private var _keys:Object;
      
      private var _map:Array;
      
      private var _pressedKey:Vector.<KeyVO> = new Vector.<KeyVO>();
      
      private var _changeCurrent2_3:Array = [];
      
      private var _changeCurrent2__2:Array = [];
      
      public function KeyboradInput()
      {
         super();
         _keys = {};
         _map = new Array(256);
         init();
      }
      
      private function init() : void
      {
         var _loc1_:uint = 0;
         _loc1_ = 65;
         while(_loc1_ <= 90)
         {
            addKey(String.fromCharCode(_loc1_),_loc1_++);
         }
         _loc1_ = 48;
         addKey("ZERO",_loc1_++);
         addKey("ONE",_loc1_++);
         addKey("TWO",_loc1_++);
         addKey("THREE",_loc1_++);
         addKey("FOUR",_loc1_++);
         addKey("FIVE",_loc1_++);
         addKey("SIX",_loc1_++);
         addKey("SEVEN",_loc1_++);
         addKey("EIGHT",_loc1_++);
         addKey("NINE",_loc1_++);
         _loc1_ = 96;
         addKey("NUMPADZERO",_loc1_++);
         addKey("NUMPADONE",_loc1_++);
         addKey("NUMPADTWO",_loc1_++);
         addKey("NUMPADTHREE",_loc1_++);
         addKey("NUMPADFOUR",_loc1_++);
         addKey("NUMPADFIVE",_loc1_++);
         addKey("NUMPADSIX",_loc1_++);
         addKey("NUMPADSEVEN",_loc1_++);
         addKey("NUMPADEIGHT",_loc1_++);
         addKey("NUMPADNINE",_loc1_++);
         addKey("PAGEUP",33);
         addKey("PAGEDOWN",34);
         addKey("HOME",36);
         addKey("END",35);
         addKey("INSERT",45);
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            addKey("F" + _loc1_,111 + _loc1_++);
         }
         addKey("ESCAPE",27);
         addKey("MINUS",189);
         addKey("NUMPADMINUS",109);
         addKey("PLUS",187);
         addKey("NUMPADPLUS",107);
         addKey("DELETE",46);
         addKey("BACKSPACE",8);
         addKey("LBRACKET",219);
         addKey("RBRACKET",221);
         addKey("BACKSLASH",220);
         addKey("CAPSLOCK",20);
         addKey("SEMICOLON",186);
         addKey("QUOTE",222);
         addKey("ENTER",13);
         addKey("SHIFT",16);
         addKey("COMMA",188);
         addKey("PERIOD",190);
         addKey("NUMPADPERIOD",110);
         addKey("SLASH",191);
         addKey("NUMPADSLASH",191);
         addKey("CONTROL",17);
         addKey("ALT",18);
         addKey("SPACE",32);
         addKey("UP",38);
         addKey("DOWN",40);
         addKey("LEFT",37);
         addKey("RIGHT",39);
         addKey("TAB",9);
         addKey("MOUSE0",0);
         addKey("MOUSE1",1);
         addKey("MOUSE2",2);
      }
      
      private function addKey(param1:String, param2:uint) : void
      {
         _keys[param1] = param2;
         _map[param2] = new KeyVO(param1,0,0,param2);
      }
      
      public function pressed(param1:String) : Boolean
      {
         return this[param1];
      }
      
      public function justPressed(param1:String) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         var _loc2_:KeyVO = _map[_keys[param1]];
         while(true)
         {
            if(_loc2_.current != 2)
            {
               if(_loc2_.last > 0)
               {
                  var _loc3_:Number = int(GameFrame.getTime() * 1000) - _loc2_.last + 1;
                  if(_loc3_ >= 0)
                  {
                     if(_loc3_ <= 100)
                     {
                        break;
                     }
                  }
                  _loc2_.last = 0;
               }
               return false;
            }
            break;
         }
         _loc2_.last = 0;
         _changeCurrent2_3.push(_loc2_);
         if(_loc2_.current > 0)
         {
            _loc2_.current = 1;
         }
         return true;
      }
      
      public function justReleased(param1:String) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         var _loc2_:Boolean = _map[_keys[param1]].current == -1;
         if(_loc2_)
         {
            _changeCurrent2__2.push(_map[_keys[param1]]);
         }
         return _loc2_;
      }
      
      public function getKeyCode(param1:String) : int
      {
         return _keys[param1];
      }
      
      public function getKeyName(param1:uint) : String
      {
         if(!_map[param1])
         {
            return null;
         }
         return _map[param1].name;
      }
      
      public function HandleKeyDown(param1:uint) : void
      {
         var _loc3_:KeyVO = _map[param1];
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.current > 0)
         {
            _loc3_.current = 1;
         }
         else
         {
            _loc3_.current = 2;
            _loc3_.last = int(GameFrame.getTime() * 1000) + 1;
            _loc3_.addPressTime(GameFrame.getTime());
         }
         this[_loc3_.name] = true;
         var _loc2_:int = _pressedKey.indexOf(_loc3_);
         if(_loc2_ == -1)
         {
            _pressedKey.unshift(_loc3_);
         }
      }
      
      public function HandleKeyUp(param1:uint) : void
      {
         var _loc3_:KeyVO = _map[param1];
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.current > 0)
         {
            _loc3_.current = -1;
         }
         else
         {
            _loc3_.current = 0;
         }
         this[_loc3_.name] = false;
         var _loc2_:int = _pressedKey.indexOf(_loc3_);
         if(_loc2_ != -1)
         {
            _pressedKey.splice(_loc2_,1);
         }
      }
      
      public function reset() : void
      {
         for each(var _loc1_:KeyVO in _map)
         {
            _loc1_.current = -1;
            _loc1_.last = 0;
            this[_loc1_.name] = false;
         }
         _pressedKey.length = 0;
      }
      
      public function destroy() : void
      {
         for each(var _loc1_:KeyVO in _map)
         {
            _loc1_ = null;
         }
         _map = null;
         _keys = null;
      }
      
      public function getDouble(param1:String) : Boolean
      {
         var _loc2_:KeyVO = _map[_keys[param1]];
         var _loc3_:Boolean = _loc2_.isDouble;
         if(_loc2_.current == -1)
         {
            _loc3_ = false;
         }
         return _loc3_;
      }
      
      public function setDouble(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:KeyVO = _map[_keys[param1]];
         if(param2)
         {
            _loc3_.addPressTime(GameFrame.getTime());
            _loc3_.addPressTime(GameFrame.getTime());
         }
         else
         {
            _loc3_.removePressTime();
         }
      }
      
      public function getLastPressDirectionXKeyCode(param1:uint, param2:uint) : int
      {
         var _loc3_:int = 0;
         if(_pressedKey.length == 0)
         {
            return -1;
         }
         _loc3_ = 0;
         while(_loc3_ < _pressedKey.length)
         {
            if(_pressedKey[_loc3_].code == param1 || _pressedKey[_loc3_].code == param2)
            {
               return _pressedKey[_loc3_].code;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(param1 == -2)
         {
            for each(var _loc4_:KeyVO in _map)
            {
               _loc4_.last = 0;
            }
         }
         _changeCurrent2_3.length = 0;
         _changeCurrent2__2.length = 0;
      }
   }
}

