package modules.holidayWelfare
{
   import com.ywxgame.models.manager.BagModelManager;
   import localfix.LocalHolidayUI;
   import modules.BasicMediator;
   import modules.holidayWelfare.controller.BuyLevelCommand;
   import modules.holidayWelfare.controller.BuyWelfareCommand;
   import modules.holidayWelfare.controller.GetRewardCommand;
   import modules.holidayWelfare.model.HWProxy;
   import modules.holidayWelfare.view.HW1Mediator;
   import modules.holidayWelfare.view.HW2Mediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HolidayWelfareMediator extends BasicMediator
   {
      
      private var viewer:HolidayWelfareModule;
      
      private var proxy:HWProxy;
      
      public function HolidayWelfareMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as HolidayWelfareModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_HW1");
         }
         else
         {
            facade.sendNotification("OPEN_HW2");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new HWProxy("HWProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new HW1Mediator("HW1_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HW2Mediator("HW2_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("BUY_WELFARE",BuyWelfareCommand);
         facade.registerCommand("BUY_LEVEL",BuyLevelCommand);
         facade.registerCommand("GET_REWARD",GetRewardCommand);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(LocalHolidayUI.button(param1))
         {
            return;
         }
         super.buttonHandler(param1);
         if(param1 == "btnBuyMoney")
         {
            facade.sendNotification("BUY_LEVEL");
         }
         else if(param1 == "btnBuyWelfare")
         {
            facade.sendNotification("BUY_WELFARE");
         }
         else if(param1 == "btnGetReward")
         {
            if(BagModelManager.getIns().useItems.hasEmptyNum == 0)
            {
               viewer.alert(664);
               return;
            }
            if(BagModelManager.getIns().commonItems.hasEmptyNum == 0)
            {
               viewer.alert(663);
               return;
            }
            if(BagModelManager.getIns().feathers.hasEmptyNum == 0)
            {
               viewer.alert(83);
               return;
            }
            facade.sendNotification("GET_REWARD",1);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MAIN");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_MAIN" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("HWProxy");
         facade.removeMediator("HW1_MEDIATOR");
         facade.removeMediator("HW2_MEDIATOR");
         facade.removeCommand("BUY_WELFARE");
         facade.removeCommand("BUY_LEVEL");
         facade.removeCommand("GET_REWARD");
      }
   }
}

