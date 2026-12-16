package modules.landingReward15.model
{
   import com.ywxgame.models.manager.LR15Manager;
   import models.proxys.RequestProxy;
   
   public class LR15Proxy extends RequestProxy
   {
      
      public static const NAME:String = "LR15Proxy";
      
      public function LR15Proxy(param1:String = null, param2:Object = null)
      {
         super("LR15Proxy",param2);
      }
      
      public function rewardOne(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getSummerLoginReward",rewardOneBack,param1);
      }
      
      public function rewardMore(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getSummerLoginRewards",rewardOneBack,param1);
      }
      
      private function rewardOneBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         LR15Manager.getIns().initData(param1);
         facade.sendNotification("UPDATE_REWARD");
      }
      
      public function exalt(param1:Object) : void
      {
         sendMessage("scene.activityHandler.openSummerHighLvLogin",exaltBack,param1);
      }
      
      private function exaltBack(param1:Object) : void
      {
         this.rewardOneBack(param1);
         facade.sendNotification("CLOSE_VIEW");
      }
   }
}

