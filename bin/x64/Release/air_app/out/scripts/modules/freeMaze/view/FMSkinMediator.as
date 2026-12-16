package modules.freeMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.freeMaze.model.FMProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMSkinMediator extends EventMediator
   {
      
      private var viewer:FMSkinView = new FMSkinView();
      
      private var proxy:FMProxy;
      
      public function FMSkinMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            viewer.removeFromParent();
            facade.sendNotification("save data");
         }
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.rank(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SKIN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SKIN" === _loc2_)
         {
            container.addChild(viewer);
            viewer.updata();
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

