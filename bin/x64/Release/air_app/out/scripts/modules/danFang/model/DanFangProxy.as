package modules.danFang.model
{
   import com.ywxgame.models.manager.DanFangManager;
   import com.ywxgame.models.manager.TaskManager;
   import modules.task.model.TaskProxy;
   
   public class DanFangProxy extends TaskProxy
   {
      
      public static const NAME:String = "DanFangProxy";
      
      public function DanFangProxy(param1:String = null, param2:Object = null)
      {
         super("DanFangProxy",param2);
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getStove",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         DanFangManager.getIns().initData(param1.stove);
         facade.sendNotification("UPDATE_DANFANG");
      }
      
      public function make(param1:Object) : void
      {
         sendMessage("scene.activityHandler.stoveRefine",makeBack,param1);
      }
      
      private function makeBack(param1:Object) : void
      {
         DanFangManager.getIns().initData(param1.stove);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_DANFANG");
      }
      
      public function makeTicket(param1:Object) : void
      {
         sendMessage("scene.activityHandler.stoveRefine_ticket",makeTicketBack,param1);
      }
      
      private function makeTicketBack(param1:Object) : void
      {
         makeBack(param1);
      }
      
      public function upgrade(param1:Object) : void
      {
         sendMessage("scene.activityHandler.stoveUpgrade",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         DanFangManager.getIns().initData(param1.stove);
         facade.sendNotification("UPDATE_DANFANG");
      }
      
      public function delectCd(param1:Object) : void
      {
         sendMessage("scene.activityHandler.stoveRefineCancelCD",delectCdBack,param1);
      }
      
      private function delectCdBack(param1:Object) : void
      {
         DanFangManager.getIns().initData(param1.stove);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_DANFANG");
      }
      
      override protected function commitBack(param1:Object) : void
      {
         param1.from = "task";
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         TaskManager.getIns().type = getTaskLabel(param1.quest.id);
         TaskManager.getIns().stateGetReward(param1.quest.id);
         facade.sendNotification("UPDATE_TASK");
      }
      
      public function getRank(param1:*) : void
      {
         sendMessage("scene.activityHandler.getAllStoveFirstUser",getRankBack,param1);
      }
      
      private function getRankBack(param1:Object) : void
      {
         DanFangManager.getIns().setRankDatas(param1.data);
         facade.sendNotification("UPDATE_RANK");
      }
   }
}

