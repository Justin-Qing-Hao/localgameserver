package controllers.item
{
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ItemTranspondCmd extends BasicCommand
   {
      
      protected var itemVo:ItemVo;
      
      protected var bagManager:BagModelManager = BagModelManager.getIns();
      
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
      }
      
      protected function setItemVo(param1:Object) : void
      {
         itemVo = param1 as ItemVo;
         if(itemVo.entityId == null)
         {
            itemVo = itemVo.clone;
            itemVo.count = 1;
         }
      }
      
      protected function fromBagHandler() : void
      {
      }
      
      protected function toBagHandler() : void
      {
         addBagBody(itemVo);
         facade.sendNotification("REFRESH_BAG");
      }
      
      protected function addBagBody(param1:ItemVo) : void
      {
         var _loc2_:ItemVo = null;
         bagManager.type = param1.tempType;
         if(param1.entityId)
         {
            bagManager.addItem(param1);
         }
         else
         {
            _loc2_ = bagManager.getUseItemVoById(param1.id);
            if(_loc2_)
            {
               bagManager.setItemCount(param1.id,param1.count);
            }
            else
            {
               bagManager.addItem(param1);
            }
         }
      }
      
      protected function removeBagBody(param1:ItemVo) : void
      {
         var _loc2_:ItemVo = null;
         bagManager.type = param1.tempType;
         if(param1.entityId)
         {
            bagManager.removeItem(param1);
         }
         else
         {
            _loc2_ = bagManager.getUseItemVoById(param1.id);
            if(_loc2_)
            {
               bagManager.setItemCount(param1.id,-1 * param1.count);
            }
         }
      }
   }
}

