package modules.stove
{
   import modules.BasicMediator;
   import modules.stove.controller.ItemTranspondCmd;
   import modules.stove.model.StoveProxy;
   import modules.stove.view.BatchMediator;
   import modules.stove.view.StoveBagMediator;
   import modules.stove.view.StoveMakeMediator;
   import modules.stove.view.StoveShowMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StoveMediator extends BasicMediator
   {
      
      private var viewer:StoveModule;
      
      private var proxy:StoveProxy;
      
      public function StoveMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as StoveModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("STOVE_REMOVE_DATA",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "STOVE_REMOVE_DATA")
         {
            facade.sendNotification("STOVE_REMOVE_DATA");
         }
         else
         {
            facade.sendNotification("UPDATE_MAKE",param1.data);
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData)
         {
            if(isNaN(param1.localData) == false)
            {
               if(param1.localData > 0)
               {
                  viewer.openTree(String(param1.localData));
               }
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["REMOVE_ICON","STOVE_LEVEL_UPDATE","CLOSE_MODULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "REMOVE_ICON":
               viewer.updateTree();
               break;
            case "STOVE_LEVEL_UPDATE":
               viewer.updateTree();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new StoveProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new StoveBagMediator("BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new StoveMakeMediator("MAKE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new StoveShowMediator("SHOW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new BatchMediator("BATCH_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_ITEM_TRANSPOND",ItemTranspondCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_xf")
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",null,"heartMedical");
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("click",onSendMessage);
         facade.removeMediator("MAKE_MEDIATOR");
         facade.removeMediator("BAG_MEDIATOR");
         facade.removeMediator("SHOW_MEDIATOR");
         facade.removeMediator("BATCH_MEDIATOR");
         facade.removeCommand("CMD_ITEM_TRANSPOND");
      }
   }
}

