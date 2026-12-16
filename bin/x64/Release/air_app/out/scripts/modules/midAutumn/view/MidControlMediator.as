package modules.midAutumn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.midAutumn.model.MidAutumnProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidControlMediator extends EventMediator
   {
      
      private var viewer:MidControlView = new MidControlView();
      
      private var proxy:MidAutumnProxy;
      
      public function MidControlMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as MidAutumnProxy;
         viewer.newAddEventListener("BOBING_STOP",onSendMessage);
         viewer.newAddEventListener("PLAY_MUSIC",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         if(param1.type == "BOBING_STOP")
         {
            facade.sendNotification("BOBING_STOP");
         }
         else if(param1.type == "PLAY_MUSIC")
         {
            facade.sendNotification("PLAY_MUSIC");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_CONTROL","BOBING_START"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MID_CONTROL":
               viewer.x = 600;
               viewer.y = 300;
               container.addChild(viewer);
               break;
            case "BOBING_START":
               viewer.start();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("BOBING_STOP",onSendMessage);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

