package modules.giftBag.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.giftBag.model.GiftBagProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SpringGiftMediator extends EventMediator
   {
      
      private var viewer:SpringGiftView = new SpringGiftView();
      
      private var proxy:GiftBagProxy;
      
      public function SpringGiftMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GiftBagProxy") as GiftBagProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               facade.sendNotification("CLOSE_MODULE");
               break;
            case "btnGet":
               proxy.getReward({"activeId":GiftBagProxy.springGiftId});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["springGift","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "springGift":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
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

