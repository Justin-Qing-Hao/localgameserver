package modules.oldPlayerReturn.model
{
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import models.proxys.RequestProxy;
   
   public class OldPlayerReturnProxy extends RequestProxy
   {
      
      public static const NAME:String = "OldPlayerReturnProxy";
      
      public function OldPlayerReturnProxy(param1:String = null, param2:Object = null)
      {
         super("OldPlayerReturnProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getOldPlayerReturnReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         this.getBack(param1);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      public function getLoginReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getOldPlayerLandingReward",getLoginRewardBack,param1);
      }
      
      private function getLoginRewardBack(param1:Object) : void
      {
         this.getBack(param1);
         facade.sendNotification("UPDATE_LOGIN_REWARD");
      }
      
      private function getBack(param1:Object) : void
      {
         updateSaveData(param1);
         OldPlayerReturnManager.getIns().initData(param1);
      }
   }
}

