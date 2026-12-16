package modules.monsterCard.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MCBagMediator extends EventMediator
   {
      
      private var viewer:MCBagView = new MCBagView();
      
      public function MCBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("SELECT",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_RULE","UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MID_RULE":
               container.addChild(viewer);
               break;
            case "UPDATE":
               viewer.update();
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

