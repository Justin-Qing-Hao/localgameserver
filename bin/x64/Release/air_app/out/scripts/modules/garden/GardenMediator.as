package modules.garden
{
   import com.ywxgame.models.manager.UnionManager;
   import models.GameData;
   import modules.BasicMediator;
   import modules.garden.controller.PickCmd;
   import modules.garden.model.GardenProxy;
   import modules.garden.view.GardenBagMediator;
   import modules.garden.view.GardenListMediator;
   import modules.garden.view.GardenLogMediator;
   import modules.garden.view.GardenProtectSetMediator;
   import modules.garden.view.GardenSoilMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GardenMediator extends BasicMediator
   {
      
      private var viewer:GardenModule;
      
      private var proxy:GardenProxy;
      
      public function GardenMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GardenModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onChangeFriend);
         viewer.visible = false;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == "OPEN_BAG")
         {
            facade.sendNotification("CMD_CREATE_MODULE",1,"backpack");
         }
      }
      
      private function onChangeFriend(param1:MoonEvent) : void
      {
         proxy.hisGardenInfo(param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new GardenProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new GardenSoilMediator("GARDEN_SOIL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new GardenBagMediator("GARDEN_BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new GardenLogMediator("GARDEN_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new GardenListMediator("GARDEN_LIST_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new GardenProtectSetMediator("GARDEN_PROTECT_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_PICK",PickCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_shop":
               facade.sendNotification("CMD_CREATE_MODULE",13,"shop");
               break;
            case "btn_log":
               facade.sendNotification("GARDEN_LOG_OPEN");
               break;
            case "btn_list":
               if(UnionManager.getIns().myJob == 5)
               {
                  viewer.alert(1090);
                  return;
               }
               facade.sendNotification("GARDEN_LIST_OPEN");
               break;
            case "btn_return":
               proxy.hisGardenInfo({"uid":GameData.uid});
               break;
            case "btn_refresh":
               proxy.hisGardenInfo({"uid":GardenProxy.gardenSeverVo.uid});
               viewer.setRefreshTime();
               break;
            case "btn_energy":
               if(viewer.isMyGarden)
               {
                  facade.sendNotification("GARDEN_PROTECT_OPEN");
               }
               else
               {
                  viewer.alert(471,"请返回自己的药园去设置能量罩");
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_LIGHT_EFFECT","CMD_CREATE_MODULE","CMD_CLOSE_MODULE","UPDATE_GARDENINFO","scene.gardenHandler.getGardenSimpleInfo"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_LIGHT_EFFECT":
               viewer.removeCover();
               break;
            case "CMD_CREATE_MODULE":
               viewer.showHide(false);
               break;
            case "CMD_CLOSE_MODULE":
               viewer.showHide(true);
               break;
            case "UPDATE_GARDENINFO":
               viewer.visible = true;
               viewer.setTitle();
               break;
            case "scene.gardenHandler.getGardenSimpleInfo":
               viewer.setListData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("GardenProxy");
         facade.removeMediator("GARDEN_SOIL_MEDIATOR");
         facade.removeMediator("GARDEN_BAG_MEDIATOR");
         facade.removeMediator("GARDEN_LOG_MEDIATOR");
         facade.removeMediator("GARDEN_LIST_MEDIATOR");
         facade.removeMediator("GARDEN_PROTECT_MEDIATOR");
         facade.removeCommand("CMD_PICK");
      }
   }
}

