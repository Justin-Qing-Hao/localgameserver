package modules.freeMaze.view
{
   import flash.display.Sprite;
   import localfix.LocalFreeMazeUI;
   import modules.EventMediator;
   import modules.freeMaze.model.FMProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMHomeMediator extends EventMediator
   {
      
      private var viewer:FMHomeView = new FMHomeView();
      
      private var proxy:FMProxy;
      
      public function FMHomeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(LocalFreeMazeUI.homeButton(param1))
         {
            return;
         }
         switch(param1)
         {
            case "btn_close":
               facade.sendNotification("CLOSE_MODULE");
               break;
            case "btn_rank":
               facade.sendNotification("OPEN_RANK");
               break;
            case "btn_shop":
               facade.sendNotification("OPEN_SHOP");
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(param1.data == "unlock")
         {
            proxy.openPos({});
         }
         else
         {
            facade.sendNotification("OPEN_EDIT",param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HOME","UPDATE_HOME","UPDATE_RENAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_HOME":
               container.addChild(viewer);
               break;
            case "UPDATE_HOME":
               viewer.update();
               break;
            case "UPDATE_RENAME":
               viewer.updateName(param1.getBody());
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

