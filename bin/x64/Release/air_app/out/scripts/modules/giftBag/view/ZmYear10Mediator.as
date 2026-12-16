package modules.giftBag.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.giftBag.model.GiftBagProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ZmYear10Mediator extends EventMediator
   {
      
      private var viewer:ZmYear10View = new ZmYear10View();
      
      private var proxy:GiftBagProxy;
      
      public function ZmYear10Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
         proxy = facade.retrieveProxy("GiftBagProxy") as GiftBagProxy;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buyShop(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["zmYear10","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "zmYear10":
               container.addChild(viewer);
               break;
            case "UPDATE_MONEY":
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

