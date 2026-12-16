package modules.chatPrivate
{
   import models.constants.Const;
   import modules.BasicMediator;
   import modules.chatPrivate.model.ChatPrivateProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChatPrivateMediator extends BasicMediator
   {
      
      private var _viewer:ChatPrivateModule;
      
      private var proxy:ChatPrivateProxy;
      
      public function ChatPrivateMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function onRegister() : void
      {
         initStartupCommand();
         _viewer = viewComponent as ChatPrivateModule;
         _viewer.backFunction = sendMessage;
         setListData();
      }
      
      private function sendMessage(param1:Object) : void
      {
         switch(param1.type)
         {
            case 1:
               proxy.setMessage(param1.data);
               break;
            case 2:
               facade.sendNotification(Const.UPDATE_CHAT_PRIVATE);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_min":
               removeMySelf();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
      }
      
      private function setListData() : void
      {
         var _loc1_:Array = [];
         while(proxy.hasNext())
         {
            _loc1_.push(proxy.getNext());
         }
         _viewer.setListData(_loc1_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["scene.userHandler.chat",Const.PUSH_CHAT_PRIVATE,"CLOSE_CHATPRI"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "scene.userHandler.chat":
               _viewer.setOutPutData(param1.getBody());
               break;
            case Const.PUSH_CHAT_PRIVATE:
               _viewer.setOutPutData(param1.getBody());
               break;
            case "CLOSE_CHATPRI":
               removeMySelf();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData)
         {
            proxy.setMessage(param1.localData);
            _viewer.visible = false;
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

