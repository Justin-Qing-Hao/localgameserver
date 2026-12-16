package modules.petElf.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petElf.model.PetElfProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetElfBagMediator extends EventMediator
   {
      
      protected var viewer:PetElfBagView = new PetElfBagView();
      
      protected var proxy:PetElfProxy;
      
      public function PetElfBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetElfProxy") as PetElfProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("BAG_TO_VIEW",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BAG","VIEW_TO_BAG","SELECT_INDEX","UPDATE_PET_ELF"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_BAG":
               container.addChild(viewer);
               break;
            case "VIEW_TO_BAG":
               viewer.viewToBag(param1.getBody());
               break;
            case "SELECT_INDEX":
               viewer.updateIndex(param1.getBody());
               break;
            case "UPDATE_PET_ELF":
               viewer.updateBag();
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

