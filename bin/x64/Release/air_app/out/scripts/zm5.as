package
{
   import com.bit101.components.Style;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.BrowserInfo;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Stats;
   import com.ywxgame.models.manager.DTManager;
   import controllers.StartupCommand;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.ContextMenuEvent;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.UncaughtErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.Security;
   import flash.ui.ContextMenu;
   import flash.ui.ContextMenuItem;
   import localfix.StageTrace;
   import models.GameData;
   import models.managers.PlatformManager;
   import models.managers.TestUserManager;
   import models.proxys.RequestProxy;
   import modules.utils.Open4399Filter;
   import modules.utils.Unify;
   import open4399Tools.Open4399ToolsApi;
   import open4399Tools.events.Open4399ToolsEvent;
   import org.moon.TipsManager;
   import platforms.PlatformModelManager;
   import platforms.PlatromActive;
   import viewers.AppMediator;
   
   public class zm5 extends Sprite
   {
      
      public static var _lv:Boolean;
      
      public static var _vi:Boolean;
      
      public static var _setStg:Boolean;
      
      public static var serviceHold:* = null;
      
      public var _4399_function_store_id:String = "3885799f65acec467d97b4923caebaae";
      
      public var _4399_function_shop_id:String = "30ea6b51a23275df624b781c3eb43ac6";
      
      public var _4399_function_payMoney_id:String = "10f73c09b41d9f41e761232f5f322f38";
      
      private var _lasetTime:Number;
      
      private var open4399ToolsApi:Open4399ToolsApi = Open4399ToolsApi.getInstance();
      
      private var pathUrl:String = "";
      
      public function zm5()
      {
         super();
         Security.allowDomain("*");
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener("addedToStage",init);
         }
      }
      
      public static function Ready(param1:Boolean, param2:Boolean) : void
      {
         if(param1)
         {
            zm5._lv = true;
         }
         if(param2)
         {
            zm5._vi = true;
         }
         if(zm5._lv && zm5._vi && !zm5._setStg)
         {
            zm5._setStg = true;
            PlatformManager.getIns().setStage(GameData.stage);
         }
      }
      
      public function init(param1:Event = null) : void
      {
         removeEventListener("addedToStage",init);
         var _loc2_:* = this.parent is Loader;
         if(_loc2_ == false)
         {
            this.initCan();
         }
      }
      
      private function getPathUrl(param1:String) : String
      {
         return pathUrl != "" ? pathUrl : param1;
      }
      
      private function initCan() : void
      {
         var params:Object;
         var portArr:Array;
         var value:Array;
         var info:String;
         var barr:Array;
         var c:ContextMenu;
         var c1:ContextMenuItem;
         var l:URLLoader;
         var url:String;
         GameData.stage = this.stage;
         stage.addEventListener("deactivate",onDeactivate);
         stage.addEventListener("activate",onActivate);
         stage.addEventListener("resize",onResize);
         this.tabChildren = this.tabEnabled = false;
         params = this.root.loaderInfo.parameters;
         if(!PlatformModelManager.IsInstance)
         {
            PlatformManager.getIns().setStage(this.stage);
         }
         if(params.hasOwnProperty("path"))
         {
            AssetsURL.PATH = getPathUrl(params.path);
            GameData.uid = Number(params.uid);
            GameData.token = params.token;
            GameData.port = params.port;
            GameData.ip = params.ip;
            if(GameData.ip == "192.168.62.159")
            {
            }
            Unify.log("params",params);
         }
         else
         {
            GameData.GameVersion = 2;
            GameData.uid = 100;
            GameData.token = "100|100|local|1783565677329|75ac578f2116a1080c4d3c8f878a9c1a";
            GameData.ip = "127.0.0.1";
            GameData.port = 3010;
            AssetsURL.PATH = getPathUrl("http://127.0.0.1:8000/");
         }
         if(!GameData.isDevelopLocal && (GameData.isDebug || GameData.isTestLocal || GameData.uid == 100 && GameData.isRelease == false))
         {
            stage.addChild(new Stats("BR"));
         }
         BrowserInfo.getBrowserInfo();
         SimpleTextLog.getIns().log("BrowserInfo.info=" + BrowserInfo.info);
         info = String(BrowserInfo.info || "");
         SimpleTextLog.getIns().log2(BrowserInfo.is_firefox,BrowserInfo.is_msie);
         barr = info.split("|");
         if(barr[barr.length - 1] == "4399.zm5.air")
         {
            PlatformModelManager.air = true;
            stage.showDefaultContextMenu = false;
            stage.addEventListener("rightClick",function(param1:MouseEvent):void
            {
            });
         }
         if(GameData.isRelease)
         {
            new PlatromActive(this);
         }
         c = new ContextMenu();
         c1 = new ContextMenuItem("zm5.2026.07.13:01");
         c.customItems = [c1];
         this.contextMenu = c;
         c1.addEventListener("menuItemSelect",ontest1);
         Style.fontName = "宋体";
         Style.embedFonts = false;
         Style.fontSize = 12;
         SimpleTextLog.getIns().init(this.stage);
         if(this.loaderInfo.url.indexOf("http://www.4399api.com/game") == 0 || this.loaderInfo.url.indexOf("https://www.4399api.com/game") == 0 || this.loaderInfo.url.indexOf("https://open.4399.cn/") == 0)
         {
            TestUserManager.IsAPI = true;
            l = new URLLoader(new URLRequest(AssetsURL.getAssetsUrl("testUser.xml")));
            l.addEventListener("complete",onTestOk);
         }
         else
         {
            start();
         }
         this.open4399ToolsApiInt();
         Unify.log("造5 init() 初始完成,连接外网" + GameData.isRelease);
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("sndToAS",rcvdFmJS);
            url = ExternalInterface.call("eval","window.location.href");
            Unify.log("得到游戏的网址",url);
         }
         if(this.root && this.root.loaderInfo.uncaughtErrorEvents)
         {
            this.root.loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",uncaughtErrorHandler);
         }
         else if(this.loaderInfo.loader && this.loaderInfo.loader.uncaughtErrorEvents)
         {
            this.loaderInfo.loader.uncaughtErrorEvents.addEventListener("uncaughtError",uncaughtErrorHandler);
         }
         if(GameData.isDevelopLocal)
         {
            this.stage.addEventListener("keyUp",function(param1:KeyboardEvent):void
            {
               var proxy:RequestProxy;
               var e:KeyboardEvent = param1;
               if(e.keyCode == 112 && TipsManager.PROP_DATA)
               {
                  proxy = new RequestProxy();
                  proxy.sendMessage("scene.gmHandler.give",function(param1:Object):void
                  {
                     proxy.updateSaveData(param1);
                  },TipsManager.PROP_DATA);
               }
            });
         }
      }
      
      public function rcvdFmJS(param1:*) : void
      {
         var _loc4_:Object = null;
         var _loc3_:RequestProxy = null;
         var _loc5_:Array = null;
         var _loc2_:Object = null;
         try
         {
            if((_loc4_ = JSON.parse(param1)).key == "teamThree")
            {
               DTManager.getIns().addCnt = _loc4_.value;
               Unify.log("设置成功,现在挑战次数是" + DTManager.getIns().addCnt);
            }
            else if(_loc4_.key == "49GM")
            {
               _loc3_ = new RequestProxy();
               _loc5_ = _loc4_.value.split("-");
               _loc2_ = {};
               if(_loc4_.hasOwnProperty("param"))
               {
                  _loc2_ = _loc4_.param;
               }
               _loc3_.sendMessage(_loc5_[0],null,_loc2_);
            }
         }
         catch(e:*)
         {
            Unify.log("参数有错");
         }
      }
      
      private function open4399ToolsApiInt() : void
      {
         if(!GameData.isDevelopLocal)
         {
            open4399ToolsApi.addEventListener("init_service",onServiceInitComplete);
            open4399ToolsApi.addEventListener("check_bad_words_error",onCheckBadWordsError);
            open4399ToolsApi.init();
         }
      }
      
      private function onServiceInitComplete(param1:Open4399ToolsEvent) : void
      {
         Unify.log("在工具类初始化完成后，进行接口的调用工作");
         Open4399Filter.getIns().init();
      }
      
      private function onCheckBadWordsError(param1:Open4399ToolsEvent) : void
      {
         Unify.log("接口调用出问题了！");
         Unify.log(param1);
      }
      
      protected function localConnectOutWeb() : void
      {
         GameData.uid = 99181269;
         GameData.token = "\'99181269|99181269|991|1766803885575|c10fefe25e008af75cb3c3ee50af2093";
         GameData.GameVersion = 2;
         GameData.ip = "101.42.229.203";
         GameData.port = 3010;
      }
      
      protected function ApiConnectTestWeb() : void
      {
         SimpleTextLog.getIns().log("提供玩家测试网");
         GameData.GameVersion = 3;
         GameData.ip = "42.62.87.236";
      }
      
      protected function onResize(param1:Event) : void
      {
         if(GameData.isRelease)
         {
            if(stage.scaleMode != "showAll")
            {
               stage.scaleMode = "showAll";
            }
         }
      }
      
      protected function ontest1(param1:ContextMenuEvent) : void
      {
      }
      
      private function start() : void
      {
         ApplicationFacade.getInstance().gameMediatorClass = AppMediator;
         ApplicationFacade.getInstance().StartGameCmdClass = StartupCommand;
         ApplicationFacade.getInstance().startUp(this);
      }
      
      private function onTestOk(param1:Event) : void
      {
         var _loc4_:URLLoader = param1.target as URLLoader;
         var _loc2_:String = _loc4_.data;
         var _loc3_:Array = _loc2_.split(";");
         SimpleTextLog.getIns().log("test",_loc3_);
         for each(var _loc5_ in _loc3_)
         {
            TestUserManager.getIns().add(Number(_loc5_));
         }
         TestUserManager.getIns().add(1039726807);
         start();
      }
      
      private function onActivate(param1:Event) : void
      {
         GameFrame.activated = true;
      }
      
      private function onDeactivate(param1:Event) : void
      {
         GameFrame.activated = false;
      }
      
      public function setHold(param1:*) : void
      {
         SimpleTextLog.getIns().log("与平台连接第二步，获取serviceHold=" + param1);
         PlatformManager.serviceHold = param1;
      }
      
      public function showPlayGame(param1:String) : void
      {
         Unify.log("造5加载好了");
         Unify.log(this.stage is Stage);
         GameData.onlyShowRecord = true;
         this.pathUrl = param1;
         this.initCan();
      }
      
      private function uncaughtErrorHandler(param1:UncaughtErrorEvent) : void
      {
         StageTrace.error("zm5.uncaughtErrorHandler",param1.error,null);
         var _loc2_:String = null;
         if(param1.error is Error)
         {
            _loc2_ = String(param1.error.getStackTrace());
            if(!_loc2_)
            {
               _loc2_ = String(Error(param1.error).message);
            }
            else
            {
               _loc2_ += Error(param1.error).message;
            }
         }
         else if(param1.error is ErrorEvent)
         {
            _loc2_ = String(ErrorEvent(param1.error).text);
         }
         else
         {
            _loc2_ = String(param1.error.toString());
         }
         SimpleTextLog.getIns().logErr("e=",_loc2_);
      }
   }
}

