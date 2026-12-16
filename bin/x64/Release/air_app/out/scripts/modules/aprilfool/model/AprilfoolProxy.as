package modules.aprilfool.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   
   public class AprilfoolProxy extends RequestProxy
   {
      
      public static const NAME:String = "AprilfoolProxy";
      
      public function AprilfoolProxy(param1:String = null, param2:Object = null)
      {
         super("AprilfoolProxy",param2);
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getAprilFoolInfo",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         facade.sendNotification("scene.activityHandler.getAprilFoolInfo",param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getAprilFoolReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         facade.sendNotification("scene.activityHandler.getAprilFoolReward",param1);
      }
      
      public function getItem(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getWelfare",getItemBack,param1);
      }
      
      private function getItemBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("scene.activityHandler.getWelfare",param1);
      }
      
      public function getReset(param1:Object) : void
      {
         sendMessage("scene.activityHandler.restAprilFoolInfo",getResetBack,param1);
      }
      
      private function getResetBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         getInfoBack(param1);
      }
   }
}

