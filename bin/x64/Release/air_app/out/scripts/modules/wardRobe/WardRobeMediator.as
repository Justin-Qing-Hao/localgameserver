package modules.wardRobe
{
   import modules.BasicMediator;
   import modules.wardRobe.controller.UpdateUserCmd;
   import modules.wardRobe.model.WardRobeProxy;
   import modules.wardRobe.view.WRBagMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WardRobeMediator extends BasicMediator
   {
      
      private var viewer:WardRobeModule;
      
      private var proxy:WardRobeProxy;
      
      public function WardRobeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as WardRobeModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.takeOff(param1.data);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_BAG",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WardRobeProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_UPDATE_USER",UpdateUserCmd);
         facade.registerMediator(new WRBagMediator("WR_BAG_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_WR_BAG");
         setTwoHead();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ROLE_HEAD");
         nameList.push("REFRESH_DATA");
         nameList.push("UPDATE_ACTIVE_BAG");
         nameList.push("TRY_ON");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ROLE_HEAD":
               viewer.updateUserVo();
               break;
            case "UPDATE_ACTIVE_BAG":
               viewer.refreshActiveTab();
               break;
            case "REFRESH_DATA":
               viewer.updateProp(param1.getBody());
               break;
            case "TRY_ON":
               viewer.updateTryOn(param1.getBody());
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnReset")
         {
            viewer.updateProp();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("WardRobeProxy");
         facade.removeMediator("WR_BAG_MEDIATOR");
         facade.removeCommand("CMD_UPDATE_USER");
      }
   }
}

