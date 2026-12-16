package modules.gameEnter
{
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.RecordUserManager;
   import models.GameData;
   import models.constants.Const;
   import models.managers.PlatformManager;
   import models.vo.RequestVO;
   import modules.BasicMediator;
   import modules.gameEnter.model.GEProxy;
   import modules.gameEnter.view.ActivateMediator;
   import modules.gameEnter.view.RecordMediator;
   import modules.gameEnter.view.SelectP1P2Mediator;
   import modules.gameEnter.view.Year12View;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameEnterMediator extends BasicMediator
   {
      
      private var viewer:GameEnterModule;
      
      private var year12:Year12View;
      
      public function GameEnterMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GameEnterModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new GEProxy());
         facade.registerMediator(new ActivateMediator("ACTIVATE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RecordMediator("RECORD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SelectP1P2Mediator("SELECTP1P2_MEDIATOR",viewComponent,moduleName));
         year12 = new Year12View(moduleName);
         if(GameData.isDebug)
         {
            start();
         }
         this.checkOnlyShowRecord();
      }
      
      protected function checkOnlyShowRecord() : void
      {
         if(GameData.onlyShowRecord)
         {
            start();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGetPlayerInfoComplete",Const.OPNE_ACTIVATE_ACCOUNT_VIEW,"cmdCloseServer","NF_SECOND_PASSWORD_COMPLETE","NF_GO_GAME_MENU"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfGetPlayerInfoComplete":
               CreateComponent.closeAutoWarnBar();
               checkStatus();
               break;
            case Const.OPNE_ACTIVATE_ACCOUNT_VIEW:
               CreateComponent.closeAutoWarnBar();
               facade.sendNotification("OPEN_ACTIVATE_MEDIATOR");
               break;
            case "cmdCloseServer":
               facade.sendNotification("RECORD_CLOSE");
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               break;
            case "NF_GO_GAME_MENU":
               this.checkOnlyShowRecord();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_start":
               start();
               break;
            case "btn_forum":
               Unify.openWebByUrl("http://my.4399.com/forums-mtag-tagid-82186.html");
               break;
            case "btn_help":
               break;
            case "btn_about":
               CreateComponent.createAutoWarnBar("造梦工作室");
               break;
            case "btn_quit":
               PlatformManager.getIns().logout();
               break;
            case "btn_gift":
               Unify.openWebByUrl("https://huodong2.4399.com/n/comm/pcsign/index.php?strcode=NQ==");
               break;
            case "btn_year12":
               viewer.addChild(year12);
         }
      }
      
      protected function start() : void
      {
         var _loc1_:RequestVO = null;
         SimpleTextLog.getIns().log("click start()","GameData.isLogin=" + GameData.isLogin);
         if(GameData.isLogin == false)
         {
            CreateComponent.createAutoWarnBar("正在登陆",-1,28,true);
            PlatformManager.getIns().login();
         }
         else
         {
            _loc1_ = new RequestVO("connector.roleHandler.getUserInfo",{},getUserInfoBack);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         checkStatus();
      }
      
      private function getUserInfoBack(param1:Object) : void
      {
         RecordUserManager.getIns().init(param1.user);
         facade.sendNotification("UPDATE_RECORD_MEDIATOR");
      }
      
      private function checkStatus() : void
      {
         if(GameData.isActivate == 0)
         {
            facade.sendNotification("OPEN_ACTIVATE_MEDIATOR");
         }
         else if(GameData.isActivate == 1)
         {
            facade.sendNotification("OPEN_RECORD_MEDIATOR");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("ACTIVATE_MEDIATOR");
         facade.removeMediator("RECORD_MEDIATOR");
         facade.removeMediator("SELECTP1P2_MEDIATOR");
      }
      
      override public function Destroy() : void
      {
      }
   }
}

