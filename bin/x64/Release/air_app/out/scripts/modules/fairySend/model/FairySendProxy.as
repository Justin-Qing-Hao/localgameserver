package modules.fairySend.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   
   public class FairySendProxy extends RequestProxy
   {
      
      public static const NAME:String = "FairySendProxy";
      
      public function FairySendProxy(param1:String = null, param2:Object = null)
      {
         super("FairySendProxy",param2);
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.collect",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         this.alert(970);
         EveryDaySetting.getIns().initData(param1);
         FSendManager.getIns().initData(param1);
         facade.sendNotification("FS_SEND");
      }
      
      public function reward(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.getCollectReward",rewardBack,param1);
      }
      
      private function rewardBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         FSendManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("FS_REWARD");
      }
      
      public function refresh(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.refreshCollectTask",refreshBack,param1);
      }
      
      private function refreshBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         FSendManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("FS_REFRESH");
      }
      
      public function addNum(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.buyCollectCount",addNumBack,param1);
      }
      
      private function addNumBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_NUM");
      }
      
      public function reset(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.reset",refreshBack,param1);
      }
      
      public function complete(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.complete",rewardBack,param1);
      }
   }
}

