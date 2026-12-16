package modules.newPlayerTask
{
   import models.configs.CommonConfig;
   import modules.BasicMediator;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.newPlayerTask.view.NPContentMediator;
   import modules.newPlayerTask.view.NPRewardMediator;
   import modules.newPlayerTask.view.NPShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NewPlayerTaskMediator extends BasicMediator
   {
      
      private var viewer:NewPlayerTaskModule;
      
      public function NewPlayerTaskMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as NewPlayerTaskModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data <= CommonConfig.newPlayerTask)
         {
            facade.sendNotification("OPEN_NP_CONTENT",param1.data);
            facade.sendNotification("OPEN_NP_REWARD",param1.data);
         }
         else
         {
            facade.sendNotification("OPEN_NP_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new NewPlayerTaskProxy());
         facade.registerMediator(new NPRewardMediator("NP_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new NPContentMediator("NP_CONTENT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new NPShopMediator("NP_SHOW_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","CLOSE_MODULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            viewer.updateGetIcon();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("NewPlayerTaskProxy");
         facade.removeMediator("NP_REWARD_MEDIATOR");
         facade.removeMediator("NP_CONTENT_MEDIATOR");
         facade.removeMediator("NP_SHOW_MEDIATOR");
      }
   }
}

