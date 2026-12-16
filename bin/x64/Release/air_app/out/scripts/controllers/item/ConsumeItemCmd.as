package controllers.item
{
   import com.ywxgame.models.manager.BagModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.utils.prop.ItemType;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ConsumeItemCmd extends SimpleCommand
   {
      
      public function ConsumeItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var selectedBagType:String = BagModelManager.getIns().type;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:PropVo = null;
         "CMD_CONSUME_ITEM";
         var _loc3_:Object = param1.getBody();
         if(_loc3_.hasOwnProperty("consume"))
         {
            _loc6_ = _loc3_.consume;
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc5_];
               if(_loc4_.type == "coin")
               {
                  UserModelManager.getIns().updateMoney(_loc4_.subType,_loc4_.count,-1);
               }
               else if(ItemType.isSeven(_loc4_.type))
               {
                  BagModelManager.getIns().type = _loc4_.type;
                  _loc4_.id = _loc4_.subType;
                  if(_loc4_.type == "item")
                  {
                     if(BagModelManager.getIns().getIsConsumeItemById(_loc4_.id))
                     {
                        _loc4_.isConsume = 1;
                     }
                     _loc2_ = ItemVoManager.getIns().getPropVoById(_loc4_.id);
                     if(_loc2_.isConsume == 2)
                     {
                        _loc4_.type = "ITEM_CARD";
                     }
                  }
                  BagModelManager.getIns().removeItemByObj(_loc4_);
               }
               _loc5_++;
            }
         }
         BagModelManager.getIns().type = selectedBagType;
      }
   }
}

