package modules.shop.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.PlatformManager;
   import modules.EventMediator;
   import modules.shop.model.ShopProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopMysteryMediator extends EventMediator
   {
      
      private var viewer:ShopMysteryView = new ShopMysteryView();
      
      private var bagType:int;
      
      private var proxy:ShopProxy;
      
      public function ShopMysteryMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onBuyNum);
         viewer.btnRecharge.addEventListener("click",onClick);
         proxy = facade.retrieveProxy("ShopProxy") as ShopProxy;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         PlatformManager.getIns().goTopUp();
      }
      
      protected function onBuyNum(param1:MoonEvent) : void
      {
         proxy.buyMysteryNum();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.buyMysteryShop(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_MYSTERY","UPDATE_MYSTERY","UPDATE_SHOP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SHOP_MYSTERY":
               container.addChild(viewer);
               proxy.getMysteryShop();
               break;
            case "UPDATE_MYSTERY":
               viewer.setData(param1.getBody());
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
      
      override public function onRemove() : void
      {
         viewer.btnRecharge.removeEventListener("click",onClick);
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("change",onBuyNum);
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

