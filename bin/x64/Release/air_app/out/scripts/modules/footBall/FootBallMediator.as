package modules.footBall
{
   import modules.BasicMediator;
   import modules.footBall.model.FootBallProxy;
   import modules.footBall.view.FBGameMediator;
   import org.moon.event.MoonEvent;
   
   public class FootBallMediator extends BasicMediator
   {
      
      private var viewer:FootBallModule;
      
      public function FootBallMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FootBallModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new FootBallProxy());
         facade.registerMediator(new FBGameMediator("MED_GAME",viewComponent,moduleName));
         facade.sendNotification("OPEN_GAME");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("MED_GAME");
      }
   }
}

