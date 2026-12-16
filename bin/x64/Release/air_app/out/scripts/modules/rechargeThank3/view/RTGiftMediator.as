package modules.rechargeThank3.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTGiftMediator extends EventMediator
   {
      
      private var viewer:RTGiftView = new RTGiftView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTGiftMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RechargeThankProxy") as RechargeThankProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getConsumeGift(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_mall")
         {
            proxy.openModule("mall");
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btn_recharge")
         {
            Unify.goTopUp();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GIFT","CLOSE_VIEW","CMD_GIVE_ITEM","UPDATE_RECHARGE","UPDATE_ITEM","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_GIFT":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
            case "UPDATE_RECHARGE":
            case "CMD_GIVE_ITEM":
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

