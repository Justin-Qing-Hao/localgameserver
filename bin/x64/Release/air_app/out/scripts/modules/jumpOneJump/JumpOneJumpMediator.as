package modules.jumpOneJump
{
   import modules.BasicMediator;
   import modules.jumpOneJump.model.JOJProxy;
   import modules.jumpOneJump.view.JOJGameMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JumpOneJumpMediator extends BasicMediator
   {
      
      private var viewer:JumpOneJumpModule;
      
      private var proxy:JOJProxy;
      
      public function JumpOneJumpMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as JumpOneJumpModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            proxy.start({});
         }
         else
         {
            proxy.startTicket({});
         }
         viewer.addCover(-1);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new JOJProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new JOJGameMediator("JOJGAME_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_JOJGAME","WARN_CANCEL","CMD_CODE_ERROR","INPUT_ERROR_CANCEL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_JOJGAME":
               viewer.removeCover();
               viewer.update();
               break;
            case "CMD_CODE_ERROR":
            case "INPUT_ERROR_CANCEL":
            case "WARN_CANCEL":
               viewer.removeCover();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         var _loc2_:String = param1;
         if("btn_shop" === _loc2_)
         {
            facade.sendNotification("CMD_CREATE_MODULE",19,"shop");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("JOJProxy");
         facade.removeMediator("JOJGAME_MEDIATOR");
      }
   }
}

