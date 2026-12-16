package modules.stove.controller
{
   import com.ywxgame.face.IItemVo;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.module.ComposeVo;
   import models.vo.players.ItemVo;
   import modules.stove.view.StoveMakeMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ItemTranspondCmd extends SimpleCommand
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
      }
      
      protected function fromBagHandler() : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:IMediator = facade.retrieveMediator("MAKE_MEDIATOR");
         var _loc2_:ComposeVo = StoveMakeMediator(_loc4_).composeVo;
         var _loc1_:Boolean = false;
         if(_loc2_.joinId == "-1")
         {
            return;
         }
         _loc3_ = _loc2_.joinId.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            if(itemVo.id == int(_loc3_[_loc5_]))
            {
               _loc1_ = true;
               break;
            }
            _loc5_++;
         }
         if(_loc1_ == false)
         {
            return;
         }
         removeBagBody(itemVo);
         IItemVo(_loc4_).itemVo = itemVo;
         facade.sendNotification("REFRESH_BAG");
      }
      
      protected function toBagHandler() : void
      {
         addBagBody(itemVo);
         facade.sendNotification("REFRESH_BAG");
      }
      
      protected function addBagBody(param1:ItemVo) : void
      {
         bagManager.type = param1.tempType;
         bagManager.addItem(param1);
      }
      
      protected function removeBagBody(param1:ItemVo) : void
      {
         bagManager.type = param1.tempType;
         bagManager.removeItem(param1);
      }
   }
}

