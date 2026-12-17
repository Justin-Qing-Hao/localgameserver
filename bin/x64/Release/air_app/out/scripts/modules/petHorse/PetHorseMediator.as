package modules.petHorse
{
   import com.ywxgame.models.manager.EventManager;
   import modules.BasicMediator;
   import modules.petHorse.controller.SelectBagCmd;
   import modules.petHorse.model.PetHorseProxy;
   import modules.petHorse.view.PHAttributeMediator;
   import modules.petHorse.view.PHBatchMediator;
   import modules.petHorse.view.PHChangeSexMediator;
   import modules.petHorse.view.PHEquipMediator;
   import modules.petHorse.view.PHFacadeMediator;
   import modules.petHorse.view.PHMainSkillUpMediator;
   import modules.petHorse.view.PHRenameMediator;
   import modules.petHorse.view.PHSkillMediator;
   import modules.petHorse.view.PHSuperMediator;
   import modules.petHorse.view.PHTrainMediator;
   import modules.petHorse.view.PHZzEatMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetHorseMediator extends BasicMediator
   {
      
      private var viewer:PetHorseModule;
      
      private var proxy:PetHorseProxy;
      
      public function PetHorseMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetHorseModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("PET_FIGHT_REST",onSendMessage);
         viewer.newAddEventListener("PET_HORSE_SWITCH",onSendMessage);
         viewer.newAddEventListener("OPEN_JH",onSendMessage);
         viewer.newAddEventListener("OPEN_SEX",onSendMessage);
         viewer.newAddEventListener("remove",onSendMessage);
         EventManager.on("update pet",viewer.updatePet);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PetHorseProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_SELECT_BAG",SelectBagCmd);
         facade.registerMediator(new PHAttributeMediator("PH_ATTRIBUTE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHEquipMediator("PH_EQUIP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHSkillMediator("PH_SKILL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHRenameMediator("PH_RENAME_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHMainSkillUpMediator("PH_MAIN_SKILL_UP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHTrainMediator("PH_TRAIN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHSuperMediator("PH_SUPER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHZzEatMediator("PH_ZZEAT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHBatchMediator("PH_BATCH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHFacadeMediator("PH_FACE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PHChangeSexMediator("PH_CHANGE_SEX_MEDIATOR",viewComponent,moduleName));
         setTwoHead();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:String = null;
         if(param1.type == "change")
         {
            facade.sendNotification("PET_CHANGE",param1.data);
            return;
         }
         if(param1.type == "PET_FIGHT_REST")
         {
            _loc3_ = int(param1.data.type);
            _loc2_ = param1.data.pet;
            if(_loc3_ == 0)
            {
               proxy.goFight(_loc2_);
            }
            else
            {
               proxy.goRest(_loc2_);
            }
            return;
         }
         if(param1.type == "PET_HORSE_SWITCH")
         {
            proxy.requestForm(viewer.data);
            return;
         }
         if(param1.type == "OPEN_JH")
         {
            this.openJinHua(param1.data.type);
            return;
         }
         if(param1.type == "OPEN_SEX")
         {
            this.openSex();
            return;
         }
         if(param1.type == "remove")
         {
            proxy.equipPutdown(param1.data);
            return;
         }
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               _loc4_ = "OPEN_PH_ATTRIBUTE_MEDIATOR";
               break;
            case 1:
               _loc4_ = "OPEN_PH_SKILL_MEDIATOR";
               break;
            case 2:
               _loc4_ = "OPEN_PH_EQUIP_MEDIATOR";
               break;
            case 3:
               _loc4_ = "OPEN_PH_TRAIN_MEDIATOR";
         }
         facade.sendNotification(_loc4_);
         facade.sendNotification("CMD_SELECT_BAG",null,_loc4_);
      }
      
      private function openSex() : void
      {
         facade.sendNotification("OPEN_PH_CHANGE_SEX_MEDIATOR",viewer.data);
      }
      
      private function openJinHua(param1:int) : void
      {
         if(param1 == 0)
         {
            proxy.evolve(viewer.data);
         }
         else if(param1 == 1)
         {
            if(viewer.isPet)
            {
               facade.sendNotification("OPEN_PH_SUPER_MEDIATOR",viewer.data);
            }
            else
            {
               proxy.alert(630);
            }
         }
         else if(param1 == 2)
         {
            facade.sendNotification("OPEN_PH_FACE_MEDIATOR",viewer.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PET_UPDATE","UPDATE_FACADE","UPDATE_ITEM","PET_FREE","CLOSE_MODULE","OPEN_SEX","UPDATE_PET_BADGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "PET_UPDATE":
            case "UPDATE_FACADE":
               viewer.updateItem();
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateFightStatus();
                  viewer.updatePet();
               }
               break;
            case "PET_FREE":
               viewer.updateFree();
               break;
            case "OPEN_SEX":
               this.openSex();
               break;
            case "CLOSE_MODULE":
               removeMySelf();
               break;
            case "UPDATE_PET_BADGE":
               if(viewer.parent)
               {
                  viewer.updatePetBadge();
               }
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btnXh":
               proxy.requestForm(viewer.data);
               break;
            case "btnHeti":
               proxy.startHeti(viewer.data);
               break;
            case "btnFree":
               if(!viewer.hasEquip)
               {
                  proxy.free(viewer.data);
               }
               else
               {
                  viewer.alert(318);
               }
               break;
            case "btnRename":
               facade.sendNotification("OPEN_PH_RENAME_MEDIATOR");
         }
      }
      
      override public function onRemove() : void
      {
         EventManager.off("update pet",viewer.updatePet);
         facade.sendNotification("CMD_PET_CHANGE");
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("PET_FIGHT_REST",onSendMessage);
         viewer.newRemoveEventListener("PET_HORSE_SWITCH",onSendMessage);
         viewer.newRemoveEventListener("OPEN_JH",onSendMessage);
         viewer.newRemoveEventListener("OPEN_SEX",onSendMessage);
         facade.removeMediator("PH_ATTRIBUTE_MEDIATOR");
         facade.removeMediator("PH_EQUIP_MEDIATOR");
         facade.removeMediator("PH_SKILL_MEDIATOR");
         facade.removeMediator("PH_RENAME_MEDIATOR");
         facade.removeMediator("PH_MAIN_SKILL_UP_MEDIATOR");
         facade.removeMediator("PH_TRAIN_MEDIATOR");
         facade.removeMediator("PH_SUPER_MEDIATOR");
         facade.removeMediator("PH_ZZEAT_MEDIATOR");
         facade.removeMediator("PH_BATCH_MEDIATOR");
         facade.removeMediator("PH_FACE_MEDIATOR");
         facade.removeMediator("PH_CHANGE_SEX_MEDIATOR");
      }
   }
}

