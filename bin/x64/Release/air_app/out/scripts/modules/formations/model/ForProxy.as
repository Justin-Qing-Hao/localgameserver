package modules.formations.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.FormationsManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.backpack.model.BackpackProxy;
   
   public class ForProxy extends RequestProxy
   {
      
      public static const NAME:String = "DTZFProxy";
      
      private var backProxy:BackpackProxy;
      
      public function ForProxy(param1:String = null, param2:Object = null)
      {
         super("DTZFProxy",param2);
         backProxy = new BackpackProxy();
      }
      
      public function equip(param1:Object) : void
      {
         sendMessage("scene.formationHandler.equip",equipBack,param1);
      }
      
      private function equipBack(param1:Object) : void
      {
         if(param1.oldFormationFlag)
         {
            this.unequipBack(param1);
         }
         var _loc2_:ItemVo = BagModelManager.getIns().formationFlags.removeItemByEntityId(param1.entityId);
         FormationsManager.getIns().addItemVo(_loc2_);
         FormationsManager.getIns().addUserItemVo(_loc2_);
         this.updateSave();
         this.playEffectHandler(_loc2_.part);
      }
      
      public function unequip(param1:Object) : void
      {
         this.playEffectHandler(param1.pos);
         sendMessage("scene.formationHandler.unequip",unequipBack,param1);
      }
      
      private function unequipBack(param1:Object) : void
      {
         var _loc2_:ItemVo = this.addBagItem(param1);
         FormationsManager.getIns().removeItemVo(_loc2_);
         FormationsManager.getIns().removeUserItemVo(_loc2_);
         this.updateSave();
      }
      
      private function playEffectHandler(param1:String) : void
      {
         this.playEffect("formations","s" + param1.substr(0,1));
      }
      
      private function addBagItem(param1:Object) : ItemVo
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1.oldFormationFlag);
         BagModelManager.getIns().formationFlags.addItem(_loc2_);
         return _loc2_;
      }
      
      private function updateSave() : void
      {
         facade.sendNotification("UPDATE_FLAG");
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function discard(param1:Object) : void
      {
         sendMessage("scene.formationHandler.discardFormationFlag",discardBack,param1);
      }
      
      private function discardBack(param1:Object) : void
      {
         BagModelManager.getIns().formationFlags.removeItemByEntityId(param1.entityId);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function bagExtend(param1:*) : void
      {
         backProxy.bagExtend(param1);
      }
      
      public function wash(param1:*) : void
      {
         sendMessage("scene.formationHandler.formationFlagRest",washBack,param1);
      }
      
      private function washBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         if(param1.formationFlag.part < 500)
         {
            facade.sendNotification("OPEN_WASH_SURE",param1.formationFlag);
         }
         else
         {
            facade.sendNotification("OPEN_WASH_YAN_SURE",param1.formationFlag);
         }
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function washSure(param1:*) : void
      {
         sendMessage("scene.formationHandler.formationFlagSureRest",washSureBack,param1);
      }
      
      private function washSureBack(param1:Object) : void
      {
         facade.sendNotification("CMD_UPDATE_FLAG",param1.formationFlag);
      }
   }
}

