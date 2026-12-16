package modules.whiteDragonTask
{
   import modules.BasicMediator;
   import modules.utils.Unify;
   import modules.whiteDragonTask.controller.BuyWelfareCommand;
   import modules.whiteDragonTask.controller.GetRewardCommand;
   import modules.whiteDragonTask.model.WDTProxy;
   import modules.whiteDragonTask.view.WDTDoubleMediator;
   import modules.whiteDragonTask.view.WDTRewardMediator;
   import modules.whiteDragonTask.view.WDTShopMediator;
   import modules.whiteDragonTask.view.WDTTaskMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WhiteDragonTaskMediator extends BasicMediator
   {
      
      private var viewer:WhiteDragonTaskModule;
      
      public function WhiteDragonTaskMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as WhiteDragonTaskModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_DOUBLE");
               break;
            case 1:
               facade.sendNotification("OPEN_TASK");
               break;
            case 2:
               facade.sendNotification("OPEN_REWARD");
               break;
            case 3:
               facade.sendNotification("OPEN_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new WDTProxy("WDTProxy"));
         facade.registerMediator(new WDTDoubleMediator("MED_DOUBLE",viewComponent,moduleName));
         facade.registerMediator(new WDTTaskMediator("MED_TASK",viewComponent,moduleName));
         facade.registerMediator(new WDTRewardMediator("MED_REWARD",viewComponent,moduleName));
         facade.registerMediator(new WDTShopMediator("MED_SHOP",viewComponent,moduleName));
         facade.registerCommand("BUY_WELFARE",BuyWelfareCommand);
         facade.registerCommand("GET_REWARD",GetRewardCommand);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnShop")
         {
            Unify.openModule("shop",41);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_MONEY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
               break;
            default:
               return;
         }
         if(viewer.parent)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("change",onSendMessage);
         facade.removeProxy("WDTProxy");
         facade.removeMediator("MED_DOUBLE");
         facade.removeMediator("MED_SHOP");
         facade.removeMediator("MED_TASK");
         facade.removeMediator("MED_REWARD");
         facade.removeCommand("BUY_WELFARE");
         facade.removeCommand("GET_REWARD");
      }
   }
}

