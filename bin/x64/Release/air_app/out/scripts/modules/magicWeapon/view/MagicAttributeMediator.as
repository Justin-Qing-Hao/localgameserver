package modules.magicWeapon.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicAttributeMediator extends EventMediator
   {
      
      private var viewer:MagicAttributeView = new MagicAttributeView();
      
      private var bagType:int;
      
      public function MagicAttributeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var proxy:MagicWeaponProxy;
         var param:Object;
         var itemCount:int;
         var itemId:int;
         var tipId:int;
         var index:int;
         var btnName:String = param1;
         if(btnName == "btn_qyxl")
         {
            facade.sendNotification("OPEN_STRONG_MEDIATOR",viewer.getItemVo().cloneToObject());
            return;
         }
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
         param = {"entityId":viewer.getItemVo().entityId};
         itemCount = 0;
         itemId = 0;
         index = viewer.getItemVo().index;
         if(!proxy.checkIsDo({
            "entityId":viewer.getItemVo().entityId,
            "index":index
         }))
         {
            return;
         }
         TipsManager.getIns().removeTips();
         switch(btnName)
         {
            case "btnCz":
               itemId = CommonConfig.growthRateReset;
               itemCount = BagModelManager.getIns().getUseItemNumById(itemId);
               tipId = 173;
               param.attr = 1;
               param.type = 1;
               param.itemId = itemId;
               break;
            case "BtnZf":
               itemId = CommonConfig.fiveElementsReset;
               itemCount = BagModelManager.getIns().getUseItemNumById(itemId);
               tipId = 174;
               param.attr = 2;
               param.type = 1;
               param.itemId = itemId;
               break;
            case "btnSxcz":
               facade.sendNotification("OPEN_MAGIC_RESET_SELECT_MEDIATOR");
               return;
            case "btnFree":
               viewer.againSure(287).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     proxy.resetVip(param);
                  };
               })();
               return;
         }
         proxy.param = param;
         if(itemCount != 0)
         {
            proxy.reset(param);
         }
         else
         {
            viewer.fastBuyItem({
               "itemId":itemId,
               "backFun":proxy.reset,
               "params":[param]
            });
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
         return ["UPDATE_DATA","CLOSE_VIEW","UPDATE_ITEMVO","OPEN_ATTRIBUTE","UPDATE_STRONG_VALUE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
               break;
            case "OPEN_ATTRIBUTE":
               container.addChild(viewer);
               break;
            case "UPDATE_STRONG_VALUE":
               MagicAttributeView(viewer).updateSrValue(param1.getBody());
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

