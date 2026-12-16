package modules.speedDevelop
{
   import modules.BasicMediator;
   import modules.speedDevelop.model.SDProxy;
   import modules.speedDevelop.view.SDActiveMediator;
   import modules.speedDevelop.view.SDPlayerMediator;
   import modules.speedDevelop.view.SDRechargeMediator;
   import modules.speedDevelop.view.SDShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SpeedDevelopMediator extends BasicMediator
   {
      
      private var viewer:SpeedDevelopModule;
      
      public function SpeedDevelopMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SpeedDevelopModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("SD_CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_SD_ACTIVE");
               break;
            case 1:
               facade.sendNotification("OPEN_SD_PLAYER",param1.data);
               break;
            case 2:
               facade.sendNotification("OPEN_SD_PLAYER",param1.data);
               break;
            case 3:
               facade.sendNotification("OPEN_SD_RECHARGE");
               break;
            case 4:
               facade.sendNotification("OPEN_SD_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new SDProxy());
         facade.registerMediator(new SDPlayerMediator("SD_PLAYER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SDShopMediator("SD_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SDRechargeMediator("SD_RECHARGE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SDActiveMediator("SD_ACTIVE_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_RED");
         nameList.push("GOTO_TABBAR");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_RED":
               viewer.updateRed();
               break;
            case "GOTO_TABBAR":
               viewer.setTabbar(Number(param1.getBody()));
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SDProxy");
         facade.removeMediator("SD_PLAYER_MEDIATOR");
         facade.removeMediator("SD_SHOP_MEDIATOR");
         facade.removeMediator("SD_RECHARGE_MEDIATOR");
         facade.removeMediator("SD_ACTIVE_MEDIATOR");
      }
   }
}

