package controllers
{
   import com.wdcgame.utils.SimpleTextLog;
   import localfix.LocalPetTrialUI;
   import localfix.LocalDemonTowerUI;
   import flash.utils.getTimer;
   import models.GameData;
   import models.net.LoginSocketProxy;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import utils.WaitLayer;
   
   public class RequestServerCmd extends SimpleCommand
   {
      
      private var requestvo:RequestVO;
      
      private var lastt:Number;
      
      public function RequestServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         requestvo = param1.getBody() as RequestVO;
         if(!requestvo)
         {
            throw new Error("敏感请求数据");
         }
         if(getProxy() && getProxy().connected)
         {
            if(GameData.isRelease)
            {
               SimpleTextLog.getIns().log2("发出协议:" + requestvo.route);
            }
            else
            {
               lastt = getTimer();
               SimpleTextLog.getIns().log("本地才有-发出协议:" + requestvo.route,JSON.stringify(requestvo.param));
            }
            if(requestvo.loading)
            {
               WaitLayer.Show();
            }
            if(requestvo.route == "scene.petHandler.endChallengeDugeon")
            {
               LocalPetTrialUI.decorateRequest(requestvo);
            }
            LocalDemonTowerUI.decorateRequest(requestvo);
            getProxy().request(requestvo.route,requestvo.param,handReceiveOnRequest);
            facade.sendNotification("CMD_PROPLIST_COLLECT",requestvo.param,requestvo.route);
         }
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         var _loc3_:Object = null;
         if(requestvo.loading)
         {
            WaitLayer.Remove();
         }
         if(GameData.isRelease)
         {
            SimpleTextLog.getIns().log2("[收到协议:]" + requestvo.route);
         }
         else if(requestvo.route != "connector.entryHandler.entry")
         {
            if(requestvo.route == "connector.roleHandler.getOfflineUserInfo")
            {
               SimpleTextLog.getIns().log("[本地才有-收到协议:]" + requestvo.route);
            }
            else
            {
               SimpleTextLog.getIns().log("[本地才有-收到协议:]" + requestvo.route + "[resp]=" + JSON.stringify(param1));
            }
         }
         if(param1.hasOwnProperty("code") == false)
         {
            throw new Error(requestvo.route + "----没有code");
         }
         if(requestvo.alwaycallBackFunc != null)
         {
            requestvo.alwaycallBackFunc.call(null,param1);
         }
         if(param1.code == 501 || (GameData.isDevelopLocal && param1.code == 400 && param1.error == "单机版不支持联机玩法"))
         {
            return;
         }
         if(param1.code == 503)
         {
            facade.sendNotification("CMD_CLOSE_MODULE",null,param1.moduleName);
            CreateComponent.createAutoWarnBar(param1.error || "此系统暂时关闭");
         }
         if(param1.code != 200 && this.requestvo.isErrorBack)
         {
            SimpleTextLog.getIns().log2(param1.error);
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
            _loc3_ = {"route":requestvo.route};
            facade.sendNotification("NF_CODE_ERROR",param1);
            CreateComponent.createAutoWarnBar(param1.error);
            return;
         }
         var _loc2_:Object = param1;
         if(requestvo.callBackFunc != null)
         {
            requestvo.callBackFunc.call(null,_loc2_);
         }
      }
      
      private function getProxy() : LoginSocketProxy
      {
         return facade.retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
      }
   }
}

