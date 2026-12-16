package modules.freeMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.freeMaze.model.FMProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMShopMediator extends EventMediator
   {
      
      private var viewer:FMShopView = new FMShopView();
      
      private var proxy:FMProxy;
      
      public function FMShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_buy":
               proxy.buys(viewer.type);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP","update shop"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SHOP":
               container.addChild(viewer);
               viewer.updateMoney();
               break;
            case "update shop":
               viewer.update();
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

