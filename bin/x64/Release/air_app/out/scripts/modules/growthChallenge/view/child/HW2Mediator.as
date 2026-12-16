package modules.growthChallenge.view.child
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.holidayWelfare.model.HWProxy;
   import modules.utils.Unify;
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
            if(_loc2_.open == "teamThree")
            {
               if(!Unify.isPassLevel(48))
               {
                  proxy.alert(1250);
                  return;
               }
            }
            proxy.openModule(_loc2_.open,_loc2_.param,true);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnGetReward")
         {
            facade.sendNotification("GET_REWARD",2,viewer.getModuleName());
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HW2","close_gc_view_task","UPDATE_TASK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "close_gc_view_task":
               viewer.removeFromParent();
               break;
            case "OPEN_HW2":
               container.addChild(viewer);
               break;
            case "UPDATE_TASK":
               if(viewer.parent && viewer.parent.parent)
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

