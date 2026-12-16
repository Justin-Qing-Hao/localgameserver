package modules.collect
{
   import com.ywxgame.models.manager.CollectManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import modules.BasicMediator;
   import modules.collect.controller.PhotoShowCmd;
   import modules.collect.model.CollectProxy;
   import modules.collect.view.CollectPhotoMediator;
   import modules.collect.view.CollectSelectPetMediator;
   import modules.collect.view.CollectSelectPropMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CollectMediator extends BasicMediator
   {
      
      private var viewer:CollectModule;
      
      private var proxy:CollectProxy;
      
      public function CollectMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CollectModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            facade.sendNotification("CLOSE_VIEW");
         }
         else
         {
            facade.sendNotification("OPEN_CS_PHOTO");
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = Number(param1.dataType);
         switch(param1.data)
         {
            case "btn_add":
               if(PetHorseManager.getIns().getPetNames().length == 0)
               {
                  viewer.alert(603);
                  return;
               }
               facade.sendNotification("OPEN_CS_PROP");
               break;
            case "btn_get":
               proxy.collectReward({
                  "pos":_loc3_,
                  "double":0
               });
               break;
            case "btn_double":
               proxy.collectReward({
                  "pos":_loc3_,
                  "double":1
               });
               break;
            case "btn_return":
               proxy.removeData({"pos":_loc3_});
               break;
            case "btn_reGo":
               _loc2_ = CollectManager.getIns().collectData[_loc3_];
               if(PetHorseManager.getIns().getPetInfoVoByEntityId(_loc2_.petEntityId))
               {
                  facade.sendNotification("SELECT_OLD",_loc3_);
               }
               else
               {
                  facade.sendNotification("OPEN_CS_PROP");
                  viewer.alert(607);
               }
               break;
            case "btn_removeCd":
               proxy.collectFinishTicket({"pos":_loc3_});
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CollectProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CollectSelectPropMediator("CS_PROP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CollectSelectPetMediator("CS_PET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CollectPhotoMediator("CS_PHOTO_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_SHOW_PHOTO",PhotoShowCmd);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_COLLECT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_COLLECT" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onChange);
         viewer.newRemoveEventListener("change",onChange);
         facade.removeProxy("CollectProxy");
         facade.removeMediator("CS_PROP_MEDIATOR");
         facade.removeMediator("CS_PET_MEDIATOR");
         facade.removeMediator("CS_PHOTO_MEDIATOR");
         facade.removeCommand("CMD_SHOW_PHOTO");
      }
   }
}

