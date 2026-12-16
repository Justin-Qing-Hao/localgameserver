package modules.addFriend.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.addFriend.model.AddFriendProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FriendRequestMediator extends EventMediator
   {
      
      private var viewer:FriendRequestView = new FriendRequestView();
      
      private var proxy:AddFriendProxy;
      
      public function FriendRequestMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("AddFriendProxy") as AddFriendProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.doFriendRequest(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnAll")
         {
            proxy.removeFriendRequest({});
            viewer.setData([]);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FRIEND_REQUEST","CLOSE_VIEW","UPDATE_FRIEND_REQUEST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_FRIEND_REQUEST":
               container.addChild(viewer);
               proxy.getFriendRequest({});
               break;
            case "UPDATE_FRIEND_REQUEST":
               viewer.setData(param1.getBody());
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

