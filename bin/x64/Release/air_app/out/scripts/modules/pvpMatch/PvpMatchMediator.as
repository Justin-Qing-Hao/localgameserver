package modules.pvpMatch
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.vo.RequestVO;
   import modules.BasicMediator;
   import modules.pvpMatch.model.PvpMatchProxy;
   import modules.pvpMatch.utils.PvpMatchConst;
   import modules.pvpMatch.view.PvpLoadMediator;
   import modules.pvpMatch.view.PvpLogMediator;
   import modules.pvpMatch.view.PvpRankMediator;
   import modules.pvpMatch.view.PvpRewardMediator;
   import modules.pvpMatch.view.PvpSeasonRewardMediator;
   import modules.pvpMatch.view.PvpWaitMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PvpMatchMediator extends BasicMediator
   {
      
      private var viewer:PvpMatchModule;
      
      private var proxy:PvpMatchProxy;
      
      private var _pvpData:Object;
      
      private var _startLoad:Boolean;
      
      private var _enterBattle:Boolean;
      
      private var roomId:String;
      
      private var _escape:Boolean;
      
      public function PvpMatchMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PvpMatchModule;
      }
      
      private function openLoad() : void
      {
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("OPEN_PVP_LOAD");
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PvpMatchProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new PvpWaitMediator("PVP_WAIT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PvpLoadMediator("PVP_LOAD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PvpLogMediator("PVP_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PvpRankMediator("PVP_RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PvpRewardMediator("PVP_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PvpSeasonRewardMediator("PVP_REWARD_MEDIATOR_SEASON",viewComponent,moduleName));
         facade.sendNotification("OPEN_PVP_WAIT");
         if(PlayPvpVideoCmd.needPlay)
         {
            viewer.isVideo = true;
            this.onOtherJoin(PlayPvpVideoCmd.data,true);
            facade.sendNotification("onPrepareCreateOnlineCopy",{
               "dungeonId":PlayPvpVideoCmd.data.dungeonId,
               "roomId":-1
            });
            PlayPvpVideoCmd.needPlay = false;
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("PVP_TIME_START","PVP_MATCH_CANCEL","PVP_TIME_CANCEL");
         nameList.push("onPlayerJoinWaitingRoom","onPrepareCreateOnlineCopy","onLoadingProgress");
         nameList.push("onPlayerLeaveWaitingRoom","NF_BATTLE_READY_COMPLETE","onCreateOnlineCopy");
         nameList.push(PvpMatchConst.NF_PVP_ROBOT_DATA);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:LevelConfigVO = null;
         var _loc6_:Boolean = false;
         var _loc5_:Object = null;
         var _loc9_:int = 0;
         var _loc8_:RequestVO = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "PVP_TIME_START":
               viewer.match(1);
               break;
            case "PVP_MATCH_CANCEL":
            case "PVP_TIME_CANCEL":
               viewer.match(0);
               break;
            case "onPlayerJoinWaitingRoom":
               this.onOtherJoin(param1.getBody(),false);
               break;
            case "onPrepareCreateOnlineCopy":
               _loc3_ = int(param1.getBody().dungeonId);
               _loc7_ = int(param1.getBody().roomId);
               _loc4_ = LevelModelManager.getIns().getLevelByID(_loc3_);
               SimpleTextLog.getIns().log2("ac",param1.getBody());
               if(_loc4_.isPvP())
               {
                  _startLoad = true;
                  facade.sendNotification("CMD_LOAD_PVP_BATTLE_ASSET",_pvpData);
               }
               break;
            case "onCreateOnlineCopy":
               _enterBattle = true;
               break;
            case "onLoadingProgress":
               _loc6_ = true;
               _loc9_ = 0;
               while(_loc9_ < _pvpData.players.length)
               {
                  _loc5_ = _pvpData.players[_loc9_];
                  if(_loc5_.playerId == param1.getBody().playerId)
                  {
                     _loc5_.percent = param1.getBody().percent;
                     SimpleTextLog.getIns().log2(_loc5_.charId,"percent=" + _loc5_.percent);
                  }
                  if(_loc5_.percent != 100)
                  {
                     _loc6_ = false;
                  }
                  _loc9_++;
               }
               if(_escape)
               {
                  onEscape();
                  return;
               }
               facade.sendNotification("PVP_LOAD",_pvpData.players);
               SimpleTextLog.getIns().log2("allok=" + _loc6_);
               break;
            case "onPlayerLeaveWaitingRoom":
               if(!_enterBattle)
               {
                  viewer.alert(0,"对手已离线");
                  _escape = true;
                  _loc8_ = new RequestVO("room.waitingRoomHandler.exitWaitingRoom",{"roomId":this.roomId},null);
                  ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc8_);
                  onEscape();
               }
               break;
            case "NF_BATTLE_READY_COMPLETE":
               removeMySelf();
               break;
            case PvpMatchConst.NF_PVP_ROBOT_DATA:
               param1.getBody().robot.isRobot = true;
               param1.getBody().robot.name = ManModelManager.getIns().getRandomPvpName();
               if(param1.getBody().robot.pvpSeason.hasOwnProperty("fail") == false)
               {
                  param1.getBody().robot.pvpSeason.fail = 0;
               }
               if(param1.getBody().robot.pvpSeason.hasOwnProperty("win") == false)
               {
                  param1.getBody().robot.pvpSeason.win = 0;
               }
               _loc2_ = param1.getBody().robot.pvpSeason.win + param1.getBody().robot.pvpSeason.fail;
               if(_loc2_ > 0)
               {
                  param1.getBody().robot.pvpSeason.fail = param1.getBody().robot.pvpSeason.fail + int(_loc2_ * 0.05);
                  param1.getBody().robot.pvpSeason.win = param1.getBody().robot.pvpSeason.win - int(_loc2_ * 0.05);
                  if(param1.getBody().robot.pvpSeason.win < 0)
                  {
                     param1.getBody().robot.pvpSeason.win = 0;
                  }
               }
               if(param1.getBody().robot.pvpSeason.hasOwnProperty("score") == false)
               {
                  param1.getBody().robot.pvpSeason.score = 0;
               }
               param1.getBody().robot.pvpSeason.score = param1.getBody().robot.pvpSeason.score - 100;
               if(param1.getBody().robot.pvpSeason.score < 0)
               {
                  param1.getBody().robot.pvpSeason.score = 0;
               }
               param1.getBody().robot.pvpSeason.fail = int(Math.random() * 10 + 5);
               _loc3_ = int(param1.getBody().dungeonId || 50040);
               this.onOtherJoin({
                  "isRobot":true,
                  "roomId":-1,
                  "players":[param1.getBody().self,param1.getBody().robot],
                  "playerInfos":[param1.getBody().self,param1.getBody().robot],
                  "data":{
                     "dungeonId":_loc3_,
                     "battleType":4
                  },
                  "dungeonId":_loc3_
               },true);
               facade.sendNotification("onPrepareCreateOnlineCopy",{
                  "dungeonId":_loc3_,
                  "roomId":-1
               });
         }
      }
      
      private function onOtherJoin(param1:Object, param2:Boolean) : void
      {
         GameData.stage.addChild(viewer);
         _pvpData = param1;
         viewer.setData(_pvpData.players);
         this.roomId = _pvpData.roomId;
         if(!param2)
         {
            this.loopTime();
         }
         this.openLoad();
      }
      
      private function onEscape() : void
      {
         removeMySelf();
         GameFrame.battleModelManager.isEscape = true;
      }
      
      private function loopTime() : void
      {
         if(viewer && viewer.parent)
         {
            if(_enterBattle == false)
            {
               facade.sendNotification("CMD_PING_ROOM",{"roomId":roomId});
               setTimeout(loopTime,5000);
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PvpMatchProxy");
         facade.removeMediator("PVP_WAIT_MEDIATOR");
         facade.removeMediator("PVP_LOAD_MEDIATOR");
         facade.removeMediator("PVP_LOG_MEDIATOR");
         facade.removeMediator("PVP_RANK_MEDIATOR");
         facade.removeMediator("PVP_REWARD_MEDIATOR");
         facade.removeMediator("PVP_REWARD_MEDIATOR_SEASON");
      }
   }
}

