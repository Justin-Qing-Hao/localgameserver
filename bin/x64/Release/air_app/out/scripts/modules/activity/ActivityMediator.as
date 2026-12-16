package modules.activity
{
   import models.managers.DateModelManager;
   import modules.BasicMediator;
   import modules.activity.model.ActivityProxy;
   import modules.activity.view.AOnlineRewardMediator;
   import modules.activity.view.AOtherMediator;
   import modules.activity.view.AYaoQingYouLiMediator;
   import modules.activity.view.ActivityContentMediator;
   import modules.activity.view.ActivityInputMediator;
   import org.moon.event.MoonEvent;
   
   public class ActivityMediator extends BasicMediator
   {
      
      private var viewer:ActivityModule;
      
      private var proxy:ActivityProxy;
      
      public function ActivityMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ActivityModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_ACT_CONTENT_MEDIATOR",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ActivityProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new ActivityInputMediator("ACT_INPUT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ActivityContentMediator("ACT_CONTENT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new AOnlineRewardMediator("ACT_ONELINE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new AYaoQingYouLiMediator("ACT_YAOQING_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new AOtherMediator("ACT_OTHER_MEDIATOR",viewComponent,moduleName));
         DateModelManager.getIns().requestTime(backFunction);
      }
      
      private function backFunction(param1:*) : void
      {
         viewer.setData(proxy.list);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("ACT_INPUT_MEDIATOR");
         facade.removeMediator("ACT_CONTENT_MEDIATOR");
         facade.removeMediator("ACT_ONELINE_MEDIATOR");
         facade.removeMediator("ACT_YAOQING_MEDIATOR");
         facade.removeMediator("ACT_OTHER_MEDIATOR");
      }
   }
}

