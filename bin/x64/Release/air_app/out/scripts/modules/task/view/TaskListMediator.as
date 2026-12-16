package modules.task.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TaskListMediator extends EventMediator
   {
      
      private var viewer:TaskListView = new TaskListView();
      
      private var label:int;
      
      public function TaskListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("TASK_UPDATE_CONTENT",param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","TASK_UPDATE_LIST","UPDATE_TASK_NUM","ADD_NEW_TASK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "ADD_NEW_TASK":
               viewer.setData(label);
               viewer.updateItem();
               break;
            case "UPDATE_ITEM":
               if(param1.getBody() == 3)
               {
                  viewer.setData(label);
               }
               viewer.updateItem();
               break;
            case "TASK_UPDATE_LIST":
               label = int(param1.getBody());
               viewer.setData(label);
               break;
            case "UPDATE_TASK_NUM":
               viewer.updateTitle();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

