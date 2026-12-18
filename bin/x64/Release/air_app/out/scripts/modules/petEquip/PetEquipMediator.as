package modules.petEquip
{
   import models.vo.players.ItemVo;
   import modules.BasicMediator;
   import modules.petEquip.model.PetEquipProxy;
   import modules.petEquip.view.AdvanceMediator;
   import modules.petEquip.view.InlayMediator;
   import modules.petEquip.view.StrongMediator;
   import modules.petEquip.view.WashMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetEquipMediator extends BasicMediator
   {
      
      private var viewer:PetEquipModule;
      
      private var itemVo:ItemVo;
      
      private var proxy:PetEquipProxy;
      
      public function PetEquipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetEquipModule;
         viewer.newAddEventListener("change",onChange);
         viewer.newAddEventListener("update",onUpdate);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         PetEquipModule.hideSeal();
         facade.sendNotification("CLOSE_PET_REFINE_VIEW");
         if(param1.data == 4)
         {
            PetEquipModule.showSeal(viewer,itemVo);
            return;
         }
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_STRONG_MEDIATOR");
               break;
            case 1:
               facade.sendNotification("OPEN_ADVANCE_MEDIATOR");
               break;
            case 2:
               facade.sendNotification("OPEN_WASH_MEDIATOR");
               break;
            case 3:
               facade.sendNotification("OPEN_INLAY_MEDIATOR");
         }
         facade.sendNotification("UPDATE_ITEM_DATA",itemVo);
      }
      
      private function onUpdate(param1:MoonEvent) : void
      {
         itemVo = param1.data as ItemVo;
         if(viewer.sealing) PetEquipModule.showSeal(viewer,itemVo);
         facade.sendNotification("UPDATE_ITEM_DATA",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM_DATA" === _loc2_)
         {
            itemVo = ItemVo(param1.getBody());
            viewer.updateItemVo(itemVo);
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         itemVo = param1.localData.itemVo as ItemVo;
         viewer.initTabbar();
         viewer.initLeftTabbar(param1.localData.itemVos,itemVo);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PetEquipProxy("PetEquipProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new StrongMediator("STRONG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new WashMediator("WASH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new AdvanceMediator("ADVANCE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new InlayMediator("INLAY_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function onRemove() : void
      {
         PetEquipModule.hideSeal();
         facade.sendNotification("FROM_PET_REFINE_UPDATE",viewer.itemVos);
         facade.removeProxy("PetEquipProxy");
         facade.removeMediator("STRONG_MEDIATOR");
         facade.removeMediator("WASH_MEDIATOR");
         facade.removeMediator("ADVANCE_MEDIATOR");
         facade.removeMediator("INLAY_MEDIATOR");
         facade.removeCommand("CMD_ITEM_TRANSPOND");
         viewer.newRemoveEventListener("event-click",onChange);
      }
   }
}

