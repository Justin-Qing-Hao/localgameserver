package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class SocialManager extends Singleton
   {
      
      public var hasNewFriendRequest:Boolean;
      
      public var matchTown:String = "";
      
      private var _showSocialBtn:Boolean;
      
      private var _showPlayer:Boolean;
      
      private var _showChat:Boolean;
      
      public function SocialManager()
      {
         super();
      }
      
      public static function getIns() : SocialManager
      {
         return Singleton.getIns(SocialManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("showPlayer"))
         {
            _showSocialBtn = param1.showSocialBtn;
            _showPlayer = param1.showPlayer;
            _showChat = param1.showChat;
         }
      }
      
      public function get showChat() : Boolean
      {
         return _showChat;
      }
      
      public function get showPlayer() : Boolean
      {
         return _showPlayer;
      }
      
      public function get showSocialBtn() : Boolean
      {
         return _showSocialBtn;
      }
   }
}

