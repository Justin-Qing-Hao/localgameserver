package com.wdcgame.engine.error
{
   public class NullError extends Error
   {
      
      public function NullError(param1:String = null)
      {
         super(param1 ? param1 : "空数值");
      }
   }
}

