package controllers.item
{
   import com.ywxgame.models.manager.PetHorseManager;
   import controllers.ClickRoleHead;
   import models.EquipmentParam;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.ItemVo;
   import modules.utils.prop.ItemType;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeEquipmentCmd extends SimpleCommand
   {
      
      public function ChangeEquipmentCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:PetInfoVo = null;
         var _loc7_:Boolean = false;
         Const.CMD_CHANGE_EQUIPMENT;
         var _loc6_:ItemVo = param1.getBody() as ItemVo;
         var _loc10_:String = param1.getType();
         var _loc9_:UserVO = ClickRoleHead.userVo;
         var _loc4_:int = _loc9_ != null ? _loc9_.ps : 1;
         var _loc2_:Object = param1.getBody();
         if(!_loc6_ && _loc2_ != null)
         {
            _loc6_ = _loc2_.itemVo;
            if(_loc2_.ps)
            {
               _loc4_ = int(_loc2_.ps);
               if(_loc4_ != 1 && _loc4_ != 2)
               {
                  return;
               }
               _loc9_ = _loc4_ == 1 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2;
            }
            _loc11_ = _loc2_.petInfoVo;
         }
         if(_loc6_ == null || _loc9_ == null)
         {
            return;
         }
         var _loc8_:String = _loc6_.part;
         var _loc3_:int = ItemVoManager.getIns().getPropAttribute(_loc6_.id,"resourceId") as int;
         var _loc5_:EquipmentParam = new EquipmentParam();
         if(_loc10_ == "CMD_PUT_DOWN_ITEM")
         {
            _loc3_ = -1;
         }
         if(ItemType.getTypeById(_loc6_.id) == "pet")
         {
            _loc11_ = PetHorseManager.getIns().getPetInfoVoByEntityId(_loc6_.entityId);
            _loc7_ = _loc11_.petItemVo.isFight;
            _loc5_.ChangePet(_loc9_.userId,_loc4_,_loc11_.petUserVo,_loc7_);
         }
         else if(ItemType.getTypeById(_loc6_.id) == "amulet")
         {
            _loc7_ = _loc9_.equipments.amulet != null;
            _loc5_.ChangeMagicWeapon(_loc9_.userId,_loc4_,_loc6_,_loc7_);
         }
         else if(ItemType.getTypeById(_loc6_.id) == "title")
         {
            _loc7_ = _loc9_.equipments.title != null;
            if(_loc10_ == "CMD_PUT_DOWN_ITEM")
            {
               _loc7_ = false;
            }
            _loc5_.ChangeManTitle(_loc9_.userId,_loc4_,_loc3_,_loc7_);
         }
         else if(ItemType.getTypeById(_loc6_.id) == "fairy")
         {
            _loc7_ = _loc9_.equipments.fairy != null;
            if(_loc10_ == "CMD_PUT_DOWN_ITEM")
            {
               _loc7_ = false;
            }
            _loc5_.ChangeFairy(_loc9_.userId,_loc4_,_loc6_,_loc7_);
         }
         else if(_loc6_.type === "petElf")
         {
            _loc7_ = !!_loc11_.equipment.petElf;
            _loc5_.ChangePetElf(_loc9_.userId,_loc4_,_loc11_.petUserVo,_loc7_);
         }
         else if(_loc6_.type === "weaponSpirit")
         {
            _loc7_ = _loc9_.equipments.weaponSpirit != null;
            if(_loc10_ == "CMD_PUT_DOWN_ITEM")
            {
               _loc7_ = false;
            }
            _loc5_.ChangeWeaponSpirit(_loc9_.userId,_loc4_,_loc6_,_loc7_);
         }
         else
         {
            _loc5_.ChangeYf_Mz_Wp_Cb(_loc9_.userId,_loc4_,_loc8_,_loc3_);
         }
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc5_);
      }
   }
}

