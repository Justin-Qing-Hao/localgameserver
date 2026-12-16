package modules.growth.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.growth.model.GrowthProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GrowthGetRewardMediator extends EventMediator
   {
      
      private var viewer:GrowthGetRewardView = new GrowthGetRewardView();
      
      private var proxy:GrowthProxy;
      
      public function GrowthGetRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("RefineProxy") as GrowthProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         proxy.isShowItem = false;
         if(_loc2_.type == 1)
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            proxy.getReward(_loc2_);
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
               viewer.start();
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

