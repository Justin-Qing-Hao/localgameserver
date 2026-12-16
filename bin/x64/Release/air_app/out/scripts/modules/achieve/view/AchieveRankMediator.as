package modules.achieve.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.achieve.model.AchieveProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveRankMediator extends EventMediator
   {
      
      private var viewer:AchieveRankView = new AchieveRankView();
      
      private var proxy:AchieveProxy;
      
      public function AchieveRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("AchieveProxy") as AchieveProxy;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getAllRank(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK","CLOSE_VIEW","RANK_UPDATE","UPDATE_MY_RANK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_RANK":
               container.addChild(viewer);
               proxy.getMyRank({});
               proxy.getAllRank({
                  "type":"achieve",
                  "page":1
               });
               break;
            case "RANK_UPDATE":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_MY_RANK":
               viewer.setMyRank(param1.getBody());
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

