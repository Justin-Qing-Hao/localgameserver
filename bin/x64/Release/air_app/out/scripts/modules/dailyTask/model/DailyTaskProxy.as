package modules.dailyTask.model
{
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.TaskManager;
   import modules.task.model.TaskProxy;
   
   public class DailyTaskProxy extends TaskProxy
   {
      
      public static const NAME:String = "DailyTaskProxy";
      
      public function DailyTaskProxy(param1:String = null, param2:Object = null)
      {
         super("DailyTaskProxy",param2);
      }
      
      public function signIn(param1:Object) : void
      {
         sendMessage("scene.dailyTaskHandler.dailyTaskSignIn",signInBack,param1);
      }
      
      private function signInBack(param1:Object) : void
      {
         updateSaveData(param1);
         DailyTaskManager.getIns().initData(param1.data);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.dailyTaskHandler.getReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         DailyTaskManager.getIns().initData(param1.data);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      override protected function commitBack(param1:Object) : void
      {
         updateSaveData(param1);
         TaskManager.getIns().stateGetRewardDaily(param1.quest);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

