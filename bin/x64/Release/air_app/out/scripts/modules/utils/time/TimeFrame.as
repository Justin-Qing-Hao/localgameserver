package modules.utils.time
{
   import flash.events.Event;
   import flash.utils.Timer;
   import org.moon.basic.BasicContent;
   
   public class TimeFrame extends BasicContent
   {
      
      private var _lastDate:Date;
      
      private var _elapsedTime:Number = 0;
      
      private var frameTime:Number;
      
      private var time:Timer;
      
      public function TimeFrame()
      {
         super();
      }
      
      public function start(param1:Number = 33) : void
      {
         frameTime = param1;
         _lastDate = null;
         _elapsedTime = 0;
         if(time != null)
         {
            this.stop();
         }
         time = new Timer(param1);
         time.addEventListener("timer",onEnterFrame);
         time.start();
      }
      
      public function stop() : void
      {
         _lastDate = null;
         if(time != null)
         {
            time.stop();
            time.removeEventListener("timer",onEnterFrame);
            time = null;
         }
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Date = new Date();
         if(!_lastDate)
         {
            _lastDate = _loc2_;
         }
         var _loc3_:Number = _loc2_.time - _lastDate.time;
         _lastDate = _loc2_;
         _elapsedTime += _loc3_;
         if(_elapsedTime < frameTime)
         {
            return;
         }
         _elapsedTime -= frameTime;
         this.newDispatchEvent("time",_loc3_ / frameTime);
      }
      
      override public function dispose() : void
      {
         this.stop();
         super.dispose();
      }
   }
}

