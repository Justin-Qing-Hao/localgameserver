package modules.refine
{
   import com.ywxgame.models.manager.FightPowerManager;
   import modules.BasicMediator;
   import modules.refine.controller.ItemTranspondCmd;
   import modules.refine.model.RefineProxy;
   import modules.refine.view.AdvanceMediator;
   import modules.refine.view.BagMediator;
   import modules.refine.view.ExtractMediator;
   import modules.refine.view.InheritMediator;
   import modules.refine.view.InlayMediator;
   import modules.refine.view.RecastMediator;
   import modules.refine.view.StrongMediator;
   import modules.refine.view.WashMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RefineMediator extends BasicMediator
   {
      
      private var viewer:RefineModule;
      
      public function RefineMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RefineModule;
         viewer.newAddEventListener("change",onChange);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_help")
         {
            return;
         }
         facade.sendNotification("CLOSE_VIEW");
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_MODULE":
               facade.sendNotification("CLOSE_VIEW");
               removeMySelf();
               break;
            case "UPDATE_ITEM":
               this.viewer.updateRed();
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_STRONG_MEDIATOR",param1.data);
               break;
            case 1:
               facade.sendNotification("OPEN_ADVANCE_MEDIATOR",param1.data);
               break;
            case 2:
               facade.sendNotification("OPEN_WASH_MEDIATOR",param1.data);
               break;
            case 3:
               facade.sendNotification("OPEN_INLAY_MEDIATOR",param1.data);
               break;
            case 4:
               facade.sendNotification("OPEN_RECAST_MEDIATOR",param1.data);
         }
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"TYPE_REFINE");
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new RefineProxy("RefineProxy"));
         facade.registerMediator(new StrongMediator("STRONG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new WashMediator("WASH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new AdvanceMediator("ADVANCE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new InlayMediator("INLAY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RecastMediator("RECAST_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ExtractMediator("EXTRACT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new InheritMediator("INHERIT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new BagMediator("REFINE_BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_ITEM_TRANSPOND",ItemTranspondCmd);
      }
      
      override public function onRemove() : void
      {
         FightPowerManager.getIns().getFightPower(null);
         facade.removeProxy("RefineProxy");
         facade.removeMediator("STRONG_MEDIATOR");
         facade.removeMediator("WASH_MEDIATOR");
         facade.removeMediator("ADVANCE_MEDIATOR");
         facade.removeMediator("INLAY_MEDIATOR");
         facade.removeMediator("RECAST_MEDIATOR");
         facade.removeMediator("EXTRACT_MEDIATOR");
         facade.removeMediator("INHERIT_MEDIATOR");
         facade.removeMediator("REFINE_BAG_MEDIATOR");
         facade.removeCommand("CMD_ITEM_TRANSPOND");
         viewer.newRemoveEventListener("event-click",onChange);
      }
   }
}

