package modules.addFriend.model
{
   import models.proxys.RequestProxy;
   import modules.utils.time.TimeFactory;
   
   public class AddFriendProxy extends RequestProxy
   {
      
      public static const NAME:String = "AddFriendProxy";
      
      private var friendRequestData:Object;
      
      public function AddFriendProxy(param1:String = null, param2:Object = null)
      {
         super("AddFriendProxy",param2);
      }
      
      public function addFriend(param1:Object) : void
      {
         sendMessage("social.socialHandler.requestAddFriend",addFriendBack,param1);
      }
      
      private function addFriendBack(param1:Object) : void
      {
         trace(param1);
         alert(0,"申请成功");
      }
      
      public function getFriendRequest(param1:Object) : void
      {
         if(getTimerCountDown("getFriendRequest",countdown).time == countdown)
         {
            sendMessage("social.socialHandler.getAddFriendRequestInfo",getFriendRequestBack,param1);
         }
         else
         {
            getFriendRequestBack(friendRequestData);
         }
      }
      
      private function getFriendRequestBack(param1:Object) : void
      {
         friendRequestData = param1;
         facade.sendNotification("UPDATE_FRIEND_REQUEST",param1.rows);
      }
      
      public function doFriendRequest(param1:Object) : void
      {
         sendMessage("social.socialHandler.processAddFriendRequest",doFriendRequestBack,param1);
      }
      
      private function doFriendRequestBack(param1:Object) : void
      {
         trace(param1);
         if(param1.isAgree == 1)
         {
            alert(0,"添加好友成功");
         }
      }
      
      public function removeFriendRequest(param1:Object) : void
      {
         sendMessage("social.socialHandler.removeAllAddFriendRequest",null,param1);
      }
      
      override public function onRemove() : void
      {
         TimeFactory.getIns().removeTime("getFriendRequest");
      }
   }
}

