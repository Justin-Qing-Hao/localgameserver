package modules.petElf
{
   import modules.BasicMediator;
   import modules.petElf.model.PetElfProxy;
   import modules.petElf.view.PetElfBagMediator;
   import modules.petElf.view.PetElfEvolveMediator;
   import modules.petElf.view.PetElfFreeMediator;
   import modules.petElf.view.PetElfRebirthMediator;
   import modules.petElf.view.PetElfStrongMediator;
   import org.moon.event.MoonEvent;
   
   public class PetElfMediator extends BasicMediator
   {
      
      private var viewer:PetElfModule;
      
      public function PetElfMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetElfModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW_PET_ELF");
         PetElfProxy.tabbarIndex = Number(param1.data);
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_STRONG");
               break;
            case 1:
               facade.sendNotification("OPEN_EVOLVE");
               break;
            case 2:
               facade.sendNotification("OPEN_REBIRTH");
               break;
            case 3:
               facade.sendNotification("OPEN_FREE");
         }
         facade.sendNotification("SELECT_INDEX",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new PetElfProxy());
         facade.registerMediator(new PetElfBagMediator("MED_BAG",viewComponent,moduleName));
         facade.registerMediator(new PetElfStrongMediator("MED_STRONG",viewComponent,moduleName));
         facade.registerMediator(new PetElfRebirthMediator("MED_REBIRTH",viewComponent,moduleName));
         facade.registerMediator(new PetElfFreeMediator("MED_FREE",viewComponent,moduleName));
         facade.registerMediator(new PetElfEvolveMediator("MED_EVOLVE",viewComponent,moduleName));
         facade.sendNotification("OPEN_BAG");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW_PET_ELF");
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("MED_BAG");
         facade.removeMediator("MED_STRONG");
         facade.removeMediator("MED_EVOLVE");
         facade.removeMediator("MED_REBIRTH");
         facade.removeMediator("MED_FREE");
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_BAG");
      }
   }
}

