package com.wdcgame.utils
{
   public class ZSort
   {
      
      private static var _z:int = 1;
      
      public function ZSort()
      {
         super();
      }
      
      public static function getZNone() : int
      {
         return -1;
      }
      
      public static function getZ() : int
      {
         _z = _z + 1;
         return _z;
      }
      
      public static function getZTop() : int
      {
         return 2147483647;
      }
      
      public static function setZ0() : int
      {
         return _z = 1;
      }
      
      public static function getManStartZ() : int
      {
         return 100 + getZ();
      }
   }
}

