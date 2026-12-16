package modules.petWorldCup.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PwcGuessMediator extends EventMediator
   {
      
      private var viewer:PwcGuessView = new PwcGuessView();
      
      private var proxy:PetWorldCupProxy;
      
      public function PwcGuessMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWorldCupProxy") as PetWorldCupProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.guess(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GUESS","UPDATE_GUESS_DATA","CLOSE_PWC_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_PWC_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_GUESS":
               container.addChild(viewer);
               break;
            case "UPDATE_GUESS_DATA":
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

