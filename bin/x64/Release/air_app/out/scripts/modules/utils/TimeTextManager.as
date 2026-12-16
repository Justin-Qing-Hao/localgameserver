package modules.utils
{
   import com.wdcgame.utils.Singleton;
   import flash.utils.Dictionary;
   import modules.utils.time.TimeText;
   import org.moon.TextManager;
   
   public class TimeTextManager extends Singleton
   {
      
      private var names:Dictionary = new Dictionary();
      
      public function TimeTextManager()
      {
         super();
      }
      
      public static function getIns() : TimeTextManager
      {
         return Singleton.getIns(TimeTextManager);
      }
      
      public function createTimeText(param1:String, param2:int = 10, param3:uint = 6233605, param4:int = 14, param5:String = "left") : TimeText
      {
         var _loc6_:TimeText = null;
         if(names[param1] == null)
         {
            _loc6_ = new TimeText(param1,TextManager.createTextField(0,0,10,18,param5,param4,param3),param2);
            names[param1] = _loc6_;
         }
         else
         {
            _loc6_ = names[param1];
         }
         return _loc6_;
      }
      
      public function getTimeText(param1:String) : TimeText
      {
         return names[param1];
      }
      
      public function removeTimeText(param1:String) : void
      {
         var _loc2_:TimeText = names[param1];
         if(_loc2_)
         {
            _loc2_.dispose();
            _loc2_ = null;
            delete names[param1];
         }
      }
   }
}

