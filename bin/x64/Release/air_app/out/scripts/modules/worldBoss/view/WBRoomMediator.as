package modules.worldBoss.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.utils.Unify;
   import modules.worldBoss.model.WBProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WBRoomMediator extends EventMediator
   {
      
      private var viewer:WBRoomView = new WBRoomView();
      
      private var proxy:WBProxy;
      
      private var data:Object;
      
      public function WBRoomMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WBProxy") as WBProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(Unify.hasCdTime("Mediator",2))
         {
            return;
         }
         data["roomId"] = param1.data.roomId;
         facade.sendNotification("CMD_FIGHT",data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               this.removeView();
               break;
            case "btnRefresh":
               data["type"] = 0;
               proxy.getRoomList(data,0);
               break;
            case "btnAutoEnter":
               facade.sendNotification("CMD_FIGHT",data);
         }
      }
      
      private function removeView() : void
      {
         data["type"] = -1;
         proxy.getRoomList(data,-1);
         viewer.cancelTime();
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WBROOM","UPDATE_ROOM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WBROOM":
               viewer.visible = false;
               container.addChild(viewer);
               viewer.startTime();
               data = param1.getBody();
               proxy.getRoomList(data,1);
               break;
            case "UPDATE_ROOM":
               viewer.selectData();
               viewer.createTime();
               viewer.visible = true;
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

