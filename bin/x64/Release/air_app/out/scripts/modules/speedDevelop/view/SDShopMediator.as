package modules.speedDevelop.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SDShopMediator extends EventMediator
   {
      
      private var viewer:SDShopView = new SDShopView();
      
      private var proxy:SDProxy;
      
      private var isRequest:Boolean = true;
      
      public function SDShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SDProxy") as SDProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.visible = false;
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.buyLimit(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         Unify.goTopUp();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SD_SHOP","SD_CLOSE_VIEW","UPDATE_DISCOUNT","UPDATE_ITEM","UPDATE_RECHARGE","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SD_CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SD_SHOP":
               container.addChild(viewer);
               isRequest && proxy.getDiscountData(2);
               isRequest = false;
               break;
            case "UPDATE_DISCOUNT":
               viewer.setData(param1.getBody());
               viewer.visible = true;
               break;
            case "UPDATE_ITEM":
            case "UPDATE_RECHARGE":
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  viewer.updateItem();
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

