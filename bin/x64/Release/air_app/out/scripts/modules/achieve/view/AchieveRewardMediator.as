package modules.achieve.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.achieve.model.AchieveProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveRewardMediator extends EventMediator
   {
      
      private var viewer:AchieveRewardView = new AchieveRewardView();
      
      private var proxy:AchieveProxy;
      
      public function AchieveRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("AchieveProxy") as AchieveProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         proxy.isShowItem = true;
         proxy.reward(_loc2_);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnGetReward")
         {
            facade.sendNotification("OPEN_GET_REWARD_MEDIATOR","reward");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD","UPDATE_REWARD","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_REWARD":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "UPDATE_REWARD":
               viewer.updateItem();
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

