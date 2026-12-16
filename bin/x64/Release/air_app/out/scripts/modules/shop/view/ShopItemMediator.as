package modules.shop.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.shop.model.ShopProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopItemMediator extends EventMediator
   {
      
      protected var viewer:ShopItemView = new ShopItemView();
      
      protected var bagType:int;
      
      protected var proxy:ShopProxy;
      
      public function ShopItemMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("ShopProxy") as ShopProxy;
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_ITEM","UPDATE_SHOP","CLOSE_VIEW","UPDATE_INDEX"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SHOP_ITEM":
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
               break;
            case "UPDATE_INDEX":
               viewer.updateIndex(int(param1.getBody()));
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

