package modules.cardHouse.view
{
   import com.ywxgame.models.manager.RecordUserManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cardHouse.model.CardHouseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ReleaseMediator extends EventMediator
   {
      
      private var viewer:ReleaseView = new ReleaseView();
      
      private var proxy:CardHouseProxy;
      
      public function ReleaseMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CardHouseProxy") as CardHouseProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(param1.dataType == "reward")
         {
            proxy.getReward(param1.data);
         }
         else if(param1.dataType == "log")
         {
            proxy.getFightLogData(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RELEASE","CLOSE_VIEW","DATA_INIT_COMPLETE","UPDATE_LOG","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_RELEASE":
               container.addChild(viewer);
               requestData();
               break;
            case "DATA_INIT_COMPLETE":
               viewer.visible = true;
               viewer.setData();
               break;
            case "UPDATE_LOG":
               viewer.updateLog(param1.getBody());
               break;
            case "UPDATE_REWARD":
               viewer.updateReward();
         }
      }
      
      private function requestData() : void
      {
         viewer.visible = false;
         proxy.getReleaseData({"rid":RecordUserManager.getIns().currentRecordVo._id});
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

