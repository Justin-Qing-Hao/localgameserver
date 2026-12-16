package modules.greetCard.model
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import modules.task.model.TaskProxy;
   
   public class GreetCardProxy extends TaskProxy
   {
      
      public static const NAME:String = "GreetCardProxy";
      
      public function GreetCardProxy(param1:String = null, param2:Object = null)
      {
         super("GreetCardProxy",param2);
      }
      
      public function updateLevel(param1:Object) : void
      {
         sendMessage("scene.activityHandler.upgradeGreetCard",updateLevelBack,param1);
      }
      
      private function updateLevelBack(param1:Object) : void
      {
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_LEVEL",param1.give[0].id);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getGreetCard2Buff",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         BuffSceneManager.getIns().initData(param1.buffs);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
         this.alert(0,"领取成功");
      }
   }
}

