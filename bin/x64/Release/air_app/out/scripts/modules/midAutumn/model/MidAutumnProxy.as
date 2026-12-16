package modules.midAutumn.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   import modules.midAutumn.utils.MidConfigConst;
   
   public class MidAutumnProxy extends RequestProxy
   {
      
      public static const NAME:String = "MidAutumnProxy";
      
      private var log:Object;
      
      public function MidAutumnProxy(param1:String = null, param2:Object = null)
      {
         super("MidAutumnProxy",param2);
      }
      
      public function boCake(param1:Object) : void
      {
         sendMessage("scene.activityHandler.midBoCake",boCakeBack,param1);
      }
      
      protected function boCakeBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         MidConfigConst.bcid = param1.bcId;
         MidConfigConst.points = param1.points;
         facade.sendNotification("BOBING_START");
      }
      
      public function getLog() : void
      {
         sendMessage("scene.activityHandler.getMidBoCakeLog",logBack,data);
      }
      
      private function logBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MID_RECORD",param1);
      }
   }
}

