package com.wdcgame.engine.entitys
{
   import flash.geom.Rectangle;
   
   public class AttackRecViewControl extends ViewRecControl implements IAttackControl
   {
      
      private var _acname:String;
      
      public function AttackRecViewControl(param1:String, param2:Rectangle, param3:Boolean = false)
      {
         super(param2,param3);
         this._acname = param1;
      }
      
      public function GetAcName() : String
      {
         return _acname;
      }
      
      override protected function getDebugLineStyleColor() : uint
      {
         return 16711680;
      }
      
      override protected function getDebugLineStyleThick() : Number
      {
         return 1;
      }
   }
}

