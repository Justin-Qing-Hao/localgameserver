package modules.title.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.title.model.TitleProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TitleListMediator extends EventMediator
   {
      
      private var viewer:TitleListView = new TitleListView();
      
      private var proxy:TitleProxy;
      
      public function TitleListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("TitleProxy") as TitleProxy;
         viewer.setData(proxy.data);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("SHOW_TITLE",param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            if(param1.getBody())
            {
               viewer.updateItem(param1.getBody(),param1.getType());
            }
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

