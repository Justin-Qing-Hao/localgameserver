package modules.mayDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.mayDay.model.MayDayProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MayDayRewardMediator extends EventMediator
   {
      
      private var viewer:MayDayRewardView = new MayDayRewardView();
      
      private var proxy:MayDayProxy;
      
      public function MayDayRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MayDayProxy") as MayDayProxy;
         viewer.newAddEventListener("event-click",onSend);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         proxy.getReward1(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD_1","CLOSE_VIEW","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_REWARD_1":
               container.addChild(viewer);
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

