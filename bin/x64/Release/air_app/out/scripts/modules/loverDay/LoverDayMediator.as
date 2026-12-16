package modules.loverDay
{
   import modules.BasicMediator;
   import modules.loverDay.model.LoverDayProxy;
   import modules.loverDay.view.LDEveryDayMediator;
   import modules.loverDay.view.LDNewPlayerMediator;
   import org.moon.event.MoonEvent;
   
   public class LoverDayMediator extends BasicMediator
   {
      
      private var viewer:LoverDayModule;
      
      private var proxy:LoverDayProxy;
      
      public function LoverDayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as LoverDayModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_EVERYDAY");
         }
         else
         {
            facade.sendNotification("OPEN_NEWPLAYER");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new LoverDayProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new LDNewPlayerMediator("NEWPLAYER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new LDEveryDayMediator("EVERYDAY_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("LoverDayProxy");
         facade.removeMediator("NEWPLAYER_MEDIATOR");
         facade.removeMediator("EVERYDAY_MEDIATOR");
      }
   }
}

