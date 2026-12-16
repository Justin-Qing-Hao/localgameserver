package modules.speedDevelop.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.speedDevelop.model.SDProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SDActiveMediator extends EventMediator
   {
      
      private var viewer:SDActiveView = new SDActiveView();
      
      private var proxy:SDProxy;
      
      public function SDActiveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SDProxy") as SDProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(Number(param1.data) > 0)
         {
            facade.sendNotification("GOTO_TABBAR",Number(param1.data));
         }
         else
         {
            _loc2_ = null;
            if(param1.dataType != "-1")
            {
               _loc2_ = param1.dataType;
            }
            proxy.openModule(String(param1.data),_loc2_,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SD_ACTIVE","SD_CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SD_CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SD_ACTIVE":
               container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

