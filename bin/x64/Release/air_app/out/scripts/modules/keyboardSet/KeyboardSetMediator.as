package modules.keyboardSet
{
   import com.ywxgame.models.manager.SeverStoreManager;
   import controllers.ClickRoleHead;
   import models.constants.Const;
   import models.vo.RequestVO;
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class KeyboardSetMediator extends BasicMediator
   {
      
      private var viewer:KeyboardSetModule;
      
      public function KeyboardSetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as KeyboardSetModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:String = viewer.isDsType ? "setKeyboard_ds" : "setKeyboard";
         var _loc2_:Object = {"key":SeverStoreManager.getIns().getKeyComplete(_loc3_)};
         _loc2_.value = param1.data;
         var _loc4_:RequestVO = new RequestVO("scene.userHandler.saveClientStore",_loc2_);
         facade.sendNotification("cmdRequestServer",_loc4_);
         facade.sendNotification(Const.NF_CHANGE_SKILL,ClickRoleHead.userVo);
         if(viewer.isDsType)
         {
            SeverStoreManager.getIns().dsKeyBoard = _loc2_.value;
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ROLE_HEAD" === _loc2_)
         {
            viewer.clearData();
            viewer.updateItem();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ROLE_HEAD"];
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

