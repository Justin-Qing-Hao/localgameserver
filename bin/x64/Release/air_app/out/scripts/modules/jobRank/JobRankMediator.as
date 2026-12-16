package modules.jobRank
{
   import modules.BasicMediator;
   import modules.jobRank.model.JobRankProxy;
   import modules.jobRank.view.JobNewPlayMediator;
   import modules.jobRank.view.JobNewRewardMediator;
   import modules.jobRank.view.JobRankListMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JobRankMediator extends BasicMediator
   {
      
      private var viewer:JobRankModule;
      
      public function JobRankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as JobRankModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_TABBAR",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new JobRankProxy("JobRankProxy"));
         facade.registerMediator(new JobRankListMediator("RANK_LIST_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new JobNewPlayMediator("RANK_NEWPLAYER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new JobNewRewardMediator("RANK_REWARD_MEDIATOR",viewComponent,moduleName));
         setTwoHead();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MY");
         nameList.push("UPDATE_ROLE_HEAD");
         nameList.push("RANK_UPDATE");
         nameList.push("UPDATE_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "UPDATE_MY":
               viewer.updateMyInfo(_loc2_);
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateRole();
               break;
            case "RANK_UPDATE":
               if(_loc2_.page == 1)
               {
                  viewer.updateRank();
               }
               break;
            case "UPDATE_REWARD":
               viewer.updateRed();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnNewPlayer")
         {
            facade.sendNotification("OPEN_RANK_NEWPLAYER");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("JobRankProxy");
         facade.removeMediator("RANK_LIST_MEDIATOR");
         facade.removeMediator("RANK_NEWPLAYER_MEDIATOR");
         facade.removeMediator("RANK_REWARD_MEDIATOR");
      }
   }
}

