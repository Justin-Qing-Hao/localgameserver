package modules.double11Dog.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.double11Dog.model.D11DProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class D11DShopMediator extends EventMediator
   {
      
      private var viewer:D11DShopView = new D11DShopView();
      
      private var proxy:D11DProxy;
      
      public function D11DShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("D11DProxy") as D11DProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         Unify.goTopUp();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_RULE","CLOSE_VIEW","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MID_RULE":
               container.addChild(viewer);
               break;
            case "UPDATE_MONEY":
               viewer.updateMoney();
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

