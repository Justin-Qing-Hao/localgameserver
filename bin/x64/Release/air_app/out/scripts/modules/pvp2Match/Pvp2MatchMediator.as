package modules.pvp2Match
{
   import modules.BasicMediator;
   import modules.morePresonPk.controller.MPPasswordCmd;
   import modules.pvp2Match.controller.StartMatchCmd;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import modules.pvp2Match.utils.Pvp2MatchConst;
   import modules.pvp2Match.view.Pvp2LoadMediator;
   import modules.pvp2Match.view.Pvp2LogMediator;
   import modules.pvp2Match.view.Pvp2RankMediator;
   import modules.pvp2Match.view.Pvp2RewardMediator;
   import modules.pvp2Match.view.Pvp2RoomCreateMediator;
   import modules.pvp2Match.view.Pvp2RoomListMediator;
   import modules.pvp2Match.view.Pvp2SeasonRewardMediator;
   import modules.pvp2Match.view.Pvp2WaitMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2MatchMediator extends BasicMediator
   {
      
      private var viewer:Pvp2MatchModule;
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2MatchMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as Pvp2MatchModule;
         Unify.showTestVersion(viewer,0);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new Pvp2MatchProxy();
         proxy.moduleName = viewer.getModuleName();
         facade.registerProxy(proxy);
         facade.registerMediator(new Pvp2RoomListMediator("PVP_ROOM_LIST_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2RoomCreateMediator("PVP_ROOM_CREATE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2WaitMediator("PVP_WAIT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2LoadMediator("PVP_LOAD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2LogMediator("PVP_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2RankMediator("PVP_RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2RewardMediator("PVP_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Pvp2SeasonRewardMediator("PVP_REWARD_MEDIATOR_SEASON",viewComponent,moduleName));
         facade.registerCommand("CMD_PASSWORD_VIEW",MPPasswordCmd);
         facade.registerCommand(Pvp2MatchConst.CMD_START_MATCH,StartMatchCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_sigle":
               if(proxy.isCanEnter)
               {
                  proxy.sigleStart({});
               }
               break;
            case "btn_free":
               if(proxy.isCanEnterFree)
               {
                  proxy.openModule("morePresonPk",null,true);
               }
               break;
            case "btn_double":
               if(proxy.isCanEnter)
               {
                  facade.sendNotification("OPEN_PVP_ROOM_CREATE");
               }
               break;
            case "btn_room":
               if(proxy.isCanEnter)
               {
                  facade.sendNotification("OPEN_PVP_ROOM_LIST");
               }
               break;
            case "btn_log":
               facade.sendNotification("OPEN_PVP_LOG");
               break;
            case "btn_rank":
               facade.sendNotification("OPEN_PVP_RANK");
               break;
            case "btn_reward_season":
            case "btn_reward":
               viewer.alert(0,"功能暂未开放");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("PVP_TIME_START","PVP_MATCH_CANCEL","PVP_TIME_CANCEL");
         nameList.push("onPlayerJoinWaitingRoom","onPrepareCreateOnlineCopy","onLoadingProgress");
         nameList.push("onPlayerLeaveWaitingRoom","NF_BATTLE_READY_COMPLETE","onCreateOnlineCopy");
         nameList.push(Pvp2MatchConst.NF_PVP_ROBOT_DATA);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc3_:String = param1.getName();
         var _loc2_:Object = param1.getBody();
         switch(_loc3_)
         {
            case "onPrepareCreateOnlineCopy":
            case "onPlayerJoinWaitingRoom":
            case "onCreateOnlineCopy":
            case "onLoadingProgress":
               break;
            default:
               return;
         }
         facade.sendNotification(Pvp2MatchConst.CMD_START_MATCH,param1.getBody(),_loc3_);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("Pvp2MathProxy");
         facade.removeMediator("PVP_ROOM_LIST_MEDIATOR");
         facade.removeMediator("PVP_ROOM_CREATE_MEDIATOR");
         facade.removeMediator("PVP_WAIT_MEDIATOR");
         facade.removeMediator("PVP_LOAD_MEDIATOR");
         facade.removeMediator("PVP_LOG_MEDIATOR");
         facade.removeMediator("PVP_RANK_MEDIATOR");
         facade.removeMediator("PVP_REWARD_MEDIATOR");
         facade.removeMediator("PVP_REWARD_MEDIATOR_SEASON");
         facade.removeCommand(Pvp2MatchConst.CMD_START_MATCH);
      }
   }
}

