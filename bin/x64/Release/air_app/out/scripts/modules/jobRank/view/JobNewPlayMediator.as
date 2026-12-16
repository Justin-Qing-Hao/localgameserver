package modules.jobRank.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.jobRank.model.JobRankProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JobNewPlayMediator extends EventMediator
   {
      
      protected var viewer:JobNewPlayView;
      
      protected var proxy:JobRankProxy;
      
      protected var newInfo:Object;
      
      protected var newRankId:int;
      
      public function JobNewPlayMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initViewer();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onSendMessage);
         this.initProxy();
      }
      
      protected function initViewer() : void
      {
         viewer = new JobNewPlayView();
      }
      
      protected function initProxy() : void
      {
         proxy = facade.retrieveProxy("JobRankProxy") as JobRankProxy;
         proxy.sendMessage("scene.rankHandler.getMyRankNew",getMyNewPlayer,{});
      }
      
      protected function getMyNewPlayer(param1:Object) : void
      {
         JobRankProxy.setNewRank(param1.p1.rank);
         newInfo = param1;
         viewer.newInfo = newInfo;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnReward")
         {
            facade.sendNotification("OPEN_RANK_REWARD",newInfo);
         }
         else if(param1 == "btnFind")
         {
            viewer.findData();
         }
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_.newRankId = viewer.currPage;
         proxy.getRank(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK_NEWPLAYER","UPDATE_RANK_NEWPLAYER","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "OPEN_RANK_NEWPLAYER":
               container.addChild(viewer);
               viewer.setTypePage({"page":1});
               break;
            case "UPDATE_RANK_NEWPLAYER":
               _loc2_ = param1.getBody();
               if(viewer.parent)
               {
                  newRankId = _loc2_.newRankId;
                  viewer.setData(_loc2_);
               }
               break;
            case "UPDATE_REWARD":
               viewer.updateRed();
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

