package modules.threeHit
{
   import localthreehit.ThreeHitBridge;
   import modules.BasicMediator;
   import modules.achieve.model.AchieveProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ThreeHitMediator extends BasicMediator
   {
      
      private var viewer:ThreeHitModule;
      
      private var rankView:ThreeHitRankView;
      
      private var proxy:AchieveProxy;
      
      private var rePlay:Boolean;
      
      public function ThreeHitMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ThreeHitModule;
         viewer.newAddEventListener("change",sendChange);
         viewer.newAddEventListener("over",sendOver);
         viewer.newAddEventListener("update",getReward);
         viewer.newAddEventListener("event-click",sendStart);
         proxy = new AchieveProxy();
         proxy.onePageNum = 9;
         rankView = new ThreeHitRankView();
         rankView.newAddEventListener("change",requestRank);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btnShop":
               if(!viewer.isPlay)
               {
                  proxy.openShop(44);
               }
               break;
            case "btnRank":
               if(!viewer.isPlay)
               {
                  viewer.addChild(rankView);
                  this.requestRank(new MoonEvent("",{"page":1}));
                  proxy.sendMessage("scene.activityHandler.getMyRankEliminate",myRankBack,{});
               }
         }
      }
      
      private function sendStart(param1:MoonEvent) : void
      {
         if(viewer.isPlay)
         {
            return;
         }
         var _loc2_:String = null;
         rePlay = false;
         if(param1.data.type == 1)
         {
            _loc2_ = Unify.tip(1215,viewer.helpVo.challengeTicket);
            rePlay = true;
         }
         proxy.checkAgainSendMessage("scene.activityHandler.startEliminate",startGame,ThreeHitBridge.start(this.rePlay),_loc2_);
      }
      
      protected function startGame(param1:Object) : void
      {
         ThreeHitBridge.startBack(this.proxy,this.viewer,param1);
      }
      
      protected function sendChange(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.activityHandler.useBallEliminate",initMove,ThreeHitBridge.request(param1.data));
      }
      
      protected function initMove(param1:Object) : void
      {
         ThreeHitBridge.moveBack(this.proxy,this.viewer,param1);
      }
      
      protected function sendOver(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.activityHandler.useBallEliminate",initMove,ThreeHitBridge.request({
            "oldPos":{},
            "newPos":{},
            "timeEnd":1
         }));
      }
      
      protected function getReward(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.activityHandler.getEliminateReward",getRewardBack,ThreeHitBridge.request(param1.data));
      }
      
      private function getRewardBack(param1:Object) : void
      {
         ThreeHitBridge.claimBack(this.proxy,this.viewer,param1);
      }
      
      protected function requestRank(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.activityHandler.getEliminateActRank",requestRankBack,param1.data);
      }
      
      private function requestRankBack(param1:Object) : void
      {
         proxy.getAllRankBack(param1);
      }
      
      private function myRankBack(param1:Object) : void
      {
         rankView.setMyRank(param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("RANK_UPDATE" === _loc2_)
         {
            rankView.setData(param1.getBody());
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("RANK_UPDATE");
         nameList.push("UPDATE_MY_RANK");
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

