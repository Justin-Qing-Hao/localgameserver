package controllers
{
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SyncDropCmd extends SimpleCommand
   {
      
      public static var LOADING:Boolean = false;
      
      public static var _list:Array = [];
      
      private var bid:int;
      
      private var callBack:Object;
      
      private var _pick:Object = {};
      
      private var completed:Boolean;
      
      private var gotoTown:Boolean = false;
      
      private var gotoMenu:Boolean = false;
      
      public function SyncDropCmd()
      {
         super();
         "requestSync";
      }
      
      override public function execute(param1:INotification) : void
      {
         if(LOADING)
         {
            _list.push(param1);
            return;
         }
         var _loc2_:Object = param1.getBody();
         var _loc3_:RequestVO = new RequestVO("scene.copyHandler.syncDropInfo",_loc2_);
         _loc3_.callBackFunc = this.onSendComplete;
         _loc3_.alwaycallBackFunc = _loc2_.callBack;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onSendComplete(param1:Object) : void
      {
         facade.sendNotification(Const.NF_HIDE_LOADING_WAIT);
         LOADING = false;
         _list.shift();
         if(_list.length > 0)
         {
            execute(_list.shift());
         }
         if(param1.code == 200)
         {
            BattleModelManager.getIns().clearPick();
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo1);
            facade.sendNotification("nfPlayerInfoChange",UserModelManager.getIns().playerUserVo2);
         }
         else
         {
            param1;
         }
      }
   }
}

