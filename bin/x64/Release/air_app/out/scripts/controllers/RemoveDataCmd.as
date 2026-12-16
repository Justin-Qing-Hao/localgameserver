package controllers
{
   import com.ywxgame.models.manager.AchieveManager;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.GiftBagManager;
   import com.ywxgame.models.manager.OnlineRewardManager;
   import com.ywxgame.models.manager.PwcManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import models.managers.VipModelManager;
   import modules.chat.model.ChatProxy;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RemoveDataCmd extends SimpleCommand
   {
      
      public function RemoveDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "cmdRemoveData";
         removeData();
      }
      
      private function removeData() : void
      {
         var _loc1_:ChatProxy = facade.retrieveProxy("ChatProxy") as ChatProxy;
         if(_loc1_)
         {
            _loc1_.removeData();
         }
         ShopMallManager.getIns().removeData();
         EveryWeekSetting.getIns().removeData();
         EveryDaySetting.getIns().removeData();
         VipModelManager.getIns().removeData();
         GiftBagManager.getIns().removeData();
         OnlineRewardManager.getIns().removeData();
         DTManager.getIns().removeData();
         PwcManager.getIns().removeData();
         PwcManager.getIns().removeDataPetBadge();
         AchieveManager.getIns().removeData();
         WDTProxy.removeData();
      }
   }
}

