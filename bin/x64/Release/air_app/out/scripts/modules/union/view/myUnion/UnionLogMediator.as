package modules.union.view.myUnion
{
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionLogMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionLogView = new UnionLogView();
      
      public function UnionLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onDelete);
      }
      
      private function onDelete(param1:MoonEvent) : void
      {
         proxy.deleteMessage({"val":param1.data});
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            proxy.getLog({});
         }
         else if(param1.data == 1)
         {
            proxy.getLeaveMessage({});
         }
         if(param1.data == 2)
         {
            proxy.setLeaveMessage(param1.dataType);
         }
      }
      
      private function requestData() : void
      {
         proxy.getLog({});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_LOG_MEDIATOR","UPDATE_MESSAGE","CLOSE_VIEW","UPDATE_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_UNION_LOG_MEDIATOR":
               container.addChild(viewer);
               requestData();
               break;
            case "UPDATE_LIST":
               if(viewer.parent)
               {
                  viewer.setData();
               }
               break;
            case "UPDATE_MESSAGE":
               viewer.updateMessage();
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

