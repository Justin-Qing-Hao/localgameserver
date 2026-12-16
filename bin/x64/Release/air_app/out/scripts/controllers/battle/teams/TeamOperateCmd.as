package controllers.battle.teams
{
   import com.wdcgame.utils.SimpleTextLog;
   import models.managers.TeamModelManager;
   import models.managers.UserModelManager;
   import models.net.SocketTeamProxy;
   import models.vo.RequestVO;
   import models.vo.TeamVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamOperateCmd extends SimpleCommand
   {
      
      public static const onPlayerJoinWaitingRoom:String = "onPlayerJoinWaitingRoom";
      
      public static const onPlayerLeaveWaitingRoom:String = "onPlayerLeaveWaitingRoom";
      
      public static const onPrepareCreateOnlineCopy:String = "onPrepareCreateOnlineCopy";
      
      public static const onLoadingProgress:String = "onLoadingProgress";
      
      public static const onPlayerChangeSeat:String = "onPlayerChangeSeat";
      
      public static const onMasterRoom:String = "onMasterRoom";
      
      public static const onTeamCopyDrop:String = "onTeamCopyDrop";
      
      public static const onCreateOnlineCopy:String = "onCreateOnlineCopy";
      
      public static const onCreateOnlineCopyError:String = "onCreateOnlineCopyError";
      
      public static const onPlayerKickOutWaitingRoom:String = "onKickOutWaitingRoom";
      
      public static const onPingWaitingRoom:String = "onPingWaitingRoom";
      
      public static const onPlayerChangeStatus:String = "onPlayerChangeStatus";
      
      public static const LIST:int = 0;
      
      public static const CREATE:int = 1;
      
      public static const JOIN:int = 2;
      
      public static const EXIT:int = 3;
      
      public static const ENTER_BATTLE:int = 4;
      
      public static const GET_SERVRE_TIME:int = 5;
      
      public static const KICK:int = 6;
      
      public static const PING:int = 10;
      
      public static const broadcastMessagePingTime:int = 11;
      
      public static const NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE:String = "NF_ALL_PLAYER_ASSET_PREPARE_COMPLETE";
      
      public static const NF_EXIT_PREPARE_onBack:String = "NF_EXIT_PREPARE_onBack";
      
      private var requ:RequestVO;
      
      private var op:int;
      
      private var callBack:Function;
      
      public function TeamOperateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         op = param1.getBody().op;
         callBack = param1.getBody().back;
         var _loc2_:Object = null;
         switch(op)
         {
            case 0:
               _loc3_ = "room.waitingRoomHandler.getWaitingRoomList";
               break;
            case 1:
               _loc3_ = "room.waitingRoomHandler.createWaitingRoom";
               _loc2_ = {};
               _loc2_.dungeonId = param1.getBody().dungeonId;
               break;
            case 2:
               _loc2_ = {};
               _loc2_.roomId = param1.getBody().roomId;
               _loc3_ = "room.waitingRoomHandler.joinWaitingRoom";
               break;
            case 3:
               _loc2_ = {};
               _loc2_.roomId = param1.getBody().roomId;
               _loc3_ = "room.waitingRoomHandler.exitWaitingRoom";
               break;
            case 4:
               _loc2_ = {};
               _loc2_.roomId = param1.getBody().roomId;
               _loc2_.dungeonId = param1.getBody().dungeonId;
               _loc3_ = "room.waitingRoomHandler.createOnlineCopy";
               _loc4_ = int(param1.getBody().dungeonId);
               break;
            case 6:
               _loc2_ = {};
               _loc2_.roomId = param1.getBody().roomId;
               _loc2_.targetPlayerId = param1.getBody().targetPlayerId;
               _loc3_ = "room.waitingRoomHandler.kickOutWaitingRoom";
               break;
            case 10:
               _loc2_ = {};
               _loc2_.localTime = new Date().time;
               _loc2_.code = 200;
               _loc2_.roomId = param1.getBody().roomId;
               _loc3_ = "scene.copyHandler.ping";
               break;
            case 11:
               _loc2_ = param1.getBody().param;
               _loc3_ = "scene.copyHandler.broadcastMessagePingTime";
               break;
            case 5:
               _loc3_ = "copy.copyHandler.getServerTime";
               _loc2_ = {};
               _loc2_.callBack = callBack;
               requ = new RequestVO(_loc3_,_loc2_);
               requ.callBackFunc = callBack;
               getProxy().request(requ.route,requ.param,handReceiveOnRequest);
               return;
         }
         requ = new RequestVO(_loc3_,_loc2_,onCallBack);
         facade.sendNotification("cmdRequestServer",requ);
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         var _loc3_:String = "";
         for(var _loc2_:String in param1)
         {
            _loc3_ += _loc2_ + "-" + param1[_loc2_];
         }
         if(param1.code != 200)
         {
            SimpleTextLog.getIns().log(param1.error);
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         else if(op == 5)
         {
         }
      }
      
      private function getProxy() : SocketTeamProxy
      {
         return facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
      }
      
      private function onCallBack(param1:Object) : void
      {
         var _loc4_:TeamVO = null;
         var _loc2_:TeamVO = null;
         var _loc3_:Object = null;
         if(param1.error)
         {
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         if(param1.code == 200)
         {
            if(op == 0)
            {
               TeamModelManager.getIns().initTeamList(param1.list);
            }
            else if(op == 1)
            {
               if(param1.room.dungeonId == 0)
               {
                  param1.room.dungeonId = 1;
               }
               _loc4_ = TeamModelManager.getIns().addTeam(param1.room);
               facade.sendNotification("cmdCreateTeamOk",{"team":_loc4_});
            }
            else if(op == 2)
            {
               if(param1.room.dungeonId == 0)
               {
                  param1.room.dungeonId = 8001;
               }
               _loc2_ = TeamModelManager.getIns().onJoin(param1.room);
               facade.sendNotification("cmdCreateTeamOk",{"team":_loc2_});
            }
            else if(op == 4)
            {
               trace("进入");
            }
            else if(op != 5)
            {
               if(op != 6)
               {
                  if(op == 10)
                  {
                     _loc3_ = {};
                     _loc3_.time = new Date().time - param1.localTime;
                     _loc3_.roomId = param1.roomId;
                     _loc3_.playerId = UserModelManager.getIns().playerUserVo1.userId;
                     _loc3_.code = 200;
                     sendNotification("cmdTeamOperate",{
                        "op":11,
                        "param":_loc3_
                     });
                  }
               }
            }
            if(callBack != null)
            {
               callBack.call();
            }
         }
      }
   }
}

