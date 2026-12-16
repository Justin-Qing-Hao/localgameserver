package modules.cardHouse.view
{
   import modules.shop.model.ShopProxy;
   import modules.shop.view.ShopItemMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CHShopMediator extends ShopItemMediator
   {
      
      public function CHShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
         viewer = new CHShopView();
         viewer.setModuleName(param3);
         viewer.renderComplete = renderComplete;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("event-down",onSendMessage);
         proxy = new ShopProxy();
         proxy.type = 8;
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.buy(param1.data);
         }
         else
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP","UPDATE_SHOP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SHOP":
               container.addChild(viewer);
               viewer.setData(proxy.data);
               viewer.setType(proxy.type);
               break;
            case "UPDATE_SHOP":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
         }
      }
   }
}

