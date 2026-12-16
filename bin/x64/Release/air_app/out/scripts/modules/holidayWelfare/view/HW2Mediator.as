package modules.holidayWelfare.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.holidayWelfare.model.HWProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HW2Mediator extends EventMediator
   {
      
      private var viewer:HW2View = new HW2View();
      
      private var proxy:HWProxy;
      
      public function HW2Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("HWProxy") as HWProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("id"))
         {
            proxy.isShowItem = true;
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            proxy.openModule(_loc2_.open,_loc2_.param,true);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnGetReward")
         {
            facade.sendNotification("GET_REWARD",2);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HW2","CLOSE_VIEW","UPDATE_TASK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_HW2":
               container.addChild(viewer);
               break;
            case "UPDATE_TASK":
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

