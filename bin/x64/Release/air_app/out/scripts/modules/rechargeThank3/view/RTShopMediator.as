package modules.rechargeThank3.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTShopMediator extends EventMediator
   {
      
      private var viewer:RTShopView = new RTShopView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RechargeThankProxy") as RechargeThankProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP","CLOSE_VIEW","UPDATE_SHOP","UPDATE_BAOQUAN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SHOP":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_SHOP":
            case "UPDATE_BAOQUAN":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

