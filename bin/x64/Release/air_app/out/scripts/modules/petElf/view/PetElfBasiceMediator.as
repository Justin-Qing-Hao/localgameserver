package modules.petElf.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petElf.model.PetElfProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetElfBasiceMediator extends EventMediator
   {
      
      protected var viewer:PetElfBasiceView;
      
      protected var proxy:PetElfProxy;
      
      protected var listNames:Array = [];
      
      public function PetElfBasiceMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetElfProxy") as PetElfProxy;
         viewer.newAddEventListener("remove",viewToBag);
         this.setListNames();
      }
      
      protected function viewToBag(param1:MoonEvent) : void
      {
         facade.sendNotification("VIEW_TO_BAG",param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      protected function setListNames() : void
      {
         listNames = ["CLOSE_VIEW_PET_ELF","BAG_TO_VIEW","UPDATE_PET_ELF"];
      }
      
      override public function listNotificationInterests() : Array
      {
         return listNames;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW_PET_ELF":
               if(viewer.parent)
               {
                  viewer.removeFromParent();
               }
               break;
            case "OPEN_STRONG":
            case "OPEN_EVOLVE":
            case "OPEN_REBIRTH":
            case "OPEN_FREE":
               container.addChild(viewer);
               break;
            case "BAG_TO_VIEW":
               if(viewer.parent)
               {
                  viewer.bagToView(param1.getBody());
               }
               break;
            case "UPDATE_PET_ELF":
               if(viewer.parent)
               {
                  viewer.serverToUpdate(param1.getBody());
               }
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

