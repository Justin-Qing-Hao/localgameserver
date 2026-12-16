package modules.jumpOneJump.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.jumpOneJump.model.JOJProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JOJGameMediator extends EventMediator
   {
      
      private var viewer:JOJGameView = new JOJGameView();
      
      private var proxy:JOJProxy;
      
      public function JOJGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("JOJProxy") as JOJProxy;
         viewer.newAddEventListener("complete",onComplete);
      }
      
      private function onComplete(param1:MoonEvent) : void
      {
         proxy.complete({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_JOJGAME","CLOSE_SHOW_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_JOJGAME":
               container.addChild(viewer);
               viewer.restart();
               break;
            case "CLOSE_SHOW_ITEM":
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

