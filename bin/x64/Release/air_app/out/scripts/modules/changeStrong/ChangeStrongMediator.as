package modules.changeStrong
{
   import modules.BasicMediator;
   import modules.changeStrong.model.ChangeStrongProxy;
   import org.moon.event.MoonEvent;
   
   public class ChangeStrongMediator extends BasicMediator
   {
      
      private var viewer:ChangeStrongModule;
      
      private var proxy:ChangeStrongProxy;
      
      public function ChangeStrongMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ChangeStrongModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ChangeStrongProxy();
         facade.registerProxy(proxy);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("ChangeStrongProxy");
      }
   }
}

