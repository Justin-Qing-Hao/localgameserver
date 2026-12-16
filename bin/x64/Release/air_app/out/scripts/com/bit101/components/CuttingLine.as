package com.bit101.components
{
   import flash.display.DisplayObjectContainer;
   
   public class CuttingLine extends Panel
   {
      
      private var wNum:Number;
      
      public function CuttingLine(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:Number = 100)
      {
         this.wNum = param4;
         super(param1,param2,param3);
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(wNum,2);
      }
   }
}

