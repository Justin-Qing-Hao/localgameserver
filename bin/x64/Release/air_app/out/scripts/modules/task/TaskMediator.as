package modules.task
{
   import modules.BasicMediator;
   import modules.task.model.TaskProxy;
   import modules.task.view.TaskContentMediator;
   import modules.task.view.TaskListMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TaskMediator extends BasicMediator
   {
      
      private var viewer:TaskModule;
      
      public function TaskMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TaskModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("TASK_UPDATE_LIST",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new TaskProxy("TaskProxy"));
         facade.registerMediator(new TaskContentMediator("CONTENT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TaskListMediator("LIST_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [undefined,"TASK_UPDATE_LIST","TASK_UPDATE_CONTENT","UPDATE_TASK_NAVIGATE","CLOSE_MODULE","UPDATE_DAY_RED"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "TASK_UPDATE_LIST":
            case "TASK_UPDATE_CONTENT":
            case "UPDATE_TASK_NAVIGATE":
               viewer.hideShowNoData();
               viewer.updateRed();
               break;
            case "UPDATE_DAY_RED":
               viewer.updateRed();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("LIST_MEDIATOR");
         facade.removeMediator("CONTENT_MEDIATOR");
         facade.removeProxy("TaskProxy");
      }
   }
}

