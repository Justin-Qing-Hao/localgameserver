package modules.mayDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.mayDay.model.MayDayProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MayDayReward2Mediator extends EventMediator
   {
      
      private var viewer:MayDayReward2View = new MayDayReward2View();
      
      private var proxy:MayDayProxy;
      
      public function MayDayReward2Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MayDayProxy") as MayDayProxy;
         viewer.newAddEventListener("event-click",onSend);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         proxy.getReward2({});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD_2","CLOSE_VIEW","UPDATE_RANK","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_REWARD_2":
               container.addChild(viewer);
               proxy.getRank({});
               break;
            case "UPDATE_RANK":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_REWARD":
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

