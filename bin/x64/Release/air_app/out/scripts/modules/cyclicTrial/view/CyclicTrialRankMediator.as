package modules.cyclicTrial.view
{
   import flash.display.Sprite;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import modules.jobRank.view.JobRankListMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CyclicTrialRankMediator extends JobRankListMediator
   {
      
      public function CyclicTrialRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function initViewer() : void
      {
         viewer = new CyclicTrialRankView();
      }
      
      override protected function initProxy() : void
      {
         proxy = facade.retrieveProxy("CyclicTrialProxy") as CyclicTrialProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnFind")
         {
            CyclicTrialRankView(viewer).changeJob();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_TABBAR","RANK_UPDATE","OPEN_RANK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_RANK" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

