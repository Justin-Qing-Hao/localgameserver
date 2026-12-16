package controllers.item
{
   import com.ywxgame.models.manager.BagModelManager;
   import controllers.ClickRoleHead;
   import models.constants.Const;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UpdateItemCom extends SimpleCommand
   {
      
      public function UpdateItemCom()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:ItemVo = null;
         "CMD_UPDATE_ITEM";
         var _loc2_:Object = param1.getBody();
         var _loc4_:UserVO = ClickRoleHead.userVo;
         if(_loc4_.equipments.hasItemByEntityId(_loc2_.entityId))
         {
            _loc3_ = _loc4_.equipments.getItemByEntityId(_loc2_.entityId);
            facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,_loc3_,"CMD_PUT_DOWN_ITEM");
            _loc4_.equipments.updateItemByObject(_loc2_);
            _loc3_ = _loc4_.equipments.getItemByEntityId(_loc2_.entityId);
            facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,_loc3_,"CMD_PUT_ON_ITEM");
         }
         else
         {
            BagModelManager.getIns().type = param1.getType();
            BagModelManager.getIns().updateItemByObject(_loc2_);
         }
      }
   }
}

