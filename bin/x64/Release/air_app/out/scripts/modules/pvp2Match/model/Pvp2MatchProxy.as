package modules.pvp2Match.model
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.PvpMatchManager;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.Pvp2GradeVo;
   import modules.pvp2Match.utils.Pvp2MatchConst;
   import modules.utils.Unify;
   
   public class Pvp2MatchProxy extends RequestProxy
   {
      
      public static const NAME:String = "Pvp2MathProxy";
      
      public static const TIME_ROOM_LIST:String = "TIME_ROOM_LIST";
      
      public static var blacklist:Number = 0;
      
      public var moduleName:String;
      
      private var roomListData:Object;
      
      private var pvp2GradeVo:Pvp2GradeVo;
      
      public function Pvp2MatchProxy(param1:String = null, param2:Object = null)
      {
         super("Pvp2MathProxy",param2);
         pvp2GradeVo = Unify.vo(1,"Pvp2Grade");
      }
      
      public function get isCanEnter() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:int = Unify.getOpenTimeId(CommonConfig.openTimePvp2);
         var _loc3_:Boolean = DateModelManager.getIns().isOpenTime(_loc1_);
         if(_loc3_)
         {
            _loc2_ = FightPowerManager.getIns().p1CurrentFight >= pvp2GradeVo.pvpPower;
            if(!_loc2_)
            {
               alert(843);
            }
            return _loc2_;
         }
         return false;
      }
      
      public function get isCanEnterFree() : Boolean
      {
         var _loc1_:Boolean = FightPowerManager.getIns().p1CurrentFight >= pvp2GradeVo.pvpPower;
         if(!_loc1_)
         {
            alert(843);
         }
         return _loc1_;
      }
      
      public function sigleStart(param1:Object) : void
      {
         sendMessage("scene.pvp2Handler.singleMatchStart",sigleStartBack,param1);
      }
      
      private function sigleStartBack(param1:Object) : void
      {
         facade.sendNotification("PVP_MATCH_START",moduleName);
      }
      
      private function get param() : Object
      {
         return {
            "type":"pk2team",
            "dungeonId":50050
         };
      }
      
      public function teamStart(param1:Object) : void
      {
         sendMessage("scene.pvp2Handler.teamMatchStar",teamStartBack,param1);
      }
      
      private function teamStartBack(param1:Object) : void
      {
      }
      
      public function createRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.createWaitingRoom",createRoomBack,param);
      }
      
      private function createRoomBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ROOM_CREATE",param1.room);
      }
      
      public function roomList(param1:Object) : void
      {
         countdown = 10;
         if(getTimerCountDown("TIME_ROOM_LIST",countdown).time == countdown)
         {
            sendMessage("room.waitingRoomHandler.getWaitingRoomList",roomListBack,param);
         }
         else if(roomListData)
         {
            roomListBack(roomListData);
         }
      }
      
      private function roomListBack(param1:Object) : void
      {
         roomListData = param1;
         facade.sendNotification("UPDATE_ROOM_LIST",param1.list);
      }
      
      public function enterRoom(param1:Object) : void
      {
         param1["type"] = param.type;
         sendMessage("room.waitingRoomHandler.joinWaitingRoom",enterRoomBack,param1);
      }
      
      private function enterRoomBack(param1:Object) : void
      {
         if(param1.seek == 1)
         {
            param1["type"] = 3;
            facade.sendNotification("CMD_PASSWORD_VIEW",param1);
            return;
         }
         if(param1.error)
         {
            alert(0,"密码错误");
            return;
         }
         facade.sendNotification("onPlayerJoinWaitingRoom",param1.room);
      }
      
      public function exitRoom(param1:Object) : void
      {
         param1["type"] = param.type;
         sendMessage("room.waitingRoomHandler.exitWaitingRoom",exitRoomBack,param1);
         exitRoom;
      }
      
      private function exitRoomBack(param1:Object) : void
      {
         facade.sendNotification("room.waitingRoomHandler.exitWaitingRoom");
      }
      
      public function matchCancel(param1:Object) : void
      {
         sendMessage("scene.pvp2Handler.matchCancel",matchCancelBack,param1);
      }
      
      private function matchCancelBack(param1:Object) : void
      {
         facade.sendNotification("PVP_TIME_CANCEL");
      }
      
      public function changeStatus(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.changePlayerStatus",null,param1);
      }
      
      public function kickRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.kickOutWaitingRoom",null,param1);
      }
      
      public function getRank(param1:Object) : void
      {
         sendMessage("scene.pvp2Handler.getPVP2Rank",getRankBack,param1);
      }
      
      private function getRankBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("RANK_UPDATE",param1);
      }
      
      public function getMyInfo(param1:Object) : void
      {
         sendMessage("scene.pvp2Handler.getMyPVP2Rank",getMyInfoBack,param1);
      }
      
      private function getMyInfoBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY",param1);
      }
      
      public function getReward(param1:*) : void
      {
         sendMessage("scene.pvpHandler.getPvpReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         trace(param1);
         updateSaveData(param1);
         PvpMatchManager.getIns().initData(param1);
         facade.sendNotification(Pvp2MatchConst.UPDATE_REWARD);
      }
   }
}

