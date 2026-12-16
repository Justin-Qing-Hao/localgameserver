package modules.double11Dog
{
   import modules.BasicMediator;
   import modules.double11Dog.model.D11DProxy;
   import modules.double11Dog.view.D11DPoolsMediator;
   import modules.double11Dog.view.D11DShopMediator;
   import org.moon.event.MoonEvent;
   
   public class Double11DogMediator extends BasicMediator
   {
      
      private var viewer:Double11DogModule;
      
      public function Double11DogMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as Double11DogModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("over",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.type == "change")
         {
            if(param1.data == 0)
            {
               facade.sendNotification("OPEN_MID_RULE");
            }
            else
            {
               facade.sendNotification("OPEN_MID_CONTROL",false);
            }
         }
         else if(param1.type == "over")
         {
            facade.sendNotification("OPEN_MID_CONTROL",true);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new D11DProxy());
         facade.registerMediator(new D11DPoolsMediator("MID_CONTROL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new D11DShopMediator("MID_RULE_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         D11DProxy.initData(param1.serverData);
         super.setInitData(param1);
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("over",onSendMessage);
         facade.removeProxy("D11DProxy");
         facade.removeMediator("MID_CONTROL_MEDIATOR");
         facade.removeMediator("MID_RULE_MEDIATOR");
      }
   }
}

