package modules.chat.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chat.model.ChatProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class InputMediator extends EventMediator
   {
      
      private var viewer:InputView = new InputView();
      
      private var bagType:int;
      
      public function InputMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("complete",sendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnSend")
         {
            sendMessage();
         }
      }
      
      protected function sendMessage(param1:* = null) : void
      {
         var _loc4_:ChatProxy = facade.retrieveProxy("ChatProxy") as ChatProxy;
         var _loc2_:int = 5;
         var _loc3_:int = int(_loc4_.getTimerCountDown("InputMediator",_loc2_).time);
         if(_loc3_ == _loc2_)
         {
            _loc4_.sendChatMessage(viewer.text);
         }
         else
         {
            _loc4_.alert(0,"等待" + _loc3_ + "秒后可发信息");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         param1.getName();
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

