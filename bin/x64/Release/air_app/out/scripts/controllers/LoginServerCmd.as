package controllers
{
   import com.wdcgame.utils.SimpleTextLog;
   import models.GameData;
   import models.constants.Const;
   import models.net.LoginSocketProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoginServerCmd extends SimpleCommand
   {
      
      public function LoginServerCmd()
      {
         super();
         SimpleTextLog.getIns().log("LoginServerCmd");
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         facade.registerProxy(new LoginSocketProxy(_loc2_.host,_loc2_.port));
         if(GameData.isTestLocal)
         {
            facade.sendNotification("cmdLoginInServer",null);
            facade.sendNotification(Const.NF_SERVER_RECONNECT,null);
         }
      }
   }
}

