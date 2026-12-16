package modules.magicWeapon.view
{
   import com.ywxgame.models.manager.MagicweaponManager;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicRuneMediator extends EventMediator
   {
      
      private var viewer:MagicRuneView = new MagicRuneView();
      
      private var bagType:int;
      
      private var proxy:MagicWeaponProxy;
      
      public function MagicRuneMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("change",onChange);
         viewer.newAddEventListener("remove",onRemoveRune);
         viewer.newAddEventListener("CALL_WASH_ITEMVO",onCallWash);
         viewer.newAddEventListener("BAG_EXTEND",onBagExtend);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_yjcs")
         {
            facade.sendNotification("CMD_SELL_MORE_ITEM",{
               "tipId":657,
               "total":CommonConfig.runeSell,
               "type":"rune"
            });
         }
      }
      
      protected function onRemoveRune(param1:MoonEvent) : void
      {
         proxy.runeUninlay(param1.data);
      }
      
      protected function onBagExtend(param1:MoonEvent) : void
      {
         proxy.bagExtend(param1.data);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_WASH",param1.data);
      }
      
      protected function onCallWash(param1:*) : void
      {
         facade.sendNotification("CALL_WASH_ITEMVO",param1.data);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = null;
         var _loc5_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Object = param1.data;
         if(_loc4_.type == 1)
         {
            _loc2_ = viewer.getItemVo();
            if(_loc2_ == null)
            {
               viewer.alert(0,"法宝未合成");
               return;
            }
            if(viewer.hole == 0)
            {
               viewer.alert(653,"未开启");
               return;
            }
            _loc5_ = _loc4_.itemVo;
            _loc6_ = MagicweaponManager.getIns().getInlayEmptyPos(_loc2_);
            _loc3_ = {
               "entityId":_loc2_.entityId,
               "runeEntityId":_loc5_.entityId,
               "i":_loc4_.i
            };
            proxy.runeInlay(_loc3_);
         }
         else if(_loc4_.type == 2)
         {
            proxy.sellItem(_loc4_);
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         facade.sendNotification("CMD_PUT_DOWN_ITEM",{
            "prop":param1.data.prop,
            "index":_loc2_
         },"backpack");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_DATA","CLOSE_VIEW","UPDATE_ITEM","UPDATE_ITEMVO","OPEN_RUNE","UPDATE_INLAY","UPDATE_NEW_RUNE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               viewer.initTabbar();
               break;
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
               break;
            case "OPEN_RUNE":
               container.addChild(viewer);
               break;
            case "UPDATE_INLAY":
               viewer.updateBag();
               viewer.updateInlay();
               MagicRuneView(viewer).updateSkill();
               break;
            case "UPDATE_ITEM":
               viewer.updateBag();
               break;
            case "UPDATE_NEW_RUNE":
               if(viewer.parent)
               {
                  if(viewer.getItemVo())
                  {
                     MagicweaponManager.getIns().updateRuneToBody(viewer.getItemVo(),param1.getBody());
                  }
               }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onClick);
         viewer.newRemoveEventListener("change",onChange);
         viewer.newRemoveEventListener("remove",onRemoveRune);
         viewer.newRemoveEventListener("BAG_EXTEND",onBagExtend);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

