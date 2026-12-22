package modules.backpack.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.backpack.model.BackpackProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropType;
   import modules.utils.prop.ItemPart;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BagMediator extends EventMediator
   {
      
      private var viewer:BagView = new BagView();
      
      private var bagType:int;
      
      private var proxy:BackpackProxy;
      
      public function BagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("BAG_EXTEND",onOpenBagHandler);
         proxy = facade.retrieveProxy("BackpackProxy") as BackpackProxy;
      }
      
      private function onOpenBagHandler(param1:MoonEvent) : void
      {
         proxy.bagExtend(param1.data);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var type:int;
         var data:Object;
         var propVo:PropVo;
         var itemVo:ItemVo;
         var e:MoonEvent = param1;
         if(e.type == "change")
         {
            facade.sendNotification("BAG_CHANGE_TAB",e.data);
            return;
         }
         type = int(e.data.type);
         switch(type)
         {
            case 1:
               itemVo = e.data.itemVo;
               var spirit:Boolean = ClickRoleHead.userVo.equipments.showNewEquip == 1;
               if((spirit && ItemPart.isRoleEquipByPart(itemVo.part)) || (!spirit && ItemPart.isRoleEquip2ByPart(itemVo.part)))
               {
                  viewer.alert(0,spirit ? "请切换到普通装备再穿戴" : "请切换到灵装再穿戴");
                  return;
               }
               if(proxy.checkOpenPet(e.data.itemVo))
               {
                  facade.sendNotification("CMD_PUT_ON_ITEM",{
                     "itemVo":e.data.itemVo,
                     "index":ClickRoleHead.index
                  },"backpack");
               }
               break;
            case 3:
               data = {
                  "itemVo":e.data.itemVo,
                  "count":1,
                  "index":0
               };
               propVo = ItemVoManager.getIns().getConfigVoById(data.itemVo.id) as PropVo;
               if(PropType.isOpenBox(propVo.propType) && UserModelManager.getIns().playerUserVo2)
               {
                  facade.sendNotification("OPEN_SELECT_USER",data);
               }
               else
               {
                  proxy.useItem(data);
               }
               break;
            case 2:
               proxy.sellItem({"itemVo":e.data.itemVo});
               break;
            case 22:
            case 23:
               itemVo = e.data.itemVo;
               Unify.lock({
                  "entityId":itemVo.entityId,
                  "type":itemVo.type
               },function(param1:Object):void
               {
                  viewer.checkLock(param1.equip);
               });
               break;
            case 5:
               if(e.data.itemVo.expiredTime == -1)
               {
                  viewer.alert(0,"永久时装不需要续费");
               }
               else
               {
                  facade.sendNotification("OPEN_RENEW",e.data.itemVo);
               }
               break;
            case 19:
               facade.sendNotification("OPEN_BATCH_MEDIATOR_BAG",e.data.itemVo);
               break;
            case 6:
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",{"type":"-1"},"gemResolve");
         }
      }

      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_ajsz")
         {
            proxy.openModule("keyboardSet",null,true);
         }
         else if(param1 == "btn_yjcs")
         {
            if(GameData.playerIsInTown)
            {
               proxy.openModule("warehouse",null,true);
            }
            else
            {
               proxy.alert(1115);
            }
         }
         else if(param1 == "btn_szhc")
         {
            proxy.openModule("fashion",null,true);
         }
         else if(param1 == "btn_ldl")
         {
            if(GameData.playerIsInTown)
            {
               proxy.openModule("stove",null,true);
            }
            else
            {
               proxy.alert(1115);
            }
         }
      }

      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","BAG_UPDATE_EQU"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               viewer.updateItem();
               break;
            case "BAG_UPDATE_EQU":
               viewer.updateEquipment();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("BAG_EXTEND",onOpenBagHandler);
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

