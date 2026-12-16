package modules.pvp2Match.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2RoomCreateMediator extends EventMediator
   {
      
      private var viewer:Pvp2RoomCreateView = new Pvp2RoomCreateView();
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2RoomCreateMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = {"roomId":viewer.roomId};
         if(param1 == "btn_close")
         {
            proxy.exitRoom(_loc2_);
         }
         else if(param1 == "btnCopy")
         {
            Unify.copyString(viewer.roomId);
         }
         else if(param1 == "btnPassword")
         {
            _loc2_["type"] = 1;
            facade.sendNotification("CMD_PASSWORD_VIEW",_loc2_);
         }
         else if(param1 == "btnStart")
         {
            if(viewer.roomReady)
            {
               proxy.teamStart(_loc2_);
            }
            else
            {
               viewer.alert(0,"人数不足");
            }
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["roomId"] = viewer.roomId;
         switch(param1.dataType)
         {
            case "CHANGE_STATUS":
               proxy.changeStatus(_loc2_);
               break;
            case "KICK_PLAYER":
               proxy.kickRoom(_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_ROOM_CREATE","UPDATE_ROOM_CREATE","ADD_ROOM","onPlayerJoinWaitingRoom","onPlayerLeaveWaitingRoom","onKickOutWaitingRoom","onPlayerChangeSeat","onPlayerChangeStatus","room.waitingRoomHandler.exitWaitingRoom"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_PVP_ROOM_CREATE":
               container.addChild(viewer);
               viewer.visible = false;
               proxy.createRoom({});
               break;
            case "UPDATE_ROOM_CREATE":
               viewer.visible = true;
               viewer.update(_loc2_);
               break;
            case "onPlayerJoinWaitingRoom":
            case "onPlayerChangeStatus":
               if(_loc2_.type != "pk2Room")
               {
                  container.addChild(viewer);
                  viewer.visible = true;
                  viewer.update(_loc2_);
               }
               break;
            case "onPlayerLeaveWaitingRoom":
               if(viewer.parent)
               {
                  viewer.update(_loc2_);
               }
               break;
            case "onPingWaitingRoom":
               if(!viewer.parent)
               {
               }
               break;
            case "onKickOutWaitingRoom":
            case "room.waitingRoomHandler.exitWaitingRoom":
            case "ADD_ROOM":
               removeView();
         }
      }
      
      protected function removeView() : void
      {
         viewer.removeFromParent();
         facade.sendNotification("CLOSE_PERSON_SHOW");
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
      }
   }
}

