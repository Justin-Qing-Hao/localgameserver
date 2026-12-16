package controllers.item
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.PetHorseManager;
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
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PutdownItemCmd extends SimpleCommand
   {
      
      private var assetName:String;
      
      private var callBack:Function;
      
      public function PutdownItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:RequestVO = null;
         var _loc2_:Object = null;
         var _loc5_:String = null;
         var _loc4_:ItemVo = null;
         "CMD_PUT_DOWN_ITEM";
         TipsManager.getIns().removeTips();
         var _loc3_:Object = param1.getBody();
         callBack = _loc3_.callBack;
         assetName = param1.getType();
         _loc4_ = _loc3_.itemVo;
         _loc2_ = {
            "part":_loc4_.part,
            "type":ItemType.getTypeById(_loc4_.id)
         };
         if(GameData.playerIsInTown == false)
         {
            if(_loc4_.configVo && _loc4_.configVo.type == "equipment")
            {
               if(_loc4_.configVo.replace == -1)
               {
                  CreateComponent.createAutoWarnBar(Unify.tip(766));
                  return;
               }
            }
         }
         switch(assetName)
         {
            case "backpack":
            case "petHorse":
               _loc5_ = "scene.characterHandler.takeOffEquip";
               _loc2_.index = _loc3_.index;
               break;
            case "petHorsebackpack":
               _loc5_ = "scene.petHandler.takeOffEquip";
               _loc2_.petEntityId = _loc3_.petEntityId;
         }
         _loc6_ = new RequestVO(_loc5_,_loc2_,backFunction);
         facade.sendNotification("cmdRequestServer",_loc6_);
      }
      
      private function backFunction(param1:Object) : void
      {
         var targetEquipment:Equipment = null;
         var item:ItemVo = null;
         var petInfo:PetInfoVo = null;
         if(param1 == null || param1.hasOwnProperty("code") && Number(param1.code) != 200)
         {
            return;
         }
         var roleIndex:Number = -1;
         if(param1.hasOwnProperty("index"))
         {
            if(param1.index !== 0 && param1.index !== 1)
            {
               return;
            }
            roleIndex = Number(param1.index);
            if(param1.hasOwnProperty("ps") && Number(param1.ps) != roleIndex + 1)
            {
               return;
            }
         }
         if(assetName == "backpack" || assetName == "petHorse")
         {
            if(roleIndex != 0 && roleIndex != 1)
            {
               return;
            }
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
            if(petInfo == null || petInfo.equipment == null)
            {
               return;
            }
            targetEquipment = petInfo.equipment;
         }
         if(!param1.entityId)
         {
            return;
         }
         if(param1.equip != null)
         {
            if(param1.equip.entityId != param1.entityId)
            {
               return;
            }
            item = new ItemVo();
            item.buildFromObject(param1.equip);
         }
         else
         {
            if(assetName == "backpack")
            {
               return;
            }
            item = targetEquipment.getItemByEntityId(param1.entityId);
            if(item == null && assetName == "petHorse")
            {
               item = PetHorseManager.getIns().getPetItemVoByEntityId(param1.entityId);
            }
         }
         if(item == null || item.id <= 0 || item.entityId != param1.entityId)
         {
            return;
         }
         if(assetName != "petHorse" && (!item.type || !item.part))
         {
            return;
         }
         var bag:BagModelManager = BagModelManager.getIns();
         var selectedBagType:String = bag.type;
         if(targetEquipment.getItemByEntityId(param1.entityId) != null)
         {
            targetEquipment.removeItemByEntityId(param1.entityId);
         }
         switch(assetName)
         {
            case "backpack":
               bag.type = item.type;
               bag.addItem(item);
               break;
            case "petHorse":
               PetHorseManager.getIns().setPetFightStatus(item.entityId,-1);
               break;
            case "petHorsebackpack":
               if(petInfo.isPet)
               {
                  if(petInfo.horseUserVo)
                  {
                     petInfo.horseUserVo.equipments.removeItemByEntityId(param1.entityId);
                  }
               }
               else if(petInfo.petUserVo)
               {
                  petInfo.petUserVo.equipments.removeItemByEntityId(param1.entityId);
               }
               item.ClearPetElfAtt();
               bag.type = item.type;
               bag.addItem(item);
         }
         bag.type = selectedBagType;
         if(param1.hasOwnProperty("buffs"))
         {
            BuffSceneManager.getIns().initData(param1.buffs);
            facade.sendNotification("UPDATE_LIGHT_EFFECT");
         }
         facade.sendNotification("UPDATE_ITEM",item,"CMD_PUT_DOWN_ITEM");
         var payload:Object = {
            "itemVo":item,
            "petInfoVo":petInfo
         };
         if(roleIndex == 0 || roleIndex == 1)
         {
            payload.ps = roleIndex + 1;
         }
         facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,payload,"CMD_PUT_DOWN_ITEM");
         if(assetName == "backpack")
         {
            facade.sendNotification(Const.CMD_FASHION_SUIT,2);
         }
         if(Boolean(this.callBack))
         {
            this.callBack();
         }
      }
   }
}

