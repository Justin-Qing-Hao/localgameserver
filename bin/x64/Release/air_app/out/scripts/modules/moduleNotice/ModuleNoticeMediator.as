package modules.moduleNotice
{
   import modules.BasicMediator;
   import modules.moduleNotice.model.MNProxy;
   import modules.moduleNotice.utils.MNConst;
   import modules.moduleNotice.view.MNMoreMediator;
   import modules.moduleNotice.view.MNOneMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ModuleNoticeMediator extends BasicMediator
   {
      
      private var viewer:ModuleNoticeModule;
      
      public function ModuleNoticeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ModuleNoticeModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_MN_MORE");
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new MNProxy());
         facade.registerMediator(new MNMoreMediator("MN_MORE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MNOneMediator("MN_ONE_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TASK_NAVIGATE");
         nameList.push(MNConst.CLOSE_MAIN);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_TASK_NAVIGATE":
            case MNConst.UPDATE_MAIN:
               viewer.update();
               break;
            case MNConst.CLOSE_MAIN:
               viewer.removeFromParent(true);
               facade.removeMediator("moduleNotice");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MNProxy");
         facade.removeMediator("MN_MORE_MEDIATOR");
         facade.removeMediator("MN_ONE_MEDIATOR");
      }
   }
}

