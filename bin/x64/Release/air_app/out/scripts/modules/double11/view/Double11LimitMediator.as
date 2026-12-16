package modules.double11.view
{
   import flash.display.Sprite;
   import modules.double11.model.Double11Proxy;
   import modules.shop.view.ShopItemMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Double11LimitMediator extends ShopItemMediator
   {
      
      private var viewer:Double11LimitView;
      
      public function Double11LimitMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         viewer = new Double11LimitView();
         viewer.setModuleName(param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("event-up",onGetReward);
         proxy = facade.retrieveProxy("MidAutumnProxy") as Double11Proxy;
         proxy.type = 3;
      }
      
      private function onGetReward(param1:MoonEvent) : void
      {
         Double11Proxy(proxy).getReward();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DOUBLE_LIMIT","UPDATE_ITEM","CLOSE_VIEW","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
               break;
            case "OPEN_DOUBLE_LIMIT":
               container.addChild(viewer);
               viewer.setData(proxy.data);
               break;
            case "UPDATE_REWARD":
               viewer.updateReward();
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

