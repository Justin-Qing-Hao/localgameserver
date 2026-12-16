package modules.taskNavigate
{
   import modules.BasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TaskNavigateMediator extends BasicMediator
   {
      
      private var viewer:TaskNavigateModule;
      
      private var isShow:Boolean = true;
      
      public function TaskNavigateMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TaskNavigateModule;
      }
      
      override protected function initStartupCommand() : void
      {
         showHide();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn" === _loc2_)
         {
            showHide();
         }
      }
      
      private function showHide() : void
      {
         isShow = !isShow;
         viewer.getMainPanel().main.visible = isShow;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TASK_NAVIGATE":
               viewer.updateItem();
               break;
            case "SHOW_TASK_NAVIGATE":
               viewer.visible = param1.getBody();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_TASK_NAVIGATE","SHOW_TASK_NAVIGATE"];
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

