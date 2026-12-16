package modules.dragonBoat.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   
   public class DragonBoatProxy extends RequestProxy
   {
      
      public static const NAME:String = "DragonBoatProxy";
      
      public function DragonBoatProxy(param1:String = null, param2:Object = null)
      {
         super("DragonBoatProxy",param2);
      }
      
      public function getDataInfo(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getDragonData",getDataBack,param1);
      }
      
      private function getDataBack(param1:Object) : void
      {
         facade.sendNotification("scene.activityHandler.getDragonData",param1);
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.activityHandler.beginDragonBoat",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         facade.sendNotification("scene.activityHandler.beginDragonBoat",param1);
         EveryDaySetting.getIns().initData(param1);
      }
      
      public function startTicket(param1:Object) : void
      {
         sendMessage("scene.activityHandler.beginDragonBoatWithTicket",startTicketBack,param1);
      }
      
      private function startTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("scene.activityHandler.beginDragonBoat",param1);
      }
      
      public function over(param1:Object) : void
      {
         sendMessage("scene.activityHandler.endDragonBoat",overBack,param1);
      }
      
      private function overBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("scene.activityHandler.endDragonBoat",param1);
      }
      
      public function reward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getDragonReward",rewardBack,param1);
      }
      
      private function rewardBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("scene.activityHandler.getDragonReward",param1);
      }
   }
}

