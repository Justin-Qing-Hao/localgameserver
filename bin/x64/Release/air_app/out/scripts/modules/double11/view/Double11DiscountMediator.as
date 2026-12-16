package modules.double11.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.double11.model.Double11Proxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Double11DiscountMediator extends EventMediator
   {
      
      private var viewer:Double11DiscountView = new Double11DiscountView();
      
      private var proxy:Double11Proxy;
      
      public function Double11DiscountMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as Double11Proxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.buyLimit(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DOUBLE_DISCOUNT","CLOSE_VIEW","UPDATE_DISCOUNT","UPDATE_ITEM"];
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
            case "OPEN_DOUBLE_DISCOUNT":
               container.addChild(viewer);
               proxy.getDiscountData(1);
               viewer.visible = false;
               break;
            case "UPDATE_DISCOUNT":
               viewer.setData(param1.getBody());
               viewer.visible = true;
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

