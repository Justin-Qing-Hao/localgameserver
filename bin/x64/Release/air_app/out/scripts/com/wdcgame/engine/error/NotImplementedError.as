package com.wdcgame.engine.error
{
   public class NotImplementedError extends Error
   {
      
      public function NotImplementedError(param1:String = null)
      {
         if(!param1)
         {
            param1 = "未实现";
         }
         super(param1);
      }
   }
}

