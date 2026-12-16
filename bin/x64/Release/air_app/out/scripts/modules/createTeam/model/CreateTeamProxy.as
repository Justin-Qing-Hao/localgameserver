package modules.createTeam.model
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.ShareCountManager;
   import com.ywxgame.models.manager.TSManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   
   public class CreateTeamProxy extends RequestProxy
   {
      
      public static const NAME:String = "CreateTeamProxy";
      
      private static var currents:Array;
      
      private static var elites:Array = [];
      
      private static var nightmares:Array = [];
      
      public function CreateTeamProxy(param1:String = null, param2:Object = null)
      {
         super("CreateTeamProxy",param2);
         initData();
      }
      
      public static function get nightmareCount() : int
      {
         return ShareCountManager.box2;
      }
      
      public static function getLevels() : Array
      {
         return currents;
      }
      
      private function initData() : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:LevelConfigVO = null;
         elites = [];
         nightmares = [];
         if(elites.length == 0)
         {
            _loc3_ = ItemVoManager.getIns().getLevelVos();
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               _loc1_ = _loc3_[_loc2_];
               if(_loc1_.isShowList == 1)
               {
                  if(_loc1_.difficult == 1)
                  {
                     if(checkPrevPass(_loc1_))
                     {
                        elites.push(_loc1_);
                     }
                  }
                  else if(_loc1_.difficult == 2)
                  {
                     if(checkPrevPass(_loc1_))
                     {
                        nightmares.push(_loc1_);
                     }
                  }
               }
               _loc2_++;
            }
         }
         Unify.arraySortByParam(elites,"nextId");
         Unify.arraySortByParam(nightmares,"nextId");
         elites.reverse();
         nightmares.reverse();
      }
      
      private function checkPrevPass(param1:LevelConfigVO) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.prevId.split(";");
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(ItemVoManager.getIns().isPassLevel(int(_loc3_[_loc4_])))
            {
               _loc2_++;
            }
            _loc4_++;
         }
         return _loc2_ == _loc3_.length;
      }
      
      public function difficultyChange(param1:int) : void
      {
         if(param1 == 0)
         {
            currents = elites;
         }
         else
         {
            currents = nightmares;
         }
         facade.sendNotification("UPDATE_DIFFICULTY",param1);
      }
      
      public function buy(param1:Object) : void
      {
         var data:Object = param1;
         if(data.dungeonId == 1400200)
         {
            data.dungeonName = "噩梦";
            facade.sendNotification("CMD_BUY_BATTLE_COUNT",data);
         }
         else
         {
            againSure(0,"你确定花费" + data.money + "点券，购买1次挑战次数吗？").backFunction = (function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  sendMessage("scene.copyHandler.copyBuyCount",buyBack,data);
               };
            })();
         }
      }
      
      private function buyBack(param1:Object) : void
      {
         var _loc2_:Object = param1.dungeon;
         LevelModelManager.getIns().getRecordById(_loc2_.id).addDailyCount(1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.ticket;
         facade.sendNotification("UPDATE_ITEM",_loc2_);
      }
      
      public function buyNightmare(param1:Object, param2:Function = null, param3:Function = null) : void
      {
         var data:Object = param1;
         var cb:Function = param2;
         var fb:Function = param3;
         var warn:WarnBar = againSure(0,"你确定花费" + data.money + "点券，购买1次挑战次数吗？",false,fb);
         warn.backFunction = (function():*
         {
            var delay:Function;
            return delay = function():void
            {
               data["id"] = data.dungeonId;
               sendMessage("scene.copyHandler.buyDungeonTreasureCnt",buyNightmareBack,data,cb);
            };
         })();
         warn.cancelFunction = function():void
         {
            fb && fb();
         };
      }
      
      public function BuyEm(param1:Object, param2:Function, param3:Function) : void
      {
         this.buyNightmare(param1,param2,param3);
      }
      
      private function buyNightmareBack(param1:Object) : void
      {
         if(param1.error)
         {
            alert(0,param1.error);
            return;
         }
         EveryDaySetting.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function enterHall(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.getWaitingRoomList",enterHallBack,param1);
      }
      
      private function enterHallBack(param1:Object) : void
      {
         var _loc2_:LevelConfigVO = null;
         if(param1.list.length > 0)
         {
            facade.sendNotification("CLOSE_VIEW");
            facade.sendNotification("OPEN_TEAM_HALL",param1.list);
            _loc2_ = ItemVoManager.getIns().getLevelConfigVo(param1.list[0].data.dungeonId);
            updateTap(_loc2_.difficult);
         }
         else
         {
            CreateComponent.createAutoWarnBar("目前没有房间");
         }
      }
      
      public function refreshHall(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.getWaitingRoomList",refreshHallBack,param1);
      }
      
      private function refreshHallBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_TEAM_HALL",param1.list);
      }
      
      public function createRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.createWaitingRoom",createRoomBack,param1);
      }
      
      private function createRoomBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_TEAM_ROOM",param1.room);
      }
      
      public function enterRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.joinWaitingRoom",enterRoomBack,param1,alwayEnterRoomBack);
      }
      
      private function enterRoomBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_TEAM_ROOM",param1.room);
      }
      
      private function alwayEnterRoomBack(param1:Object) : void
      {
         if(param1.code == 500)
         {
         }
      }
      
      public function autoAdd(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.getAutoJoinWaitingRoom",autoAddBack,param1);
      }
      
      private function autoAddBack(param1:Object) : void
      {
         if(param1.info)
         {
            enterRoom({"roomId":param1.info.roomId});
         }
         else
         {
            CreateComponent.createAutoWarnBar("暂未找到房间，可自行创建房间");
         }
      }
      
      public function playerStatus(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.changePlayerStatus",null,param1);
      }
      
      public function kickRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.kickOutWaitingRoom",null,param1);
      }
      
      public function start(param1:Object, param2:Object) : void
      {
         var _loc3_:int = 0;
         if(param2.players.length == 1)
         {
            _loc3_ = 1;
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().pMode;
            CommandModelManager.goToBattle(param1.dungeonId,_loc3_,false,1,null);
            facade.sendNotification("CMD_CLOSE_MODULE",null,"createTeam");
            sendMessage("room.waitingRoomHandler.exitWaitingRoom",null,param1);
         }
         else
         {
            if(!param1)
            {
               param1 = {};
            }
            param1.version = 1;
         }
      }
      
      public function exitRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.exitWaitingRoom",null,param1);
         updateTap(0);
      }
      
      public function updateTap(param1:Object) : void
      {
         facade.sendNotification("UPDATE_TAP",param1);
      }
      
      public function openSweep(param1:Object) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",param1,"sweep");
      }
      
      override public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:Function = null, param5:Function = null) : void
      {
         param3["masterId"] = TSManager.getIns().teacherUid;
         super.sendMessage(param1,param2,param3,param4,param5);
      }
      
      override public function onRemove() : void
      {
         elites = null;
         nightmares = null;
         currents = null;
         super.onRemove();
      }
   }
}

