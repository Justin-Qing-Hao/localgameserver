package modules.holidayWelfare.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.holidayWelfare.model.HWProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HW1Mediator extends EventMediator
   {
      
      private var viewer:HW1View = new HW1View();
      
      private var proxy:HWProxy;
      
      public function HW1Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("HWProxy") as HWProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HW1","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_HW1":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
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

