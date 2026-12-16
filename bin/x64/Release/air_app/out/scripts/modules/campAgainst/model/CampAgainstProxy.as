package modules.campAgainst.model
{
   import com.ywxgame.models.manager.ActivityManager;
   import models.proxys.RequestProxy;
   
   public class CampAgainstProxy extends RequestProxy
   {
      
      public static const NAME:String = "CampAgainstProxy";
      
      public function CampAgainstProxy(param1:String = null, param2:Object = null)
      {
         super("CampAgainstProxy",param2);
      }
      
      public function getHeat(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getCampAgainstCampHeat",getHeatBack,param1);
      }
      
      private function getHeatBack(param1:Object) : void
      {
         ActivityManager.getIns().updateCampAgainstInfo(param1);
         facade.sendNotification("UPDATE_HEAT",param1);
      }
      
      public function turnWho(param1:Object) : void
      {
         sendMessage("scene.activityHandler.selectCampAgainstCamp",turnWhoBack,param1);
      }
      
      private function turnWhoBack(param1:Object) : void
      {
         ActivityManager.getIns().updateCampAgainstMy(param1);
         facade.sendNotification("TURN_WHO",param1);
         facade.sendNotification("UPDATE_HEAT");
      }
      
      public function turnCount(param1:Object) : void
      {
         sendMessage("scene.activityHandler.turnCampAgainst",turnCountBack,param1);
      }
      
      private function turnCountBack(param1:Object) : void
      {
         ActivityManager.getIns().updateCampAgainstHeat(param1);
         ActivityManager.getIns().updateCampAgainstMy(param1);
         this.updateSaveData(param1);
         facade.sendNotification("TURN_COUNT",param1);
         facade.sendNotification("UPDATE_HEAT");
      }
      
      public function rewardLevel(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getCampAgainstLevelReward",rewardLevelBack,param1);
      }
      
      private function rewardLevelBack(param1:Object) : void
      {
         ActivityManager.getIns().updateCampAgainstMy(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_REWARD",param1);
      }
      
      public function rewardWinLost(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getCampAgainstReward",rewardWinLostBack,param1);
      }
      
      private function rewardWinLostBack(param1:Object) : void
      {
         ActivityManager.getIns().updateCampAgainstMy(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_REWARD",param1);
      }
   }
}

