package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PwcPkAreaMediator extends EventMediator
   {
      
      private var viewer:PwcPkAreaView = new PwcPkAreaView();
      
      private var proxy:PetWorldCupProxy;
      
      public function PwcPkAreaMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWorldCupProxy") as PetWorldCupProxy;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.guess(param1.data);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.pkAreaData({"area":param1.data});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PWC_PKAREA","UPDATE_PK_DATA","CLOSE_PWC_VIEW","UPDATE_GUESS_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_PWC_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_PWC_PKAREA":
               PwcManager.getIns().isFinal = false;
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_PK_DATA":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
               }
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

