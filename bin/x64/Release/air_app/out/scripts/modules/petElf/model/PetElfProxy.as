package modules.petElf.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import models.proxys.RequestProxy;
   import models.vo.pet.PetElfAdvanceVo;
   import models.vo.pet.PetElfRefinePropVo;
   import models.vo.pet.PetElfRefineVo;
   import models.vo.pet.PetElfVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   
   public class PetElfProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetElfProxy";
      
      public static var tabbarIndex:int = 0;
      
      private var param:Object = {};
      
      public function PetElfProxy(param1:String = null, param2:Object = null)
      {
         super("PetElfProxy",param2);
      }
      
      public static function canSend(param1:Prop) : Boolean
      {
         var _loc3_:PetElfVo = null;
         var _loc5_:int = 0;
         var _loc2_:PetElfRefineVo = null;
         var _loc4_:PetElfAdvanceVo = null;
         switch(int(PetElfProxy.tabbarIndex))
         {
            case 0:
               _loc3_ = param1.petElfVo;
               _loc5_ = param1.itemVo.level + 1;
               _loc2_ = Unify.vo(_loc3_.refineType + "_" + _loc3_.quality + "_" + _loc5_,"PetElfRefine");
               if(_loc2_)
               {
                  return true;
               }
               CreateComponent.createAutoWarnBar("不可以成长，需要进阶。",3,987);
               return false;
            case 1:
               _loc4_ = Unify.vo(param1.petElfVo.id,"PetElfAdvance");
               if(_loc4_ && param1.itemVo.level >= _loc4_.refineNum)
               {
                  return true;
               }
               if(_loc4_)
               {
                  CreateComponent.createAutoWarnBar("不可以进阶",3,988);
               }
               else
               {
                  CreateComponent.createAutoWarnBar("满级",3,994);
               }
               return false;
            case 2:
               if(param1.itemVo.level != 0 || param1.petElfVo.id != param1.petElfVo.originalId)
               {
                  return true;
               }
               CreateComponent.createAutoWarnBar("不可以重生",3,989);
               return false;
            case 3:
               if(param1.petElfVo.resolveItem != "-1")
               {
                  return true;
               }
               CreateComponent.createAutoWarnBar("不可以放生",3,990);
               return false;
            default:
               return false;
         }
      }
      
      public function strong(param1:Object) : void
      {
         param["itemId"] = param1["itemId"];
         sendMessage("scene.petHandler.refinePetElf",strongBack,param1);
      }
      
      private function strongBack(param1:Object) : void
      {
         trace(param1);
         this.updateSaveData(param1);
         if(param1.pet)
         {
            PetHorseManager.getIns().updateItem(param1);
         }
         facade.sendNotification("UPDATE_PET_ELF",param1);
         var _loc4_:PetElfRefinePropVo = Unify.vo(param.itemId,"PetElfRefineProp");
         var _loc3_:int = int(_loc4_.refineExp.split(";").indexOf(String(param1.exp)));
         var _loc2_:String = _loc4_.tips.split(";")[_loc3_];
         this.alert(0,_loc2_);
      }
      
      public function evolve(param1:Object) : void
      {
         sendMessage("scene.petHandler.advancePetElf",evolveBack,param1);
      }
      
      private function evolveBack(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(param1.stuffs)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.stuffs.length)
            {
               BagModelManager.getIns().petElfs.removeItemByEntityId(param1.stuffs[_loc2_]);
               _loc2_++;
            }
         }
         this.updateSaveData(param1);
         if(param1.pet)
         {
            PetHorseManager.getIns().updateItem(param1);
         }
         facade.sendNotification("UPDATE_PET_ELF",param1);
         this.alert(0,"进阶成功");
      }
      
      public function rebirth(param1:Object) : void
      {
         sendMessage("scene.petHandler.rebirthPetElf",rebirthBack,param1);
      }
      
      private function rebirthBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         if(param1.pet)
         {
            PetHorseManager.getIns().updateItem(param1);
         }
         facade.sendNotification("UPDATE_PET_ELF",param1);
         this.alert(0,"重生成功");
      }
      
      public function free(param1:Object) : void
      {
         sendMessage("scene.petHandler.freePetElf",freeBack,param1);
      }
      
      private function freeBack(param1:Object) : void
      {
         this.removePetElf(param1);
         this.updateSaveData(param1);
         if(param1.pet)
         {
            PetHorseManager.getIns().updateItem(param1);
         }
         facade.sendNotification("UPDATE_PET_ELF",param1);
         this.alert(0,"放生成功");
      }
      
      private function removePetElf(param1:Object) : void
      {
         if(param1.petElfEntityId)
         {
            BagModelManager.getIns().petElfs.removeItemByEntityId(param1.petElfEntityId);
         }
      }
   }
}

