package modules.petQualityUp.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petQualityUp.model.PetQualityUpProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetListMediator extends EventMediator
   {
      
      private var viewer:PetListView = new PetListView();
      
      private var proxy:PetQualityUpProxy;
      
      public function PetListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         proxy = facade.retrieveProxy("PetQualityUpProxy") as PetQualityUpProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_SELECT_PET",param1.data,"FROM_MYSELF");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_PET","SEND_PET_FACTORY","SEND_PET_HOME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_PET":
            case "SEND_PET_FACTORY":
            case "SEND_PET_HOME":
               break;
            default:
               return;
         }
         viewer.update();
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

