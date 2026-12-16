package modules.teamThree.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.teamThree.model.TeamThreeProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamRoomMediator extends EventMediator
   {
      
      private var viewer:TeamRoomView = new TeamRoomView();
      
      private var bagType:int;
      
      private var proxy:TeamThreeProxy;
      
      private var _loading:Boolean;
      
      public function TeamRoomMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("TeamThreeProxy") as TeamThreeProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            proxy.exitRoom({"roomId":viewer.roomId});
            removeView();
         }
         else if(param1 == "btn_ajsz")
         {
            facade.sendNotification("CMD_CREATE_MODULE",null,"keyboardSet");
         }
         else if(param1 == "btn_set")
         {
            facade.sendNotification("OPEN_TEAM_ROOM_SET",viewer.roomSetData);
         }
         else if(param1 == "btn_copy")
         {
            Unify.copyString(viewer.roomId);
         }
      }
      
      private function removeView() : void
      {
         viewer.removeFromParent();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc3_:Object = param1.data;
         _loc3_ = TeamThreeProxy.setParam(_loc3_);
         if(_loc3_.hasOwnProperty("status"))
         {
            _loc2_ = int(_loc3_.status);
            switch(_loc2_)
            {
               case 0:
                  proxy.start(_loc3_);
                  break;
               case 1:
                  proxy.playerStatus(_loc3_);
                  break;
               case 2:
                  _loc3_.status = 0;
                  proxy.playerStatus(_loc3_);
            }
         }
         else if(_loc3_.hasOwnProperty("clickType"))
         {
            _loc4_ = _loc3_.clickType;
            _loc3_["roomId"] = viewer.roomId;
            switch(_loc4_)
            {
               case "BTN_KICK":
                  proxy.kickRoom(_loc3_);
                  break;
               case "BTN_YAOQING":
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["onPingWaitingRoom","onPlayerJoinWaitingRoom","onPlayerLeaveWaitingRoom","onPlayerChangeStatus","onKickOutWaitingRoom","onPrepareCreateOnlineCopy","NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE","NF_EXIT_PREPARE_onBack","OPEN_TEAM_ROOM","NF_CODE_ERROR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         if(_loading)
         {
            return;
         }
         switch(param1.getName())
         {
            case "onPlayerJoinWaitingRoom":
               if(viewer.roomId == param1.getBody().roomId)
               {
                  if(viewer.parent)
                  {
                     viewer.setData(param1.getBody());
                  }
               }
               break;
            case "onPlayerLeaveWaitingRoom":
            case "onPlayerChangeStatus":
               if(viewer.roomId == param1.getBody().roomId)
               {
                  if(viewer.parent)
                  {
                     viewer.setData(param1.getBody());
                  }
               }
               break;
            case "OPEN_TEAM_ROOM":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               loopTime();
               break;
            case "onPingWaitingRoom":
               if(viewer.parent)
               {
                  viewer.updateWeb(param1.getBody());
               }
               break;
            case "onKickOutWaitingRoom":
               removeView();
               break;
            case "onPrepareCreateOnlineCopy":
               if(viewer.roomId == param1.getBody().roomId)
               {
                  if(viewer.data)
                  {
                     facade.sendNotification("CMD_LOAD_TEAM_BATTLE_ASSET",viewer.data);
                  }
                  _loading = true;
                  viewer.removeAllRole();
               }
               break;
            case "NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE":
               break;
            case "NF_CODE_ERROR":
               if(param1.getBody().route == "room.waitingRoomHandler.broadcastMessagePingTime")
               {
                  removeView();
               }
               break;
            case "NF_EXIT_PREPARE_onBack":
               proxy.exitRoom({"roomId":viewer.roomId});
               removeView();
         }
      }
      
      private function loopTime() : void
      {
         if(viewer && viewer.parent)
         {
            facade.sendNotification("CMD_PING_ROOM",{"roomId":viewer.roomId});
            setTimeout(loopTime,5000);
         }
      }
      
      public function getViewer() : TeamRoomView
      {
         return viewer;
      }
      
      override public function onRemove() : void
      {
         if(viewer.parent)
         {
            proxy.exitRoom({"roomId":viewer.roomId});
         }
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

