package models.net
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.BrowserInfo;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.PlatformManager;
   import models.vo.BattleLevelParam;
   import modules.utils.CreateComponent;
   import org.idream.pomelo.Pomelo;
   
   public class LoginSocketProxy extends SocketProxy
   {
      
      public static const NAME:String = "LoginSocketProxy";
      
      private var _server:Pomelo;
      
      public function LoginSocketProxy(param1:String, param2:int, param3:String = null)
      {
         if(!param3)
         {
            param3 = "LoginSocketProxy";
         }
         super(param3,param1,param2);
      }
      
      override protected function onConnet(param1:Object) : void
      {
         super.onConnet(param1);
         SimpleTextLog.getIns().log("RouteConst.Auth=",getTimer());
         request("connector.entryHandler.auth",{
            "token":GameData.token,
            "userAgent":BrowserInfo.info
         },handReceiveOnRequest);
      }
      
      override protected function onClose(param1:Event) : void
      {
         super.onClose(param1);
         if(GameData.isDevelopLocal && GameFrame.battleModelManager)
         {
            var offlineClosedBattle:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
            if(offlineClosedBattle && !offlineClosedBattle.isOut && offlineClosedBattle.save["_offlineRequestPending"])
            {
               offlineClosedBattle.save["_offlineRequestPending"] = false;
               delete offlineClosedBattle.save["_offlineRequestKind"];
               CreateComponent.createAutoWarnBar("连接中断，通关结果未确认，重连后请检查存档");
            }
         }
         facade.sendNotification(Const.NF_SERVER_RECONNECT);
         SimpleTextLog.getIns().log("LoginSocketProxy.onClose");
         if(isKicked == false)
         {
            PlatformManager.getIns().resetToke();
            reConnect();
         }
      }
      
      private function reConnect() : void
      {
         var _loc1_:int = 0;
         if(isKicked == false && GameData.isRightToken)
         {
            sendNotification(Const.NF_HIDE_LOADING_WAIT);
            sendNotification(Const.NF_SHOW_LOADING_WAIT);
            connectNum = connectNum + 1;
            _loc1_ = (int(Math.random() * 5 + 9)) * 1000;
            setTimeout(reConnet,_loc1_);
            _isReconnect = true;
         }
      }
      
      override protected function onIoError(param1:IOErrorEvent) : void
      {
         super.onIoError(param1);
         onClose(param1);
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         SimpleTextLog.getIns().log("handReceiveOnRequest=",getTimer());
         if(param1.code == 50)
         {
            CreateComponent.createAutoWarnBar(param1.error);
            return;
         }
         if(_isReconnect)
         {
            CommandModelManager.exitBattle(null);
            param1.isReconnect = _isReconnect;
         }
         facade.sendNotification("cmdLoginInServer",param1);
         facade.sendNotification(Const.NF_SERVER_RECONNECT,param1);
      }
   }
}

