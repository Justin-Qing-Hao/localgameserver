package modules.achieve.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.achieve.model.AchieveProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveGetRewardMediator extends EventMediator
   {
      
      private var viewer:AchieveGetRewardView = new AchieveGetRewardView();
      
      private var proxy:AchieveProxy;
      
      public function AchieveGetRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("AchieveProxy") as AchieveProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         proxy.isShowItem = false;
         if(_loc2_.type == 1)
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else if(_loc2_.type == 2)
         {
            proxy.reward(_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GET_REWARD_MEDIATOR","GET_REWARD_SHOW_ALL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_GET_REWARD_MEDIATOR":
               container.addChild(viewer);
               viewer.start(param1.getBody());
               break;
            case "GET_REWARD_SHOW_ALL":
               viewer.getRewardBack(param1.getBody());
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

