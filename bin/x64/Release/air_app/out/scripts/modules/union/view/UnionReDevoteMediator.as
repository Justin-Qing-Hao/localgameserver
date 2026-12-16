package modules.union.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionReDevoteMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionReDevoteView = new UnionReDevoteView();
      
      public function UnionReDevoteMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.reDevote(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_REDEVOTE_MEDIATOR","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UNION_REDEVOTE_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_MONEY":
               viewer.updateMoney();
               viewer.updateItem();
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

