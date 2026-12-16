package modules.rechargeThank.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTLogRecMediator extends EventMediator
   {
      
      private var viewer:RTLogRecView = new RTLogRecView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTLogRecMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RechargeThankProxy") as RechargeThankProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.everyDayReward({});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LOG_REW","CLOSE_VIEW","CMD_GIVE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_LOG_REW":
               container.addChild(viewer);
               break;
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

