package modules.petHorse.view
{
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.petHorse.model.PetHorseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHAbagMediator extends EventMediator
   {
      
      protected var viewer:PHAbagView;
      
      protected var list:Array;
      
      protected var proxy:PetHorseProxy;
      
      protected var data:Object;
      
      public function PHAbagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:PropVo = null;
         data = param1.data;
         if(param1.type == "event-click")
         {
            if(data.type == 4)
            {
               _loc3_ = viewer.getItemVoById(data.id);
               if(_loc3_)
               {
                  _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc3_.id) as PropVo;
                  if(_loc2_.propType == 1707)
                  {
                     facade.sendNotification("OPEN_BATCH_MEDIATOR",{
                        "itemVo":_loc3_,
                        "data":data
                     });
                     return;
                  }
                  if(_loc2_.propType == 1713)
                  {
                     facade.sendNotification("OPEN_SEX");
                     return;
                  }
               }
               this.useItem();
            }
            else if(data.type != 1)
            {
               facade.sendNotification("OPEN_PH_ZZEAT_MEDIATOR");
            }
         }
      }
      
      protected function useItem() : void
      {
         proxy.useItem(data);
      }
      
      override public function onRegister() : void
      {
         proxy = facade.retrieveProxy("PetHorseProxy") as PetHorseProxy;
      }
      
      protected function writeList() : void
      {
         list = ["UPDATE_ITEM","CLOSE_VIEW","PET_CHANGE","PET_UPDATE","NF_UPDATE_BAG","NF_REFRESH_BAG"];
      }
      
      override public function listNotificationInterests() : Array
      {
         writeList();
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "PET_UPDATE":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
               break;
            case "NF_UPDATE_BAG":
               if(viewer.parent)
               {
                  viewer.setBagData(param1.getBody());
               }
               break;
            case "NF_REFRESH_BAG":
               if(viewer.parent)
               {
                  viewer.refreshBag();
               }
               break;
            case "OPEN_PH_ATTRIBUTE_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "OPEN_PH_EQUIP_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "OPEN_PH_SKILL_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "OPEN_PH_RENAME_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "OPEN_PH_MAIN_SKILL_UP_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
               break;
            case "PET_CHANGE":
               viewer.setData(param1.getBody());
               break;
            case "OPEN_PH_TRAIN_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItem();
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

