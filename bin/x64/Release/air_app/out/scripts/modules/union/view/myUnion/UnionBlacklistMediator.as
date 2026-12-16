package modules.union.view.myUnion
{
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionBlacklistMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionBlacklistView = new UnionBlacklistView();
      
      public function UnionBlacklistMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function requestData() : void
      {
         proxy.blackList({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.blackListApply(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["GET_BLACK_LIST","CLOSE_VIEW","OPEN_BLACKLIST_MEDIATOR","UPDATE_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_BLACKLIST_MEDIATOR":
               container.addChild(viewer);
               requestData();
               break;
            case "GET_BLACK_LIST":
               viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

