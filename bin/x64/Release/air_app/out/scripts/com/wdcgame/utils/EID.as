package com.wdcgame.utils
{
   public class EID
   {
      
      private static var _id:int = 1;
      
      public function EID()
      {
         super();
      }
      
      public static function getId() : int
      {
         _id = _id + 1;
         return _id;
      }
      
      public static function reset() : void
      {
         _id = 1;
      }
      
      public static function getMax() : int
      {
         return 2147483647;
      }
   }
}

