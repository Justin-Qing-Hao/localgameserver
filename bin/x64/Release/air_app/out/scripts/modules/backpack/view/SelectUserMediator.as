package modules.backpack.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.backpack.model.BackpackProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SelectUserMediator extends EventMediator
   {
      
      private var viewer:SelectUserView = new SelectUserView();
      
      private var bagType:int;
      
      private var proxy:BackpackProxy;
      
      private var data:Object;
      
      public function SelectUserMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer = new SelectUserView();
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         data.index = _loc2_;
         proxy = facade.retrieveProxy("BackpackProxy") as BackpackProxy;
         proxy.useItem(data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT_USER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SELECT_USER" === _loc2_)
         {
            data = param1.getBody();
            container.addChild(viewer);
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

