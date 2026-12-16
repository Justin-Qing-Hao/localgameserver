package modules.addFriend.view
{
   import flash.display.Sprite;
   import models.GameData;
   import modules.EventMediator;
   import modules.addFriend.model.AddFriendProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FriendAddMediator extends EventMediator
   {
      
      private var viewer:FriendAddView = new FriendAddView();
      
      private var proxy:AddFriendProxy;
      
      public function FriendAddMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("AddFriendProxy") as AddFriendProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btnAdd":
               if(viewer.hadUid)
               {
                  proxy.addFriend({"targetId":viewer.friendUid});
                  viewer.updateTime();
               }
               break;
            case "btnCopy":
               Unify.copyString(String(GameData.uid));
               break;
            case "btnGoWeb":
               Unify.openWebByUrl("http://my.4399.com/forums/mtag-83193");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FRIEND_ADD","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_FRIEND_ADD":
               container.addChild(viewer);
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

