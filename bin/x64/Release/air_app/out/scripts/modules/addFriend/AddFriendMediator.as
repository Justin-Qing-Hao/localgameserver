package modules.addFriend
{
   import com.ywxgame.models.manager.SocialManager;
   import modules.BasicMediator;
   import modules.addFriend.model.AddFriendProxy;
   import modules.addFriend.view.FriendAddMediator;
   import modules.addFriend.view.FriendRequestMediator;
   import org.moon.event.MoonEvent;
   
   public class AddFriendMediator extends BasicMediator
   {
      
      private var viewer:AddFriendModule;
      
      public function AddFriendMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as AddFriendModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 1)
         {
            facade.sendNotification("OPEN_FRIEND_REQUEST");
            SocialManager.getIns().hasNewFriendRequest = false;
            facade.sendNotification("UPDATE_SOCIAL");
         }
         else
         {
            facade.sendNotification("OPEN_FRIEND_ADD");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new AddFriendProxy());
         facade.registerMediator(new FriendAddMediator("FRIEND_ADD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FriendRequestMediator("FRIEND_REQUEST_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("FRIEND_ADD_MEDIATOR");
         facade.removeMediator("FRIEND_REQUEST_MEDIATOR");
         facade.removeProxy("AddFriendProxy");
      }
   }
}

