package modules.jobRank.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.jobRank.model.JobRankProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JobNewRewardMediator extends EventMediator
   {
      
      protected var viewer:JobNewRewardView;
      
      protected var proxy:JobRankProxy;
      
      public function JobNewRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initViewer();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         this.initProxy();
      }
      
      protected function initViewer() : void
      {
         viewer = new JobNewRewardView();
      }
      
      protected function initProxy() : void
      {
         proxy = facade.retrieveProxy("JobRankProxy") as JobRankProxy;
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            proxy.getReward({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK_REWARD","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RANK_REWARD":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_REWARD":
               viewer.removeFromParent();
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

