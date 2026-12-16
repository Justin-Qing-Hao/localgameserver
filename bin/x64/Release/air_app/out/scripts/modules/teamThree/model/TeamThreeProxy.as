package modules.teamThree.model
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.FightPowerManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.teamThree.utils.TeamThreeConst;
   import modules.utils.CreateComponent;
   
   public class TeamThreeProxy extends RequestProxy
   {
      
      public static const NAME:String = "TeamThreeProxy";
      
      private static var dungeonId:int;
      
      private static var listData:Object = {};
      
      public function TeamThreeProxy(param1:String = null, param2:Object = null)
      {
         super("TeamThreeProxy",param2);
      }
      
      public static function get nameAndId() : String
      {
         return "TeamThreeProxy" + dungeonId;
      }
      
      public static function setParam(param1:Object) : Object
      {
         param1["type"] = "dungeon3";
         return param1;
      }
      
      public function getHasPoswer(param1:Object) : Boolean
      {
         var _loc4_:Object = null;
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(param1.hasOwnProperty("dungeonId"))
         {
            _loc4_ = ItemVoManager.getIns().getLevelConfigVo(param1.dungeonId);
            if(_loc4_)
            {
               _loc3_ = Number(_loc4_.powerMin2);
               _loc2_ = FightPowerManager.getIns().currentFight;
               if(_loc2_ >= _loc3_)
               {
                  return true;
               }
               alert(0,"战力不足");
               return false;
            }
            alert(0,"十绝阵暂时关闭");
            return false;
         }
         return true;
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
      
      public function buy(param1:Object) : void
      {
         param1.dungeonId = param1.id;
         param1.dungeonName = "上古莽荒";
         facade.sendNotification("CMD_BUY_BATTLE_COUNT",param1);
      }
      
      private function buyBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function refreshHall(param1:Object) : void
      {
         var _loc2_:Object = null;
         dungeonId = param1.dungeonId;
         countdown = 3;
         if(getTimerCountDown(nameAndId,countdown).time == countdown)
         {
            sendMessage("room.waitingRoomHandler.getWaitingRoomList",refreshHallBack,param1);
         }
         else
         {
            _loc2_ = listData[param1.dungeonId];
            if(_loc2_)
            {
               updateList(_loc2_);
            }
         }
      }
      
      private function refreshHallBack(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("list"))
         {
            listData[param1.dungeonId] = param1.list;
            updateList(listData[param1.dungeonId]);
         }
      }
      
      private function updateList(param1:Object) : void
      {
         facade.sendNotification(TeamThreeConst.UPDATE_LIST,param1);
      }
      
      public function createRoom(param1:Object) : void
      {
         if(getHasPoswer(param1))
         {
            sendMessage("room.waitingRoomHandler.createWaitingRoom",createRoomBack,param1);
         }
      }
      
      private function createRoomBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_TEAM_ROOM",param1.room);
      }
      
      public function seekRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.seekRoom",seekRoomBack,param1);
      }
      
      private function seekRoomBack(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Object = param1.info;
         _loc3_["dungeonId"] = _loc3_.data.dungeonId;
         if(getHasPoswer(_loc3_))
         {
            _loc2_ = FightPowerManager.getIns().currentFight;
            _loc4_ = Number(_loc3_.fightPower);
            if(_loc2_ >= _loc4_)
            {
               if(_loc3_.lock == 1)
               {
                  _loc3_["seek"] = 1;
               }
               enterRoom(_loc3_);
            }
            else
            {
               alert(0,"战力不足");
            }
         }
      }
      
      public function enterRoom(param1:Object) : void
      {
         if(getHasPoswer(param1))
         {
            sendMessage("room.waitingRoomHandler.joinWaitingRoom",enterRoomBack,param1,alwayEnterRoomBack);
         }
      }
      
      private function enterRoomBack(param1:Object) : void
      {
         if(param1.seek == 1)
         {
            facade.sendNotification("CMD_PASSWORD_VIEW",param1);
            return;
         }
         if(param1.hasOwnProperty("error"))
         {
            alert(0,param1.error);
         }
         else
         {
            facade.sendNotification("OPEN_TEAM_ROOM",param1.room);
         }
      }
      
      private function alwayEnterRoomBack(param1:Object) : void
      {
      }
      
      public function autoAdd(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         if(getHasPoswer(param1))
         {
            _loc2_ = FightPowerManager.getIns().currentFight;
            param1["fightPower"] = _loc2_;
            sendMessage("room.waitingRoomHandler.getAutoJoinWaitingRoom",autoAddBack,param1);
         }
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
      
      public function setRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.setForWaitingRoom",setRoomBack,param1);
      }
      
      private function setRoomBack(param1:Object) : void
      {
         alert(0,"设置成功");
      }
      
      public function playerStatus(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.changePlayerStatus",null,param1);
      }
      
      public function kickRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.kickOutWaitingRoom",null,param1);
      }
      
      public function start(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.data.players || [];
         var _loc2_:Number = param1.data.data.dungeonId + 10000;
         delete param1.data;
         if(_loc3_.length == 1)
         {
            _loc4_ = 1;
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().pMode;
            CommandModelManager.goToBattle(_loc2_,_loc4_,false,1,null);
            facade.sendNotification("CMD_CLOSE_MODULE",null,"teamThree");
            sendMessage("room.waitingRoomHandler.exitWaitingRoom",null,param1);
            return;
         }
         sendMessage("room.waitingRoomHandler.prepareCreateOnlineCopy",null,param1);
      }
      
      public function exitRoom(param1:Object) : void
      {
         sendMessage("room.waitingRoomHandler.exitWaitingRoom",null,param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

