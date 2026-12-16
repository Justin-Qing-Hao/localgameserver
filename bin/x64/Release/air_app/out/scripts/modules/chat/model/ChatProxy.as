package modules.chat.model
{
   import com.ywxgame.models.manager.RecordUserManager;
   import models.GameData;
   import models.net.CopyHandlerURL;
   import models.net.SocketTeamProxy;
   import models.proxys.RequestProxy;
   import modules.chat.utils.RTF.RichTextField;
   
   public class ChatProxy extends RequestProxy
   {
      
      public static const NAME:String = "ChatProxy";
      
      public var team:Array = [];
      
      public var union:Array = [];
      
      public var all:Array = [];
      
      public var inputType:int = 2;
      
      public var outputType:int = 0;
      
      public function ChatProxy(param1:String = null, param2:Object = null)
      {
         super("ChatProxy",param2);
      }
      
      public function sendChatMessage(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:XML = null;
         var _loc2_:String = null;
         var _loc3_:RichTextField = param1 as RichTextField;
         if(_loc3_.numSprites > 0 || _loc3_.textLength > 0)
         {
            _loc4_ = _loc3_.textfield.text;
            _loc5_ = _loc3_.exportXML();
            _loc3_.clear();
            _loc2_ = _loc5_.toString();
            if(sendData.hasOwnProperty("type"))
            {
               param1 = sendData.send;
               param1.content = _loc2_;
               if(sendData.type != CopyHandlerURL.get_chat())
               {
                  sendMessage(sendData.type,null,param1);
               }
               else
               {
                  sendMessage2(sendData.type,null,param1);
               }
            }
            else
            {
               alert(0,"没在队伍中");
            }
            return;
         }
         alert(0,"请输入聊天内容");
      }
      
      public function sendMessage2(param1:String, param2:Function, param3:Object = null) : void
      {
         var _loc4_:SocketTeamProxy = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         if(_loc4_)
         {
            _loc4_.request(param1,param3,param2);
         }
         else
         {
            alert(0,"没在队伍中");
         }
      }
      
      public function setType(param1:int) : void
      {
         outputType = param1;
         setInputType(param1);
      }
      
      public function setInputType(param1:int) : void
      {
         if(param1 != 0)
         {
            inputType = param1;
         }
      }
      
      private function get sendData() : Object
      {
         var _loc1_:Object = null;
         var _loc2_:Object = {"send":{"name":RecordUserManager.getIns().useName}};
         if(inputType == 1)
         {
            if(GameData.playerIsInTown == false)
            {
               _loc2_.type = CopyHandlerURL.get_chat();
            }
            else
            {
               _loc1_ = facade.retrieveMediator("TEAM_ROOM");
               if(!_loc1_)
               {
                  _loc1_ = facade.retrieveMediator("TEAM_DOOR");
               }
               if(!_loc1_)
               {
                  _loc1_ = facade.retrieveMediator("TEAM_ROOM");
               }
               if(_loc1_ && _loc1_.getViewer().parent)
               {
                  _loc2_.type = "room.waitingRoomHandler.chat";
                  _loc2_.send.roomId = _loc1_.getViewer().roomId;
               }
            }
         }
         else if(inputType == 2)
         {
            _loc2_.type = "league.leagueHandler.chat";
         }
         return _loc2_;
      }
      
      public function removeData() : void
      {
         team.length = 0;
         union.length = 0;
         all.length = 0;
         facade.sendNotification("SHOW_MESSAGE_TOTAL");
      }
   }
}

