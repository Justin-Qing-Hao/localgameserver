package modules.whiteDragonTask.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WDTRewardMediator extends EventMediator
   {
      
      private var viewer:WDTRewardView = new WDTRewardView();
      
      private var proxy:WDTProxy;
      
      public function WDTRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WDTProxy") as WDTProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.commit(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         trace(param1);
         if(param1 == "btnGet")
         {
            proxy.sendNotification("GET_REWARD",viewer.tabLabel);
         }
         else if(param1 == "btnBuyWelfare")
         {
            proxy.sendNotification("BUY_WELFARE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_REWARD":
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

