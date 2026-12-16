package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class StoveManager extends Singleton
   {
      
      private var _exp:Number = 0;
      
      private var _level:Number = 1;
      
      public function StoveManager()
      {
         super();
      }
      
      public static function getIns() : StoveManager
      {
         return Singleton.getIns(StoveManager);
      }
      
      public function initData(param1:Object) : void
      {
         _exp = param1.exp;
         _level = param1.level;
      }
      
      public function get exp() : Number
      {
         return _exp;
      }
      
      public function set exp(param1:Number) : void
      {
         _exp = param1;
      }
      
      public function get level() : Number
      {
         return _level;
      }
      
      public function set level(param1:Number) : void
      {
         _level = param1;
      }
   }
}

