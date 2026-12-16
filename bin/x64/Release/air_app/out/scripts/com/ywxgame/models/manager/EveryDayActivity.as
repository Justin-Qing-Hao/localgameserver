package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class EveryDayActivity extends DataManager
   {
      
      public var yearGet:Object = {};
      
      public var eliminateAct:Object = {};
      
      protected var value:Object;
      
      public function EveryDayActivity()
      {
         super();
      }
      
      public static function getIns() : EveryDayActivity
      {
         return Singleton.getIns(EveryDayActivity);
      }
      
      public function initData(param1:Object) : void
      {
         this.value = param1;
         setData("yearGet");
         setOtherData("eliminateAct");
      }
      
      protected function setData(param1:String) : void
      {
         if(value.hasOwnProperty("everyDayActivity") && value.everyDayActivity[param1] != null)
         {
            this[param1] = value.everyDayActivity[param1];
         }
      }
      
      protected function setOtherData(param1:String) : void
      {
         if(value.hasOwnProperty(param1))
         {
            this[param1] = value[param1];
         }
      }
   }
}

