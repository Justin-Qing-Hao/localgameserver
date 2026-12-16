package modules.arena.model
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.module.ChallengeVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class ArenaProxy extends RequestProxy
   {
      
      public static const NAME:String = "ArenaProxy";
      
      protected static var _challengeVo:ChallengeVo;
      
      protected static var jjcChallengeNum:String;
      
      protected var _index:int;
      
      protected var _pNum:int;
      
      protected var fightData:Object;
      
      public function ArenaProxy(param1:String = null, param2:Object = null)
      {
         super("ArenaProxy",param2);
      }
      
      public static function get challengeVo() : ChallengeVo
      {
         var _loc2_:ArenaProxy = new ArenaProxy();
         var _loc1_:int = _loc2_.isArena ? 1 : 2;
         _challengeVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"Challenge") as ChallengeVo;
         _challengeVo.jjcChallengeNum = jjcChallengeNum;
         return _challengeVo;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get pNum() : int
      {
         return _pNum;
      }
      
      override public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:Function = null, param5:Function = null) : void
      {
         if(param3 == null)
         {
            param3 = {};
         }
         this.route = "";
         var _loc7_:Array = param1.split(".");
         if(isArena)
         {
            _loc7_[1] = "arenaHandler";
         }
         else
         {
            _loc7_[1] = "petArenaHandler";
         }
         for each(var _loc6_:String in _loc7_)
         {
            this.route += _loc6_ + ".";
         }
         this.route = this.route.substr(0,this.route.length - 1);
         var _loc8_:RequestVO = new RequestVO(this.route,param3,param2);
         facade.sendNotification("cmdRequestServer",_loc8_);
      }
      
      public function get isArena() : Boolean
      {
         return facade.hasMediator("arena");
      }
      
      public function getHome(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.getArenaInfo",getHomeBack,param1);
      }
      
      protected function getHomeBack(param1:Object) : void
      {
         _index = param1.index;
         _pNum = param1.self.index || 0;
         jjcChallengeNum = param1.jjcChallengeNum;
         UserModelManager.getIns().getCurretPlayerInfo().arenaWinNumTotal = param1.everyWeekSetting.arenaWinNumTotal;
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ARENA_DATA",param1);
         facade.sendNotification("UPDATE_ARENA_MYINFO",param1);
      }
      
      public function updateFight(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.updateArenaFightPower",updateFightBack,param1);
      }
      
      protected function updateFightBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ARENA_MYINFO",param1);
      }
      
      public function getRank(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.getArenaRank",getRankBack,param1);
      }
      
      protected function getRankBack(param1:Object) : void
      {
         if(param1.rows.length == 0)
         {
            alert(0,"查无数据");
            return;
         }
         facade.sendNotification("UPDATE_ARENA_DATA",param1);
      }
      
      public function getApply(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.applyFor",getApplyBack,param1);
      }
      
      protected function getApplyBack(param1:Object) : void
      {
         alert(0,"恭喜报名成功");
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ARENA_DATA",param1);
         facade.sendNotification("REMOVE_DATA");
      }
      
      public function getReport(param1:Object) : void
      {
         if(Unify.hasCdTime("ArenaProxy",3,""))
         {
            return;
         }
         sendMessage("scene.arenaHandler.getArenaBattleLog",getReportBack,param1);
      }
      
      protected function getReportBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ARENA_DATA",param1);
      }
      
      public function getFind(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.buyArenaCount",getFindBack,param1);
      }
      
      protected function getFindBack(param1:Object) : void
      {
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FIND_NUMBER",param1);
         alert(0,"恭喜找回次数成功");
      }
      
      public function startFight(param1:Object) : void
      {
         var _loc5_:RequestVO = null;
         fightData = param1;
         var _loc3_:Boolean = true;
         var _loc2_:int = 50020;
         var _loc4_:String = "scene.arenaHandler.beginArenaBattle";
         if(!isArena)
         {
            _loc2_ = 50030;
            _loc4_ = "scene.petArenaHandler.beginArenaBattle";
         }
         if(_loc3_)
         {
            fightData.enterSendServer = {
               "id":_loc2_,
               "route":_loc4_,
               "param":{}
            };
            if(isArena)
            {
               _loc5_ = new RequestVO("scene.arenaHandler.getArenaTargetInfo",{"targetId":param1.rid},onGetArenaTargetInfo);
               _loc5_.loading = true;
               facade.sendNotification("cmdRequestServer",_loc5_);
               return;
            }
            CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,fightData);
            facade.sendNotification("CLOSE_MODULE");
            return;
         }
         sendMessage("scene.arenaHandler.beginArenaBattle",startFightBack,{});
      }
      
      public function startFightTicket(param1:Object) : void
      {
         fightData = param1;
         trace("GameData.playerIsInTown=" + GameData.playerIsInTown);
         sendMessage("scene.arenaHandler.beginArenaBattleWithTicket",startFightBack,{"targetId":param1.rid});
      }
      
      protected function startFightBack(param1:Object) : void
      {
         var _loc2_:int = 0;
         EveryWeekSetting.getIns().initData(param1);
         if(isArena)
         {
            _loc2_ = 50020;
         }
         else
         {
            _loc2_ = 50030;
         }
         if(isArena)
         {
            this.onGetArenaTargetInfo(param1);
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
            return;
         }
         CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,fightData);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      private function onGetArenaTargetInfo(param1:Object) : void
      {
         for(var _loc2_:String in param1.userData)
         {
            fightData[_loc2_] = param1.userData[_loc2_];
         }
         CommandModelManager.goToBattle(50020,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,fightData);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      public function getUserData(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.getArenaUserData",getUserDataBack,param1);
      }
      
      protected function getUserDataBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_PK_DATA",param1.data);
      }
      
      public function getReward(param1:Object) : void
      {
         fightData = param1;
         sendMessage("scene.arenaHandler.getReward",getRewardBack,{});
      }
      
      protected function getRewardBack(param1:Object) : void
      {
         if(param1.give.length > 0)
         {
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            facade.sendNotification("CMD_ARENA_REWARD",param1);
         }
         else
         {
            alert(0,"上届没有奖励");
         }
         EveryWeekSetting.getIns().initData(param1);
         var _loc2_:int = int(isArena ? param1.arenaMoney : param1.petArenaMoney);
         facade.sendNotification("UPDATE_REWARD",_loc2_);
      }
      
      public function saveTeam(param1:Object) : void
      {
         sendMessage("scene.petArenaHandler.savePetTeam",saveTeamBack,param1);
      }
      
      protected function saveTeamBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_TEAM");
      }
      
      public function sweep(param1:Object) : void
      {
         sendMessage("scene.arenaHandler.sweep",sweepBack,param1);
      }
      
      public function sweepPet(param1:Object) : void
      {
         sendMessage("scene.petArenaHandler.sweep",sweepBack,param1);
      }
      
      protected function sweepBack(param1:Object) : void
      {
         this.getHome({});
         BuffSceneManager.getIns().checkConsume(param1);
         this.updateSaveData(param1);
         UserModelManager.getIns().getCurretPlayerInfo().arenaWinNumTotal++;
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_SWEEP");
      }
   }
}

