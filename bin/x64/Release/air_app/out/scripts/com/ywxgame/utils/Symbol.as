package com.ywxgame.utils
{
   public class Symbol
   {
      
      public static const colon:String = ": ";
      
      public function Symbol()
      {
         super();
      }
      
      public static function useMidBracket(param1:String) : String
      {
         return "【" + param1 + "】";
      }
      
      public static function useMinBracket(param1:String) : String
      {
         return "（" + param1 + "）";
      }
   }
}

