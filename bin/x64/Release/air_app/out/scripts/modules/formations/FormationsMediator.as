package modules.formations
{
   import modules.BasicMediator;
   import modules.formations.controller.UpdateFlagCmd;
   import modules.formations.model.ForProxy;
   import modules.formations.view.ForBagMediator;
   import modules.formations.view.ForSureWashMediator;
   import modules.formations.view.ForWashMediator;
   import modules.formations.view.ForYanSureWashMediator;
   import modules.formations.view.ForYanWashMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FormationsMediator extends BasicMediator
   {
      
      private var viewer:FormationsModule;
      
      private var proxy:ForProxy;
      
      public function FormationsMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FormationsModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            facade.sendNotification("CLOSE_VIEW");
            if(param1.data == 0)
            {
               facade.sendNotification("OPEN_BAG");
            }
            else if(param1.data == 1)
            {
               facade.sendNotification("OPEN_WASH");
            }
            else if(param1.data == 2)
            {
               facade.sendNotification("OPEN_WASH_YAN");
            }
         }
         else
         {
            facade.sendNotification("SELECT_ITEM",param1.data);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ForProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new ForWashMediator("WASH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ForYanWashMediator("WASH_YAN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ForSureWashMediator("WASH_SURE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ForYanSureWashMediator("WASH_YAN_SURE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ForBagMediator("BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_UPDATE_FLAG",UpdateFlagCmd);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_FLAG");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_FLAG" === _loc2_)
         {
            viewer.updateText();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("DTZFProxy");
         facade.removeMediator("WASH_MEDIATOR");
         facade.removeMediator("WASH_YAN_MEDIATOR");
         facade.removeMediator("WASH_SURE_MEDIATOR");
         facade.removeMediator("WASH_YAN_SURE_MEDIATOR");
         facade.removeMediator("BAG_MEDIATOR");
         facade.removeCommand("CMD_UPDATE_FLAG");
      }
   }
}

