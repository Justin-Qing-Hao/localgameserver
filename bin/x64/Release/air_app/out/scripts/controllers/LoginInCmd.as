package controllers
{
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.RecordUserVo;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import models.GameData;
   import models.constants.Const;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoginInCmd extends SimpleCommand
   {
      
      public function LoginInCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:RecordUserVo = null;
         var _loc2_:Object = param1.getBody();
         if(_loc2_ == null)
         {
            Debug.Log("数据为空");
            return;
         }
         if(_loc2_.code == 500)
         {
            if(_loc2_.ban)
            {
               CreateComponent.createAutoWarnBar(_loc2_.ban);
            }
            else
            {
               CreateComponent.createAutoWarnBar("无法正常连接，请刷新游戏重新再试",30);
            }
            GameData.isRightToken = false;
            return;
         }
         RecordUserManager.getIns().init(_loc2_.user);
         facade.sendNotification("nfGetPlayerInfoComplete");
         facade.sendNotification(Const.NF_HIDE_LOADING_WAIT);
         if(_loc2_.hasOwnProperty("isReconnect"))
         {
            _loc3_ = RecordUserManager.getIns().currentRecordVo;
            facade.sendNotification("cmdEnterRecord",_loc3_);
         }
      }
      
      protected function __onc(param1:Event) : void
      {
         SimpleTextLog.getIns().log("e",param1);
      }
      
      protected function __serr(param1:SecurityErrorEvent) : void
      {
         SimpleTextLog.getIns().log("e",param1);
      }
      
      protected function __ioerr(param1:IOErrorEvent) : void
      {
         SimpleTextLog.getIns().log("e",param1);
      }
   }
}

