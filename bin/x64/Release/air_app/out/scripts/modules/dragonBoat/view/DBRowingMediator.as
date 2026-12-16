package modules.dragonBoat.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.dragonBoat.model.DragonBoatProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DBRowingMediator extends EventMediator
   {
      
      private var viewer:DBRowingView = new DBRowingView();
      
      private var proxy:DragonBoatProxy;
      
      public function DBRowingMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DragonBoatProxy") as DragonBoatProxy;
         viewer.newAddEventListener("complete",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.over({"distance":param1.data});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DB_ROWING","scene.activityHandler.endDragonBoat"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_DB_ROWING":
               container.stage.addChild(viewer);
               setTimeout(viewer.start,100);
               break;
            case "scene.activityHandler.endDragonBoat":
               viewer.createEnd();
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

