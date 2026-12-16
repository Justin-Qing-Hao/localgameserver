package modules.cyclicTrial
{
   import models.proxys.NewBattleHander;
   import modules.BasicMediator;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import modules.cyclicTrial.view.CyclicTrialRankMediator;
   import modules.cyclicTrial.view.CyclicTrialVoteMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CyclicTrialMediator extends BasicMediator
   {
      
      private var viewer:CyclicTrialModule;
      
      private var proxy:CyclicTrialProxy;
      
      public function CyclicTrialMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CyclicTrialModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CyclicTrialProxy("CyclicTrialProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new CyclicTrialRankMediator("MED_RANK",viewComponent,moduleName));
         facade.registerMediator(new CyclicTrialVoteMediator("MED_VOTE",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1.localData == "rank")
         {
            facade.sendNotification("OPEN_RANK");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnFight")
         {
            if(viewer.canFight)
            {
               this.viewer.addCover(1);
               NewBattleHander.getIns().create();
            }
         }
         else if(param1 == "btnRank")
         {
            facade.sendNotification("OPEN_RANK");
         }
         else if(param1 == "btnVote")
         {
            facade.sendNotification("OPEN_VOTE");
         }
         else if(param1 == "btnPlayCode")
         {
            Unify.copyString(viewer.playCode);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CyclicTrialProxy");
         facade.removeMediator("MED_RANK");
         facade.removeMediator("MED_VOTE");
      }
   }
}

