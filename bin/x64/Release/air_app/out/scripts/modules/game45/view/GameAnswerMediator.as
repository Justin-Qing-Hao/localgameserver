package modules.game45.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.game45.model.Game45Proxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameAnswerMediator extends EventMediator
   {
      
      private var viewer:GameAnswerView = new GameAnswerView();
      
      private var proxy:Game45Proxy;
      
      public function GameAnswerMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("Game45Proxy") as Game45Proxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.choose(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GAME_ANSWER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_GAME_ANSWER" === _loc2_)
         {
            container.addChild(viewer);
            this.viewer.update();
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

