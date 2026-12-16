package modules.pvp2Match.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2WaitMediator extends EventMediator
   {
      
      private var viewer:Pvp2WaitView = new Pvp2WaitView();
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2WaitMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.matchCancel({});
      }
      
      protected function closeView() : void
      {
         viewer.stopTime();
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_WAIT","PVP_MATCH_START","PVP_TIME_CANCEL","onPVP2MatchBegin"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "PVP_MATCH_START":
               container.addChild(viewer);
               viewer.startTime();
               break;
            case "PVP_TIME_CANCEL":
               this.closeView();
               break;
            case "onPVP2MatchBegin":
               container.addChild(viewer);
               viewer.startTime();
               facade.sendNotification("ADD_ROOM");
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

