package modules.whiteDragonTask.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WDTTaskMediator extends EventMediator
   {
      
      private var viewer:WDTTaskView = new WDTTaskView();
      
      private var proxy:WDTProxy;
      
      public function WDTTaskMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WDTProxy") as WDTProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("id"))
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            proxy.openModule(_loc2_.open,_loc2_.param,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TASK","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TASK":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

