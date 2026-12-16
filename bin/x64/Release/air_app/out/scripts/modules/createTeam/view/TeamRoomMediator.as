package modules.createTeam.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.vo.RequestVO;
   import modules.EventMediator;
   import modules.createTeam.model.CreateTeamProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamRoomMediator extends EventMediator
   {
      
      private var viewer:TeamRoomView = new TeamRoomView();
      
      private var bagType:int;
      
      private var proxy:CreateTeamProxy;
      
      private var _loading:Boolean;
      
      public function TeamRoomMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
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
      }
      
      private function removeView() : void
      {
         viewer.removeFromParent();
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("OPEN_TEAM_DOOR");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc6_:RequestVO = null;
         var _loc2_:Object = null;
         var _loc5_:String = null;
         var _loc4_:Object = param1.data;
         if(_loc4_.hasOwnProperty("status"))
         {
            _loc3_ = int(_loc4_.status);
            switch(_loc3_)
            {
               case 0:
                  if(viewer.data.players.length > 1)
                  {
                     _loc6_ = new RequestVO("room.waitingRoomHandler.prepareCreateOnlineCopy",{"roomId":viewer.roomId});
                     facade.sendNotification("cmdRequestServer",_loc6_);
                     return;
                  }
                  if(viewer.difficult == 2)
                  {
                     _loc2_ = {
                        "roomId":viewer.roomId,
                        "dungeonId":viewer.dungeonId
                     };
                     proxy.start(_loc2_,viewer.data);
                     removeView();
                     break;
                  }
                  viewer.alert(732);
                  return;
               case 1:
                  proxy.playerStatus(_loc4_);
                  break;
               case 2:
                  _loc4_.status = 0;
                  proxy.playerStatus(_loc4_);
            }
         }
         else if(_loc4_.hasOwnProperty("type"))
         {
            _loc5_ = _loc4_.type;
            _loc4_.roomId = viewer.roomId;
            switch(_loc5_)
            {
               case "BTN_KICK":
                  proxy.kickRoom(_loc4_);
                  break;
               case "BTN_YAOQING":
                  facade.sendNotification("CMD_CREATE_MODULE",viewer.dungeonId,"social");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["onPingWaitingRoom","onPlayerJoinWaitingRoom","onPlayerLeaveWaitingRoom","onPlayerChangeStatus","onKickOutWaitingRoom","onPrepareCreateOnlineCopy","NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE","NF_EXIT_PREPARE_onBack","OPEN_TEAM_ROOM","NF_CODE_ERROR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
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
                     _loading = true;
                     viewer.removeRole();
                  }
               }
               break;
            case "NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE":
               _loc2_ = {
                  "roomId":viewer.roomId,
                  "dungeonId":viewer.dungeonId
               };
               proxy.start(_loc2_,viewer.data);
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

