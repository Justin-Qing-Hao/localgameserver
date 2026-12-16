package modules.stove.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StoveBagMediator extends EventMediator
   {
      
      private var viewer:StoveBagView = new StoveBagView();
      
      public function StoveBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"ITEM_FROM_BAG");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["REFRESH_BAG"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("REFRESH_BAG" === _loc2_)
         {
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

