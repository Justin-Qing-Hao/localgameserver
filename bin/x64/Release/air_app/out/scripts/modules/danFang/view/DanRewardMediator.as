package modules.danFang.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.danFang.model.DanFangProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DanRewardMediator extends EventMediator
   {
      
      private var viewer:DanRewardView = new DanRewardView();
      
      private var proxy:DanFangProxy;
      
      public function DanRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DanFangProxy") as DanFangProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.commit(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DANITEM","UPDATE_DANFANG","UPDATE_TASK","UPDATE_TASK_NAVIGATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_DANITEM":
               container.addChild(viewer);
               break;
            case "UPDATE_DANFANG":
            case "UPDATE_TASK":
            case "UPDATE_TASK_NAVIGATE":
               viewer.updateCurr();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

