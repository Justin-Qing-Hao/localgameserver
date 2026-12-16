package modules.magicWeapon.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicContentMediator extends EventMediator
   {
      
      private var viewer:MagicContentView = new MagicContentView();
      
      public function MagicContentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         Unify.openModule("propExchange",param1.data);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:MagicWeaponProxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
         if(param1.data.type == "COMPOSE")
         {
            _loc3_ = {
               "magicWeaponId":param1.data.id,
               "index":ClickRoleHead.index
            };
            _loc4_.compose(_loc3_);
         }
         else if(param1.data.type == "UPGRADE")
         {
            _loc3_ = {"entityId":param1.data.id};
            _loc4_.upgrade(_loc3_);
         }
         else if(param1.data.type == "ADVANCE")
         {
            _loc3_ = {"entityId":param1.data.id};
            _loc2_ = viewer.getItemVo().index;
            if(!_loc4_.checkIsDo({
               "entityId":viewer.getItemVo().entityId,
               "index":_loc2_
            }))
            {
               return;
            }
            _loc4_.advance(_loc3_);
         }
         else if(param1.data.type == "CMD_PUT_ON_ITEM")
         {
            _loc4_.equipPutOn({
               "itemVo":param1.data.itemVo,
               "index":ClickRoleHead.index
            });
         }
         else if(param1.data.type == "CMD_PUT_DOWN_ITEM")
         {
            _loc4_.equipPutDown({
               "itemVo":param1.data.itemVo,
               "index":ClickRoleHead.index
            });
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var param:Object;
         var btnName:String = param1;
         var proxy:MagicWeaponProxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
         if(btnName == "btnMoneyUp")
         {
            param = {
               "entityId":viewer.moneyUpgradeData.id,
               "type":1
            };
            proxy.againSure(0,viewer.moneyUpgradeData.tip).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.upgrade(param);
               };
            })();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_DATA","UPDATE_ITEM","UPDATE_ITEMVO","scene.itemHandler.propExchange","UPDATE_SHOP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               _loc2_ = param1.getType();
               if(_loc2_ == "CMD_PUT_DOWN_ITEM" || _loc2_ == "CMD_PUT_ON_ITEM")
               {
                  viewer.putOnDown();
               }
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
               break;
            case "scene.itemHandler.propExchange":
            case "UPDATE_SHOP":
               viewer.updateProp();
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

