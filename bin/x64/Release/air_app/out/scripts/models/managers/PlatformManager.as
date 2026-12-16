package models.managers
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import models.GameData;
   import models.net.SelServerSocketProxy;
   import modules.utils.CreateComponent;
   import platforms.PlatformModelManager;
   import unit4399.events.SaveEvent;
   
   public class PlatformManager extends Singleton
   {
      
      public static var serviceHold:* = null;
      
      private var _stage:Stage;
      
      private var _gameObj:Object;
      
      private var tokeUrl:String = "https://save.api.4399.com/?ac=user_auth";
      
      private var request:URLRequest;
      
      private var urlLoader:URLLoader;
      
      public var response:Object;
      
      public function PlatformManager()
      {
         super();
      }
      
      public static function getIns() : PlatformManager
      {
         return Singleton.getIns(PlatformManager);
      }
      
      public function setStage(param1:Stage) : void
      {
         SimpleTextLog.getIns().log(this,"setStage",param1);
         _stage = param1;
         _stage.addEventListener("saveuserdata",onHandler);
         _stage.addEventListener("logreturn",onHandler);
         _stage.addEventListener("userLoginOut",onUserLogOutHandler);
         _stage.addEventListener(PlatformModelManager.LOGIN_SUCCESS,this.loginSuccess);
         _stage.addEventListener(PlatformModelManager.LOGOUT_SUCCESS,this.logoutSuccess);
      }
      
      private function onHandler(param1:SaveEvent) : void
      {
         SimpleTextLog.getIns().log("onHandler",param1.type,param1.ret);
         switch(param1.type)
         {
            case "logreturn":
               GameData.isLogin = true;
               onPlatBackGameData(param1.ret);
               break;
            case "saveuserdata":
               if(param1.data)
               {
                  SimpleTextLog.getIns().log("存档成功");
               }
         }
      }
      
      private function onUserLogOutHandler(param1:Event) : void
      {
         _gameObj = null;
         GameData.isLogin = false;
         GameData.isActivate = -1;
         CommandModelManager.finishBattleByExitAccount();
         CommandModelManager.exitBattle();
         var _loc2_:ApplicationFacade = ApplicationFacade.getInstance();
         _loc2_.sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
         _loc2_.sendNotification("cmdCloseServer");
         _loc2_.sendNotification("CMD_WANT_GO_WHERE",{},"menu");
         CreateComponent.closeAutoWarnBar();
      }
      
      private function onPlatBackGameData(param1:Object) : void
      {
         if(_gameObj == null)
         {
            _gameObj = param1;
            _gameObj.gameId = 100051601;
            SimpleTextLog.getIns().log("gameId=" + _gameObj.gameId);
            SimpleTextLog.getIns().log("uid=" + _gameObj.uid);
            SimpleTextLog.getIns().log("name=" + _gameObj.name);
            SimpleTextLog.getIns().log("nickName2=" + _gameObj.nickName);
            SimpleTextLog.getIns().log("token=" + _gameObj.token);
            GameData.uid = param1.uid;
            SimpleTextLog.getIns().log("开始resetToke");
            resetToke();
         }
      }
      
      public function resetToke() : void
      {
         var _loc1_:URLVariables = null;
         if(PlatformModelManager.IsInstance)
         {
            GameData.token = _gameObj.token;
            this.startConnect();
            return;
         }
         if(GameData.isRelease || GameData.isDevelopAPI)
         {
            request = new URLRequest(tokeUrl);
            request.method = "POST";
            _loc1_ = new URLVariables();
            _loc1_.gameId = _gameObj.gameId;
            _loc1_.userId = _gameObj.uid;
            _loc1_.userName = _gameObj.name;
            request.data = _loc1_;
            urlLoader = new URLLoader();
            urlLoader.load(request);
            urlLoader.addEventListener("complete",completeHandler);
            urlLoader.addEventListener("ioError",onError);
         }
         else
         {
            this.startConnect();
         }
      }
      
      private function startConnect() : void
      {
         if(TestUserManager.IsAPI)
         {
            if(TestUserManager.getIns().isTestUser(GameData.uid))
            {
               connectServer();
            }
            else
            {
               CreateComponent.createAutoWarnBar("非测试人员，谢绝入内！");
            }
         }
         else
         {
            connectServer();
         }
      }
      
      private function onError(param1:Event) : void
      {
         SimpleTextLog.getIns().log("取平台的token出错了");
      }
      
      protected function completeHandler(param1:Event) : void
      {
         var _loc2_:String = (param1.currentTarget as URLLoader).data;
         SimpleTextLog.getIns().log("接受数据来自平台的token:" + _loc2_);
         GameData.token = _loc2_;
         SimpleTextLog.getIns().log("ip,post,token=",GameData.ip,GameData.port,GameData.token);
         this.startConnect();
      }
      
      private function connectServer() : void
      {
         SimpleTextLog.getIns().log("1connectServer,GameData.token=",GameData.token);
         if(GameData.token.length < 6 && GameData.token.indexOf("|") < 0)
         {
            SimpleTextLog.getIns().log("error .token=",GameData.token);
            return;
         }
         SimpleTextLog.getIns().log("2connectServer,GameData.token=",GameData.token);
         ApplicationFacade.getInstance().registerProxy(new SelServerSocketProxy(GameData.ip,GameData.port));
      }
      
      public function login() : void
      {
         SimpleTextLog.getIns().log("local login");
         GameData.uid = 100;
         GameData.token = "100|100|local|1783565677329|75ac578f2116a1080c4d3c8f878a9c1a";
         GameData.ip = "127.0.0.1";
         GameData.port = 3010;
         GameData.isRightToken = true;
         GameData.isLogin = true;
         connectServer();
      }
      
      private function onSuccess() : void
      {
         dispatchEvent(new Event("complete"));
      }
      
      private function isNeedLogin() : Boolean
      {
         var _loc1_:Boolean = false;
         if(serviceHold)
         {
            if(serviceHold.isLog == null)
            {
               _loc1_ = true;
            }
         }
         return _loc1_;
      }
      
      private function loginSuccess(param1:Object) : void
      {
         SimpleTextLog.getIns().log(this,"loginSuccess");
         _gameObj = null;
         this.onPlatBackGameData(PlatformModelManager.getIns().GetUseObj());
         GameData.token = PlatformModelManager.getIns().GetUseObj().token;
         GameData.isLogin = true;
      }
      
      private function logoutSuccess(param1:Object) : void
      {
         SimpleTextLog.getIns().log(this,"logoutSuccess");
         _gameObj = null;
         GameData.token = null;
         this.onUserLogOutHandler(null);
      }
      
      public function logout() : void
      {
         if(PlatformModelManager.IsInstance)
         {
            PlatformModelManager.getIns().Logout();
         }
         if(serviceHold)
         {
            serviceHold.userLogOut();
         }
      }
      
      public function goTopUp() : void
      {
         PlatformModelManager.openPay("");
      }

      public function get data() : Object
      {
         return _gameObj;
      }
      
      public function requestMedal(param1:Boolean) : void
      {
      }
   }
}

