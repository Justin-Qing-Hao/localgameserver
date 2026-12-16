package controllers.item
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import controllers.ClickRoleHead;
   import models.GameData;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.ItemType;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PutonItemCmd extends SimpleCommand
   {
      
      private var assetName:String;
      
      private var index:int;
      
      public function PutonItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:RequestVO = null;
         var _loc2_:Object = null;
         var _loc6_:String = null;
         var _loc5_:ItemVo = null;
         var _loc4_:ItemVo = null;
         "CMD_PUT_ON_ITEM";
         var _loc3_:Object = param1.getBody();
         assetName = param1.getType();
         if(_loc3_ == null || _loc3_.itemVo == null)
         {
            return;
         }
         var requestIndex:Number = _loc3_.hasOwnProperty("index") ? Number(_loc3_.index) : ClickRoleHead.userVo.ps - 1;
         if(requestIndex != 0 && requestIndex != 1)
         {
            return;
         }
         index = requestIndex;
         if((index == 0 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2) == null)
         {
            return;
         }
         _loc5_ = _loc3_.itemVo;
         _loc2_ = {
            "entityId":_loc5_.entityId,
            "type":ItemType.getTypeById(_loc5_.id)
         };
         if(GameData.playerIsInTown == false)
         {
            if(_loc5_.configVo && _loc5_.configVo.type == "equipment")
            {
               if(_loc5_.configVo.replace == -1)
               {
                  CreateComponent.createAutoWarnBar(Unify.tip(767));
                  return;
               }
               _loc4_ = (index == 0 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2).equipments.getItemByPart(_loc5_.part);
               if(_loc4_ != null)
               {
                  if(_loc4_.configVo.replace == -1)
                  {
                     CreateComponent.createAutoWarnBar(Unify.tip(768));
                     return;
                  }
               }
            }
         }
         switch(assetName)
         {
            case "backpack":
            case "petHorse":
               _loc6_ = "scene.characterHandler.putOnEquip";
               _loc2_.index = index;
               break;
            case "petHorsebackpack":
               _loc6_ = "scene.petHandler.putOnEquip";
               _loc2_.petEntityId = _loc3_.petEntityId;
         }
         _loc7_ = new RequestVO(_loc6_,_loc2_,backFunction);
         facade.sendNotification("cmdRequestServer",_loc7_);
      }
      
      private function backFunction(param1:Object) : void
      {
         var targetEquipment:Equipment = null;
         var item:ItemVo = null;
         var oldItem:ItemVo = null;
         var petInfo:PetInfoVo = null;
         var bag:BagModelManager = BagModelManager.getIns();
         if(param1 == null || param1.hasOwnProperty("code") && Number(param1.code) != 200)
         {
            return;
         }
         var roleIndex:Number = param1.hasOwnProperty("index") ? Number(param1.index) : index;
         if(roleIndex != 0 && roleIndex != 1)
         {
            return;
         }
         if(param1.hasOwnProperty("ps") && Number(param1.ps) != roleIndex + 1)
         {
            return;
         }
         if(assetName == "backpack" || assetName == "petHorse")
         {
            if((roleIndex == 0 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2) == null)
            {
               return;
            }
            targetEquipment = (roleIndex == 0 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2).equipments;
         }
         else
         {
            if(assetName != "petHorsebackpack")
            {
               return;
            }
            petInfo = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.petEntityId);
            if(petInfo == null || petInfo.petUserVo == null)
            {
               return;
            }
         }
         if(assetName != "petHorse")
         {
            if(param1.equip == null || !param1.equipEntityId || param1.equip.entityId != param1.equipEntityId)
            {
               return;
            }
            item = new ItemVo();
            item.buildFromObject(param1.equip);
            if(item.id <= 0 || !item.part || !item.type)
            {
               return;
            }
         }
         else
         {
            item = PetHorseManager.getIns().getPetItemVoByEntityId(param1.equipEntityId);
            if(item == null)
            {
               return;
            }
         }
         var selectedBagType:String = bag.type;
         if(assetName != "petHorse")
         {
            bag.type = item.type;
         }
         switch(assetName)
         {
            case "backpack":
               if(param1.oldEntityId && param1.oldEntityId != param1.equipEntityId)
               {
                  oldItem = targetEquipment.removeItemByEntityId(param1.oldEntityId);
                  if(param1.oldEquip != null && param1.oldEquip.entityId == param1.oldEntityId)
                  {
                     if(oldItem == null)
                     {
                        oldItem = new ItemVo();
                     }
                     oldItem.buildFromObject(param1.oldEquip);
                  }
                  if(oldItem != null)
                  {
                     if(bag.getItemByEntityId(oldItem.entityId,false) == null)
                     {
                        bag.addItem(oldItem);
                     }
                     bag.type = selectedBagType;
                     facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,{
                        "itemVo":oldItem,
                        "ps":roleIndex + 1
                     },"CMD_PUT_DOWN_ITEM");
                     bag.type = item.type;
                  }
               }
               if(bag.getItemByEntityId(item.entityId,false) != null)
               {
                  bag.removeItemByEntityId(item.entityId);
               }
               if(targetEquipment.getItemByEntityId(item.entityId) != null)
               {
                  targetEquipment.removeItemByEntityId(item.entityId);
               }
               targetEquipment.addItem(item);
               break;
            case "petHorse":
               if(param1.oldEntityId && param1.oldEntityId != param1.equipEntityId)
               {
                  PetHorseManager.getIns().setPetFightStatus(param1.oldEntityId,-1);
                  oldItem = PetHorseManager.getIns().getPetItemVoByEntityId(param1.oldEntityId);
                  targetEquipment.removeItemByEntityId(param1.oldEntityId);
                  if(oldItem != null)
                  {
                     facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,{
                        "itemVo":oldItem,
                        "ps":roleIndex + 1
                     },"CMD_PUT_DOWN_ITEM");
                  }
               }
               PetHorseManager.getIns().setPetFightStatus(param1.equipEntityId,int(roleIndex));
               if(targetEquipment.getItemByEntityId(item.entityId) != null)
               {
                  targetEquipment.removeItemByEntityId(item.entityId);
               }
               targetEquipment.addItem(item);
               break;
            case "petHorsebackpack":
               if(param1.oldEntityId && param1.oldEntityId != param1.equipEntityId)
               {
                  oldItem = petInfo.petUserVo.equipments.removeItemByEntityId(param1.oldEntityId);
                  if(petInfo.horseUserVo)
                  {
                     petInfo.horseUserVo.equipments.removeItemByEntityId(param1.oldEntityId);
                  }
                  if(param1.oldEquip != null && param1.oldEquip.entityId == param1.oldEntityId)
                  {
                     if(oldItem == null)
                     {
                        oldItem = new ItemVo();
                     }
                     oldItem.buildFromObject(param1.oldEquip);
                  }
                  if(oldItem != null)
                  {
                     oldItem.ClearPetElfAtt();
                     if(bag.getItemByEntityId(oldItem.entityId,false) == null)
                     {
                        bag.addItem(oldItem);
                     }
                     bag.type = selectedBagType;
                     facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,{
                        "itemVo":oldItem,
                        "petInfoVo":petInfo,
                        "ps":roleIndex + 1
                     },"CMD_PUT_DOWN_ITEM");
                     bag.type = item.type;
                  }
               }
               if(bag.getItemByEntityId(item.entityId,false) != null)
               {
                  bag.removeItemByEntityId(item.entityId);
               }
               if(petInfo.petUserVo.equipments.getItemByEntityId(item.entityId) != null)
               {
                  petInfo.petUserVo.equipments.removeItemByEntityId(item.entityId);
               }
               petInfo.petUserVo.equipments.addItem(item);
               if(petInfo.horseUserVo)
               {
                  if(petInfo.horseUserVo.equipments.getItemByEntityId(item.entityId) != null)
                  {
                     petInfo.horseUserVo.equipments.removeItemByEntityId(item.entityId);
                  }
                  petInfo.horseUserVo.equipments.addItem(item);
               }
         }
         bag.type = selectedBagType;
         if(param1.hasOwnProperty("buffs"))
         {
            BuffSceneManager.getIns().initData(param1.buffs);
            facade.sendNotification("UPDATE_LIGHT_EFFECT");
         }
         facade.sendNotification("UPDATE_ITEM",item,"CMD_PUT_ON_ITEM");
         facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,{
            "itemVo":item,
            "petInfoVo":petInfo,
            "ps":roleIndex + 1
         },"CMD_PUT_ON_ITEM");
         if(assetName == "backpack")
         {
            facade.sendNotification(Const.CMD_FASHION_SUIT,2);
         }
      }
   }
}

