package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class LevelResultParamBase extends VoBasic
   {
      
      private var _time:Number;
      
      private var _hitComboMax:int;
      
      private var _win:Boolean;
      
      public function LevelResultParamBase(param1:Boolean, param2:Number, param3:int)
      {
         super();
         this._win = param1;
         this._hitComboMax = param3;
         this._time = param2;
      }
      
      public function get time() : Number
      {
         return _time;
      }
      
      public function get hitComboMax() : int
      {
         return _hitComboMax;
      }
      
      public function get win() : Boolean
      {
         return _win;
      }
      
      public function set win(param1:Boolean) : void
      {
         this._win = param1;
      }
   }
}

