package modules.stove.view
{
   import com.ywxgame.face.IItemVo;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import models.vo.module.ComposeVo;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.stove.model.StoveProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StoveMakeMediator extends EventMediator implements IItemVo
   {
      
      private var viewer:StoveMakeView = new StoveMakeView();
      
      private var bagType:int;
      
      private var proxy:StoveProxy;
      
      public function StoveMakeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("STOVE_LEVEL_UPDATE",onSendUpdateLevel);
         viewer.newAddEventListener("STOVE_ADD_EXP",onSendUpdateLevel);
         proxy = facade.retrieveProxy("StoveProxy") as StoveProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1.indexOf("btnGoGet") == 0)
         {
            _loc3_ = int(param1.split("btnGoGet")[1]);
            _loc2_ = viewer.targetIdNums[_loc3_ - 1];
            Unify.openModule("propExchange",_loc2_);
            return;
         }
         if(!viewer.hasCan)
         {
            viewer.alert(0,"道具不足");
            return;
         }
         if(BagModelManager.getIns().useItems.hasEmptyNum == 0 || BagModelManager.getIns().commonItems.hasEmptyNum == 0)
         {
            proxy.alert(0,"请预留1个材料背包和消耗品背包格子");
            return;
         }
         if(param1 == "btn_allUse")
         {
            var request:Object = viewer.data;
            request.oneClick = 1;
            viewer.againSure(0,"按当前配方和可用材料一次炼制最大次数（最多999次），确定继续？").backFunction = function():void
            {
               proxy.make(request);
            };
         }
         else if(param1 == "btn_submit")
         {
            proxy.make(viewer.data);
         }
         else if(param1 == "btn_batch")
         {
            facade.sendNotification("OPEN_BATCH_MEDIATOR",viewer.comConfiyVo);
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"ITEM_TO_BAG");
      }
      
      private function onSendUpdateLevel(param1:MoonEvent) : void
      {
         if(param1.type == "STOVE_LEVEL_UPDATE")
         {
            facade.sendNotification("STOVE_LEVEL_UPDATE");
         }
         else if(param1.type == "STOVE_ADD_EXP")
         {
            proxy.addExp({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","CLEAR_ITEM","UPDATE_MAKE","STOVE_REMOVE_DATA","STOVE_ADD_EXP","scene.itemHandler.propExchange","UPDATE_SHOP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "STOVE_REMOVE_DATA":
               viewer.removeData();
               break;
            case "UPDATE_MAKE":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               viewer.updateItem();
               playEffect();
               if(viewer.hasCan == false)
               {
                  facade.sendNotification("REMOVE_ICON");
               }
               break;
            case "CLEAR_ITEM":
               itemVo = null;
               break;
            case "STOVE_ADD_EXP":
               viewer.updateText();
               break;
            case "scene.itemHandler.propExchange":
            case "UPDATE_SHOP":
               viewer.updateItem();
         }
      }
      
      private function playEffect() : void
      {
         if(proxy.isBatch == false)
         {
            proxy.playEffect("stove","s" + viewer.index);
         }
      }
      
      public function get itemVo() : ItemVo
      {
         return viewer.itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         if(viewer.parent)
         {
            viewer.itemVo = param1;
         }
      }
      
      public function get composeVo() : ComposeVo
      {
         return viewer.composeVo;
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("STOVE_LEVEL_UPDATE",onSendUpdateLevel);
         viewer.newRemoveEventListener("STOVE_ADD_EXP",onSendUpdateLevel);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

