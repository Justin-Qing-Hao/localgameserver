package modules.wishPool.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.wishPool.model.WishPoolProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WPWorldMediator extends EventMediator
   {
      
      private var viewer:WPWorldView = new WPWorldView();
      
      private var proxy:WishPoolProxy;
      
      public function WPWorldMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WishPoolProxy") as WishPoolProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.wish(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btn_reward")
         {
            viewer.openMyReward();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WP_WORLD","UPDATE_WISH","UPDATE_MY_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WP_WORLD":
               container.addChild(viewer);
               break;
            case "UPDATE_WISH":
               viewer.update();
               break;
            case "UPDATE_MY_REWARD":
               viewer.updateMyReward();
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

