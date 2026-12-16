package modules.nineTower
{
   import modules.BasicMediator;
   import modules.nineTower.model.NineTowerProxy;
   import modules.nineTower.view.NineTower1Mediator;
   import modules.nineTower.view.NineTower2Mediator;
   import modules.nineTower.view.NineTower3Mediator;
   import org.moon.event.MoonEvent;
   
   public class NineTowerMediator extends BasicMediator
   {
      
      private var viewer:NineTowerModule;
      
      public function NineTowerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as NineTowerModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_NINE_1");
         }
         else if(param1.data == 1)
         {
            facade.sendNotification("OPEN_NINE_2");
         }
         else if(param1.data == 2)
         {
            facade.sendNotification("OPEN_NINE_3");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new NineTowerProxy());
         facade.registerMediator(new NineTower1Mediator("NINE_1_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new NineTower2Mediator("NINE_2_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new NineTower3Mediator("NINE_3_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MidAutumnProxy");
         facade.removeMediator("NINE_1_MEDIATOR");
         facade.removeMediator("NINE_2_MEDIATOR");
         facade.removeMediator("NINE_3_MEDIATOR");
      }
   }
}

