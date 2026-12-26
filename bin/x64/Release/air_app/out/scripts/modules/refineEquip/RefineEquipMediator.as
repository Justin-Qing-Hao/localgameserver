package modules.refineEquip
{
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.MovieClip;
   import modules.BasicMediator;
   import modules.refineEquip.controller.REItemTranspondCmd;
   import modules.refineEquip.model.REProxy;
   import modules.refineEquip.view.REBagMediator;
   import modules.refineEquip.view.RECoreLevelMediator;
   import modules.refineEquip.view.RECoreStarMediator;
   import modules.refineEquip.view.REGemStrongMediator;
   import modules.refineEquip.view.REInheritMediator;
   import modules.refineEquip.view.REInlayMediator;
   import modules.refineEquip.view.REMakeMediator;
   import modules.refineEquip.view.REStrongMediator;
   import modules.refineEquip.view.REWashMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;

   public class RefineEquipMediator extends BasicMediator
   {

      private var viewer:RefineEquipModule;

      public function RefineEquipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RefineEquipModule;
         viewer.newAddEventListener("change",onChange);
      }

      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_help")
         {
            return;
         }
         if(param1 == "refine")
         {
            Unify.openModule("refine",null,true);
            return;
         }
         facade.sendNotification("CLOSE_VIEW_2");
         super.buttonHandler(param1);
      }

      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_VIEW");
         nameList.push("UPDATE_RED");
      }

      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_MODULE":
               facade.sendNotification("CLOSE_VIEW_2");
               removeMySelf();
               break;
            case "UPDATE_ITEM":
            case "UPDATE_VIEW":
            case "UPDATE_RED":
               this.viewer.updateRed();
         }
      }

      private function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW_2");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_STRONG_MEDIATOR",param1.data);
               break;
            case 1:
               facade.sendNotification("OPEN_MAKE_MEDIATOR",param1.data);
               break;
            case 2:
               facade.sendNotification("OPEN_WASH_MEDIATOR",param1.data);
               break;
            case 3:
               facade.sendNotification("OPEN_INHERIT_MEDIATOR",param1.data);
               break;
            case 4:
               facade.sendNotification("OPEN_INLAY_MEDIATOR",param1.data);
         }
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"TYPE_REFINE");
      }

      override protected function renderComplete() : void
      {
         super.renderComplete();
         facade.registerProxy(new REProxy("RefineProxy"));
         var _loc1_:MovieClip = viewComponent.container;
         facade.registerMediator(new REStrongMediator("STRONG_MEDIATOR",_loc1_,moduleName));
         facade.registerMediator(new REWashMediator("WASH_MEDIATOR",_loc1_,moduleName));
         facade.registerMediator(new REMakeMediator("MAKE_MEDIATOR",_loc1_,moduleName));
         facade.registerMediator(new REInlayMediator("INLAY_MEDIATOR",_loc1_,moduleName));
         facade.registerMediator(new REGemStrongMediator("GEM_STRONG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RECoreLevelMediator("CORE_LEVEL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RECoreStarMediator("CORE_STAR_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new REInheritMediator("INHERIT_MEDIATOR",_loc1_,moduleName));
         facade.registerMediator(new REBagMediator("REFINE_BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_ITEM_TRANSPOND",REItemTranspondCmd);
      }

      override public function onRemove() : void
      {
         FightPowerManager.getIns().getFightPower(null);
         facade.removeProxy("RefineProxy");
         facade.removeMediator("STRONG_MEDIATOR");
         facade.removeMediator("WASH_MEDIATOR");
         facade.removeMediator("MAKE_MEDIATOR");
         facade.removeMediator("INLAY_MEDIATOR");
         facade.removeMediator("GEM_STRONG_MEDIATOR");
         facade.removeMediator("CORE_LEVEL_MEDIATOR");
         facade.removeMediator("CORE_STAR_MEDIATOR");
         facade.removeMediator("INHERIT_MEDIATOR");
         facade.removeMediator("REFINE_BAG_MEDIATOR");
         facade.removeCommand("CMD_ITEM_TRANSPOND");
         viewer.newRemoveEventListener("change",onChange);
      }
   }
}
