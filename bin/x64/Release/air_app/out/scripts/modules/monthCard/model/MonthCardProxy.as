package modules.monthCard.model
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import models.proxys.RequestProxy;
   
   public class MonthCardProxy extends RequestProxy
   {
      
      public static var monthCardData:Object;
      
      public static const NAME:String = "MonthCardProxy";
      
      public function MonthCardProxy(param1:String = null, param2:Object = null)
      {
         super("MonthCardProxy",param2);
      }
      
      public function buy(param1:Object) : void
      {
         sendMessage("scene.shopHandler.buyMonthCard",buyBack,param1);
      }
      
      private function buyBack(param1:Object) : void
      {
         monthCardData = param1.monthCard;
         if(param1.sceneBuff)
         {
            BuffSceneManager.getIns().initData(param1.sceneBuff);
         }
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_DATA");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getMonthCardReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         monthCardData = param1.monthCard;
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_DATA");
      }
   }
}

