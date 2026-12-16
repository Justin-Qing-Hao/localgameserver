package modules.game45.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.game45.model.Game45Proxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameTaskMediator extends EventMediator
   {
      
      private var viewer:GameTaskView = new GameTaskView();
      
      private var proxy:Game45Proxy;
      
      public function GameTaskMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("Game45Proxy") as Game45Proxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("id"))
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            proxy.openModule(_loc2_.open,_loc2_.param,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GAME_TASK","UPDATE_TASK_NAVIGATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_GAME_TASK":
               container.addChild(viewer);
               viewer.setData();
               break;
            case "UPDATE_TASK_NAVIGATE":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            viewer.removeFromParent();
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

