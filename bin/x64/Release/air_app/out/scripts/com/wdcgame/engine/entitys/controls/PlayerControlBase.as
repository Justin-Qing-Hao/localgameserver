package com.wdcgame.engine.entitys.controls
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.ui.InputInstance;
   
   public class PlayerControlBase extends ComponentBase
   {
      
      protected var _input:InputInstance;
      
      public function PlayerControlBase()
      {
         super();
      }
      
      public function get input() : InputInstance
      {
         return _input;
      }
      
      public function getKeyW() : Boolean
      {
         return false;
      }
      
      public function getKeyS() : Boolean
      {
         return false;
      }
      
      public function getKeyA() : Boolean
      {
         return false;
      }
      
      public function getKeyD() : Boolean
      {
         return false;
      }
   }
}

