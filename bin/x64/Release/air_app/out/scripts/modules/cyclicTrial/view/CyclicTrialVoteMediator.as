package modules.cyclicTrial.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CyclicTrialVoteMediator extends EventMediator
   {
      
      private var viewer:CyclicTrialVoteView = new CyclicTrialVoteView();
      
      private var proxy:CyclicTrialProxy;
      
      public function CyclicTrialVoteMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CyclicTrialProxy") as CyclicTrialProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnSure")
         {
            if(viewer.param.voteList.length == 0)
            {
               viewer.alert(0,"未选择BOSS");
               return;
            }
            proxy.setVote(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_VOTE","UPDATE_VOTE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_VOTE":
               container.addChild(viewer);
               viewer.visible = false;
               proxy.getVote({});
               break;
            case "UPDATE_VOTE":
               viewer.visible = true;
               viewer.updateData(param1.getBody());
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

