package modules.refine.controller
{
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.face.IItemVo;
   import com.ywxgame.models.manager.BagModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.refine.view.InlayMediator;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ItemTranspondCmd extends BasicCommand
   {
      
      private static var typeRefine:int;
      
      private var itemVo:ItemVo;
      
      private var bagManager:BagModelManager = BagModelManager.getIns();
      
      public function ItemTranspondCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = param1.getType();
         if(_loc2_ == "ITEM_FROM_BAG")
         {
            setItemVo(param1.getBody());
            fromBagHandler();
         }
         else if(_loc2_ == "ITEM_TO_BAG")
         {
            setItemVo(param1.getBody());
            toBagHandler();
         }
         else if(_loc2_ == "TYPE_REFINE")
         {
            typeRefine = int(param1.getBody());
         }
      }
      
      private function setItemVo(param1:Object) : void
      {
         itemVo = param1 as ItemVo;
      }
      
      private function fromBagHandler() : void
      {
         var _loc2_:IMediator = null;
         if(itemVo.type == "item")
         {
            checkInlay();
            return;
         }
         var _loc1_:EquipmentVo = ItemVoManager.getIns().getConfigVoById(itemVo.id) as EquipmentVo;
         if(typeRefine == 0)
         {
            if(_loc1_.series == 1)
            {
               CreateComponent.createAutoWarnBar("",3,131);
               return;
            }
            _loc2_ = facade.retrieveMediator("STRONG_MEDIATOR");
         }
         else if(typeRefine == 1)
         {
            if(_loc1_.isAdvance == 0)
            {
               CreateComponent.createAutoWarnBar("",3,132);
               return;
            }
            _loc2_ = facade.retrieveMediator("ADVANCE_MEDIATOR");
         }
         else if(typeRefine == 2)
         {
            if(_loc1_.isReset == 0)
            {
               CreateComponent.createAutoWarnBar("",3,133);
               return;
            }
            _loc2_ = facade.retrieveMediator("WASH_MEDIATOR");
         }
         else if(typeRefine == 3)
         {
            _loc2_ = facade.retrieveMediator("INLAY_MEDIATOR");
         }
         else if(typeRefine == 4)
         {
            if(_loc1_.recastAttr == "-1")
            {
               CreateComponent.createAutoWarnBar("",3,799);
               return;
            }
            _loc2_ = facade.retrieveMediator("RECAST_MEDIATOR");
         }
         if(IItemVo(_loc2_).itemVo)
         {
            addBagBody(IItemVo(_loc2_).itemVo);
         }
         removeBagBody(itemVo);
         IItemVo(_loc2_).itemVo = itemVo;
         facade.sendNotification("UPDATE_ITEM");
      }
      
      private function checkInlay() : void
      {
         var _loc1_:int = 0;
         var _loc2_:InlayMediator = null;
         if(typeRefine == 3)
         {
            _loc1_ = int(ItemVoManager.getIns().getConfigVoById(itemVo.id).propSubType);
            if(_loc1_ == 1)
            {
               _loc2_ = facade.retrieveMediator("INLAY_MEDIATOR") as InlayMediator;
               _loc2_.setStone(itemVo);
            }
         }
      }
      
      private function toBagHandler() : void
      {
         addBagBody(itemVo);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      private function addBagBody(param1:ItemVo) : void
      {
         var _loc2_:Equipment = null;
         if(param1.tempPos == 1)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo1.equipments;
            _loc2_.addItem(param1);
         }
         else if(param1.tempPos == 2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.equipments;
            _loc2_.addItem(param1);
         }
         else if(param1.tempPos == 102)
         {
            bagManager.type = "equipment";
            bagManager.addItem(param1);
         }
      }
      
      private function removeBagBody(param1:ItemVo) : void
      {
         var _loc2_:Equipment = null;
         if(param1.tempPos == 1)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo1.equipments;
            _loc2_.removeItem(param1);
         }
         else if(param1.tempPos == 2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.equipments;
            _loc2_.removeItem(param1);
         }
         else if(param1.tempPos == 102)
         {
            bagManager.type = "equipment";
            bagManager.removeItem(param1);
         }
      }
   }
}

