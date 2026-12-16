package modules.utils.time
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   
   public class TimeCountDown extends TimeAbstract
   {
      
      public function TimeCountDown()
      {
         super();
      }
      
      override protected function onTimer(param1:TimerEvent = null) : void
      {
         var _loc2_:uint = _time--;
         if(_loc2_ == 0)
         {
            _time = 0;
         }
         var _loc3_:String = getShow();
         data = {
            "value":_loc2_,
            "show":_loc3_,
            "key":name
         };
         if(backfunction != null)
         {
            backfunction(data);
         }
         if(_loc2_ == 0)
         {
            this.dispatchEvent(new Event("complete"));
         }
         else
         {
            this.dispatchEvent(new Event("change"));
         }
      }
      
      public function getShow() : String
      {
         return getTimeFormatByNum(_time,":",_showNum);
      }
   }
}

