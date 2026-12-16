package modules.warehouse.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import controllers.ClickRoleHead;
   import localfix.LocalBagCapacityUI;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backpack.model.BackpackProxy;
   import modules.utils.Unify;
   
   public class WarehouseProxy extends BackpackProxy
   {
      
      public static const NAME:String = "WarehouseProxy";
      
      private var itemVo:ItemVo;
      
      private var param:Object;
      
      public function WarehouseProxy(param1:String = null, param2:Object = null)
      {
         super("WarehouseProxy",param2);
      }
      
      public static function get totalSpacePoint() : int
      {
         var _loc1_:Number = Number(Unify.vo(ClickRoleHead.userVo.level,"EXP").spacePoint);
         return _loc1_ * VipModelManager.getIns().vipVo.superWarehouseBate;
      }
      
      public static function get currSpacePoint() : int
      {
         return totalSpacePoint - EveryWeekSetting.getIns().spacePoint;
      }
      
      private function setParam(param1:Object) : void
      {
         itemVo = (param1 as ItemVo).clone;
         param = {
            "itemId":itemVo.id,
            "count":itemVo.count
         };
      }
      
      private function setParamSuper(param1:Object) : void
      {
         itemVo = new ItemVo(param1.itemId,param1.count);
         itemVo.isConsume = ItemVoManager.getIns().getPropVoById(param1.itemId).isConsume;
         itemVo.type = "item";
         param = {
            "itemId":itemVo.id,
            "count":itemVo.count
         };
      }
      
      public function bagToWarehouse(param1:Object) : void
      {
         if(LocalBagCapacityUI.isLocal())
         {
            LocalBagCapacityUI.transfer("bagToWarehouse",param1);
            return;
         }
         this.setParam(param1);
         sendMessage("scene.recordHandler.bagToWarehouse",bagToWarehouseBack,param);
      }
      
      private function bagToWarehouseBack(param1:Object) : void
      {
         BagModelManager.getIns().removeItemBagItem(itemVo);
         if(BagModelManager.getIns().getIsConsumeItem(itemVo))
         {
            BagModelManager.getIns().warehouseUses.addItem(itemVo.clone);
         }
         else
         {
            BagModelManager.getIns().warehouseCommons.addItem(itemVo.clone);
         }
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function warehouseToBag(param1:Object) : void
      {
         if(LocalBagCapacityUI.isLocal())
         {
            LocalBagCapacityUI.transfer("warehouseToBag",param1);
            return;
         }
         this.setParam(param1);
         sendMessage("scene.recordHandler.warehouseToBag",warehouseToBagBack,param);
      }
      
      private function warehouseToBagBack(param1:Object) : void
      {
         BagModelManager.getIns().addItemBagItem(itemVo);
         if(BagModelManager.getIns().getIsConsumeItem(itemVo))
         {
            BagModelManager.getIns().warehouseUses.removeItem(itemVo.clone);
         }
         else
         {
            BagModelManager.getIns().warehouseCommons.removeItem(itemVo.clone);
         }
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function bagToWarehouseSuper(param1:Object) : void
      {
         if(LocalBagCapacityUI.isLocal())
         {
            LocalBagCapacityUI.transfer("bagToSuperWarehouse",param1);
            return;
         }
         this.setParamSuper(param1);
         sendMessage("scene.recordHandler.bagToSuperWarehouse",bagToWarehouseSuperBack,param);
      }
      
      private function bagToWarehouseSuperBack(param1:Object) : void
      {
         this.alert(0,"成功存入");
         EveryWeekSetting.getIns().initData(param1);
         BagModelManager.getIns().removeItemBagItem(itemVo,false);
         if(BagModelManager.getIns().getIsConsumeItem(itemVo))
         {
            BagModelManager.getIns().superWarehouseUses.addItem(itemVo.clone);
         }
         else
         {
            BagModelManager.getIns().superWarehouseCommons.addItem(itemVo.clone);
         }
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function warehouseToBagSuper(param1:Object) : void
      {
         if(LocalBagCapacityUI.isLocal())
         {
            LocalBagCapacityUI.transfer("superWarehouseToBag",param1);
            return;
         }
         this.setParamSuper(param1);
         sendMessage("scene.recordHandler.superWarehouseToBag",warehouseToBagSuperBack,param);
      }
      
      private function warehouseToBagSuperBack(param1:Object) : void
      {
         this.alert(0,"成功取出");
         EveryWeekSetting.getIns().initData(param1);
         BagModelManager.getIns().addItemBagItem(itemVo);
         if(BagModelManager.getIns().getIsConsumeItem(itemVo))
         {
            BagModelManager.getIns().superWarehouseUses.removeItem(itemVo.clone);
         }
         else
         {
            BagModelManager.getIns().superWarehouseCommons.removeItem(itemVo.clone);
         }
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

