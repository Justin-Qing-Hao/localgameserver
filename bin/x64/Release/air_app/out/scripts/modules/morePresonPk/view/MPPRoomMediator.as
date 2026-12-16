package modules.morePresonPk.view
{
   import com.ywxgame.models.manager.MPPManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.morePresonPk.model.MPPProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MPPRoomMediator extends EventMediator
   {
      
      private var viewer:MPPRoomView = new MPPRoomView();
      
      private var proxy:MPPProxy;
      
      public function MPPRoomMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MPPProxy") as MPPProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["roomId"] = viewer.roomId;
         switch(param1.dataType)
         {
            case "CHANGE_SEAT":
               proxy.changeSeat(param1.data);
               break;
            case "CHANGE_STATUS":
               proxy.changeStatus(_loc2_);
               break;
            case "KICK_PLAYER":
               proxy.kickRoom(_loc2_);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = {"roomId":viewer.roomId};
         if(param1 == "btn_close")
         {
            proxy.exit(_loc2_);
            viewer.removeFromParent();
         }
         else if(param1 == "btnStart")
         {
            proxy.start(_loc2_);
         }
         else if(param1 == "btnPassword")
         {
            _loc2_["type"] = 1;
            facade.sendNotification("CMD_PASSWORD_VIEW",_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ROOM","CMD_PASSWORD_VIEW_CALLBACK","onPlayerJoinWaitingRoom","onPlayerLeaveWaitingRoom","onKickOutWaitingRoom","onPlayerChangeSeat","onPlayerChangeStatus"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_ROOM":
               container.addChild(viewer);
               viewer.setData(_loc2_);
               break;
            case "onPlayerJoinWaitingRoom":
            case "onPlayerLeaveWaitingRoom":
            case "onPlayerChangeStatus":
               if(viewer.parent)
               {
                  viewer.setData(_loc2_);
               }
               break;
            case "onKickOutWaitingRoom":
               viewer.alert(0,"你已经被房主踢出房间");
               viewer.removeFromParent();
               break;
            case "onPlayerChangeSeat":
               _loc3_ = MPPManager.getIns().getRoom(_loc2_.roomId);
               if(viewer.parent && _loc3_)
               {
                  _loc3_.seating = _loc2_.seating;
                  viewer.setData(_loc3_);
               }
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

