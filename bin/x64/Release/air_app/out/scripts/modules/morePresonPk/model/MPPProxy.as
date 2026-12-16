package modules.morePresonPk.model
{
   import com.ywxgame.models.manager.MPPManager;
   import com.ywxgame.models.manager.UnionManager;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.proxys.RequestProxy;
   import org.puremvc.as3.interfaces.IMediator;
   
   public class MPPProxy extends RequestProxy
   {
      
      public static const NAME:String = "MPPProxy";
      
      private static var clearTime:Number = 0;
      
      public function MPPProxy(param1:String = null, param2:Object = null)
      {
         super("MPPProxy",param2);
      }
      
      private function getParam(param1:Object) : Object
      {
         param1["type"] = "pk2";
         param1["leagueId"] = UnionManager.getIns().myUnionId;
         param1["dungeonId"] = 50050;
         return param1;
      }
      
      public function getRoomList(param1:Object) : void
      {
         var _loc2_:IMediator = null;
         if(facade.hasProxy("MPPProxy"))
         {
            _loc2_ = facade.retrieveMediator("MMP_ROOM_MEDIATOR");
            if(_loc2_.getViewComponent().parent == null)
            {
               param1 = getParam(param1);
               sendMessage("room.waitingRoomHandler.getWaitingRoomList",getRoomListBack,param1);
            }
            clearTimeout(clearTime);
            clearTime = setTimeout(getRoomList,10000,{});
         }
      }
      
      private function getRoomListBack(param1:Object) : void
      {
         MPPManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_LIST");
      }
      
      public function createRoom(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.createWaitingRoom",createRoomBack,param1);
      }
      
      private function createRoomBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_ROOM",param1.room);
      }
      
      public function joinRoom(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.joinWaitingRoom",joinRoomBack,param1);
      }
      
      private function joinRoomBack(param1:Object) : void
      {
         if(param1.error)
         {
            alert(0,"密码错误");
         }
         else
         {
            facade.sendNotification("OPEN_ROOM",param1.room);
            changeStatus(getParam({
               "roomId":param1.room.roomId,
               "status":1
            }));
         }
      }
      
      public function changeStatus(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.changePlayerStatus",null,param1);
      }
      
      public function kickRoom(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.kickOutWaitingRoom",null,param1);
      }
      
      public function exit(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.exitWaitingRoom",exitBack,param1);
      }
      
      private function exitBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function start(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.prepareCreateOnlineCopy",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function changeSeat(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.changeSeat",changeSeatBack,param1);
      }
      
      private function changeSeatBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function autoAdd(param1:Object) : void
      {
         param1 = getParam(param1);
         sendMessage("room.waitingRoomHandler.getAutoJoinWaitingRoom",autoAddBack,param1);
      }
      
      private function autoAddBack(param1:Object) : void
      {
         var _loc2_:Object = param1.info;
         if(_loc2_)
         {
            this.joinRoom({"roomId":_loc2_.roomId});
         }
         else
         {
            this.alert(0,"没有找到合适的房间，请稍候再试。");
         }
      }
   }
}

