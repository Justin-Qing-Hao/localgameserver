package models.net
{
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import models.GameData;
   import modules.utils.CreateComponent;
   import org.idream.pomelo.Pomelo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SocketProxy extends Proxy
   {
      
      private var _server:Pomelo;
      
      protected var _connected:Boolean;
      
      protected var _isReconnect:Boolean;
      
      protected var isKicked:Boolean = false;
      
      protected var ip:String;
      
      protected var port:int;
      
      protected var connectNum:int = 0;
      
      public function SocketProxy(param1:String, param2:String, param3:int)
      {
         super(param1,null);
         this.ip = param2;
         this.port = param3;
         reConnet();
      }
      
      public function get connected() : Boolean
      {
         return _connected;
      }
      
      protected function reConnet() : void
      {
         SimpleTextLog.getIns().log("-------------------------------------",ip,port,this.getProxyName());
         if(_server)
         {
            _server.removeEventListener("ioError",onIoError);
            _server.removeEventListener("securityError",onSecurityError);
            _server.removeEventListener("close",onClose);
            _server.destroy();
            _server.disconnect();
            _server = null;
         }
         _server = new Pomelo();
         _server.init(ip,port,null,onConnetResponse,GameData.protos);
         _server.addEventListener("ioError",onIoError);
         _server.addEventListener("securityError",onSecurityError);
         _server.addEventListener("close",onClose);
         _server.on("onPingWaitingRoom",onBroadcast);
         _server.on("onPlayerJoinWaitingRoom",onBroadcast);
         _server.on("onPlayerLeaveWaitingRoom",onBroadcast);
         _server.on("onTeamCopyDrop",onBroadcast);
         _server.on("onCreateOnlineCopy",onBroadcast);
         _server.on("onCreateOnlineCopyError",onBroadcast);
         _server.on("onKickOutWaitingRoom",onBroadcast);
         _server.on("onPingWaitingRoom",onBroadcast);
         _server.on("onPlayerChangeStatus",onBroadcast);
         _server.on("onPlayerChangeSeat",onBroadcast);
         _server.on("onMasterRoom",onBroadcast);
         _server.on("onPrepareCreateOnlineCopy",onBroadcast);
         _server.on("onLoadingProgress",onBroadcast);
         _server.on("onEnterMap",onBroadcast);
         _server.on("onMoveMap",onBroadcast);
         _server.on("onExitMap",onBroadcast);
         _server.on("onRequestPK",onBroadcast);
         _server.on("onRequestPetPK",onBroadcast);
         _server.on("onRequestPKResult",onBroadcast);
         _server.on("onRequestPetPKResult",onBroadcast);
         _server.on("onRideHorse",onBroadcast);
         _server.on("onPetPK",onBroadcast);
         _server.on("onUseLeagueItem",onUseLeagueItem);
         _server.on("onSendChat",onBroadcast);
         _server.on("kicked",onBroadcast);
         _server.on("onPetUpgrade",onBroadcast);
         _server.on("onQuestFinish",onBroadcast);
         _server.on("onQuestNew",onBroadcast);
         _server.on("onRecharge",onBroadcast);
         _server.on("onNewMail",onBroadcast);
         _server.on("onRechargeActivityFinish",onBroadcast);
         _server.on("onJoinLeague",onBroadcast);
         _server.on("onExitLeague",onBroadcast);
         _server.on("onVIPUpgrade",onBroadcast);
         _server.on("onSendChatPrivate",onBroadcast);
         _server.on("onRequestAddFriend",onBroadcast);
         _server.on("onRechargeMoneyChange",onBroadcast);
         _server.on("onActivityRechargePoint",onBroadcast);
         _server.on("onChangeSocialSetting",onBroadcast);
         _server.on("onPVPMatchResult",onBroadcast);
         _server.on("onPVP2MatchResult",onBroadcast);
         _server.on("onPVP2MatchBegin",onBroadcast);
         _server.on("onFireworks",onBroadcast);
         _server.on("onJoinLeagueBossCopy",onBroadcast);
         _server.on("onExitLeagueBossCopy",onBroadcast);
         _server.on("onLeagueBossHpChange",onBroadcast);
         _server.on("onFinishLeagueBossCopy",onBroadcast);
         _server.on("onBossCopyKillRank",onBroadcast);
         _server.on("onBossCopySelfHit",onBroadcast);
         _server.on("onJoinWorldBossCopy",onBroadcast);
         _server.on("onExitWorldBossCopy",onBroadcast);
         _server.on("onWorldBossHpChange",onBroadcast);
         _server.on("onFinishWorldBossCopy",onBroadcast);
         _server.on("onWorldBossCopyKillRank",onBroadcast);
         _server.on("onWorldBossSelfHit",onBroadcast);
         _server.on("onPVPFinish",onBroadcast);
         _server.on("onPVP2Finish",onBroadcast);
         _server.on("onCopyAbnormal",onBroadcast);
         _server.on("onAddTehuiPoint",onBroadcast);
         _server.on("onHaloResult",onBroadcast);
         _server.on("onRedPacketRecharge",onBroadcast);
         _server.on("onRedPacketConsume",onBroadcast);
         _server.on("onBaoquanChange",onBroadcast);
         _server.on("onSceneBuffChange",onBroadcast);
         _server.on("onBanChat",onBroadcast);
         _server.on("onActivityConsumeChange",onBroadcast);
         _server.on("onActivityRechargeChange",onBroadcast);
         _server.on("onRebirthFinish",onBroadcast);
         _server.on("onLeagueWarFinish",onBroadcast);
         _server.on("onPetPvpBtlChangeState",onBroadcast);
         _server.on("onPetPVPFinish",onBroadcast);
         _server.on("onBroadcast",onBroadcast);
         _server.on("onActivityDropAdd",onBroadcast);
         _server.on("onSmallRechargeActFinish",onBroadcast);
         _server.on("onPetPvpBtlExit",onBroadcast);
         _server.on("onSendLwChat",onBroadcast);
      }
      
      protected function onClose(param1:Event) : void
      {
         SimpleTextLog.getIns().log("SocketProxy.onClose");
         _connected = false;
      }
      
      protected function onSecurityError(param1:SecurityErrorEvent) : void
      {
         SimpleTextLog.getIns().log("SECURITY_ERROR-安全错误");
         _connected = false;
         this.reConnet();
         this.showTip();
      }
      
      protected function onIoError(param1:IOErrorEvent) : void
      {
         SimpleTextLog.getIns().log("onIoError 连不上服务器",this);
         _connected = false;
         this.showTip();
      }
      
      private function showTip() : void
      {
         var _loc1_:Date = new Date();
         if(_loc1_.hours == 7 && _loc1_.minutes <= 30)
         {
            CreateComponent.createAutoWarnBar("服务器维护中，请10分钟后刷新登陆");
         }
         else
         {
            CreateComponent.createAutoWarnBar("服务器连接失败请刷新");
         }
      }
      
      private function onConnetResponse(param1:Object) : void
      {
         connectNum = 0;
         if(param1.code == 200)
         {
            _connected = true;
            onConnet(param1);
         }
         else
         {
            Debug.Log("connect failed:",param1.code);
         }
      }
      
      protected function onConnet(param1:Object) : void
      {
      }
      
      public function request(param1:String, param2:Object, param3:Function) : void
      {
         if(param2 as Array)
         {
            CreateComponent.createAutoWarnBar("参数不能为数组");
            return;
         }
         this._server.request(param1,param2,param3);
      }
      
      public function notify(param1:String, param2:Object) : void
      {
         SimpleTextLog.getIns().log2("notify=",param1,JSON.stringify(param2));
         this._server.notify(param1,param2);
      }
      
      public function on(param1:String, param2:Function) : void
      {
         _server.on(param1,param2);
      }
      
      private function onBroadcast(param1:Object) : void
      {
         facade.sendNotification("cmdServerPushMessage",param1);
         if(param1.type == "kicked")
         {
            isKicked = true;
         }
      }
      
      private function onMove(param1:Object) : void
      {
         facade.sendNotification("CMD_RoleMove",param1,"server");
      }
      
      private function onRoleEnter(param1:Object) : void
      {
         facade.sendNotification("CMD_EnterTownCity",param1,"server");
      }
      
      private function onRoleLeveLeagueRoom(param1:Object) : void
      {
         facade.sendNotification("cmdleaveLeagueRoom",param1,"server");
      }
      
      private function onLegBossRank(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_RANK",param1);
      }
      
      private function onLeagueBossEnd(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_END",param1);
      }
      
      private function onLeagueBossOpen(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_OPEN",param1);
      }
      
      private function onEnterLeagueBossRoom(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_PLAYER_ENTER",param1);
      }
      
      private function onLeaveLeagueBossRoom(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_PLAYER_LEAVE",param1);
      }
      
      private function onPkonCreateCopy(param1:Object) : void
      {
      }
      
      private function onUseLeagueItem(param1:Object) : void
      {
         var _loc2_:Object = param1.message;
      }
      
      override public function onRemove() : void
      {
         trace("onRemove=",this);
         super.onRemove();
         if(_server)
         {
            _server.removeEventListener("ioError",onIoError);
            _server.removeEventListener("securityError",onSecurityError);
            _server.removeEventListener("close",onClose);
            _server.destroy();
            _server.disconnect();
            _server = null;
         }
      }
      
      public function disconnect() : void
      {
         _server.disconnect();
         _server = null;
         _connected = false;
      }
   }
}

