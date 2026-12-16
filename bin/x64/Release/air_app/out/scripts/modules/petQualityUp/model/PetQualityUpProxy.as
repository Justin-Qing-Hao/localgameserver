package modules.petQualityUp.model
{
   import com.ywxgame.models.manager.PetHorseManager;
   import controllers.ClickRoleHead;
   import models.EquipmentParam;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   
   public class PetQualityUpProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetQualityUpProxy";
      
      public static const TIME_RECOMMEND:String = "getRecommend";
      
      private static var recommendData:Object;
      
      public function PetQualityUpProxy(param1:String = null, param2:Object = null)
      {
         super("PetQualityUpProxy",param2);
      }
      
      public function andSystem(param1:Object) : void
      {
         sendMessage("scene.petHandler.rebirthWithSystem",andSystemBack,param1);
      }
      
      private function andSystemBack(param1:Object) : void
      {
         updatePetBody(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_PET");
         playEffect("petQualityUp","s1");
         showGetPetName(param1.pet.quality,param1.pet.name + "x1");
      }
      
      public function andMyself(param1:Object) : void
      {
         sendMessage("scene.petHandler.rebirthWithSelf",andMyselfBack,param1);
      }
      
      private function andMyselfBack(param1:Object) : void
      {
         updatePetBody({"pet":param1.pet1});
         updatePetBody({"pet":param1.pet2});
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_PET");
         playEffect("petQualityUp","s2");
         showGetPetName(param1.pet1.quality,param1.pet1.name + "x2");
      }
      
      public function andPlayer(param1:Object) : void
      {
         sendMessage("scene.petHandler.rebirthWithPlayer",andPlayerBack,param1);
      }
      
      private function andPlayerBack(param1:Object) : void
      {
         updatePetBody(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_PET");
         playEffect("petQualityUp","s1");
         showGetPetName(param1.pet.quality,param1.pet.name + "x1");
      }
      
      private function updatePetBody(param1:Object) : void
      {
         checkPetFight(param1,false);
         PetHorseManager.getIns().updateItem(param1);
         checkPetFight(param1,true);
      }
      
      private function checkPetFight(param1:Object, param2:Boolean) : void
      {
         var _loc3_:EquipmentParam = null;
         var _loc4_:UserVO = null;
         var _loc5_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.pet.entityId);
         if(_loc5_.isFight)
         {
            _loc3_ = new EquipmentParam();
            _loc4_ = ClickRoleHead.userVo;
            _loc3_.ChangePet(_loc4_.userId,_loc4_.ps,_loc5_.petUserVo,param2);
            facade.sendNotification("CMD_CHANGE_EQUIP",_loc3_);
         }
      }
      
      private function showGetPetName(param1:int, param2:String) : void
      {
         var _loc3_:Array = ["","一星","二星","三星","四星","五星","六星"];
         param2 = _loc3_[param1] + param2;
         alert(0,ItemVoManager.getIns().getTipIdAndReplace(375,"num",param2));
      }
      
      public function getApplyInfo(param1:Object) : void
      {
         sendMessage("petMate.petMateHandler.getMateData",getApplyInfoBack,param1);
      }
      
      private function getApplyInfoBack(param1:Object) : void
      {
         if(param1.petMate)
         {
            facade.sendNotification("UPRE_UPDATE_PET",param1.petMate);
         }
      }
      
      public function apply(param1:Object) : void
      {
         sendMessage("scene.petHandler.mateApply",applyBack,param1);
      }
      
      private function applyBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         PetHorseManager.getIns().removeItem(param1.entityId);
         facade.sendNotification("UPDATE_UPDOWN",param1.petMate);
         facade.sendNotification("LIST_UPDATE_PET",1);
         alert(380,"上推荐成功");
      }
      
      public function unApply(param1:Object) : void
      {
         sendMessage("scene.petHandler.cancelMateApply",upApplyBack,param1);
      }
      
      private function upApplyBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         PetHorseManager.getIns().addItem(param1.pet);
         facade.sendNotification("UPDATE_UPDOWN",param1.petMate);
         facade.sendNotification("LIST_UPDATE_PET",0);
         alert(0,"下推荐成功");
      }
      
      public function getPet(param1:Object) : void
      {
         sendMessage("scene.petHandler.finishMate",getPetBack,param1);
      }
      
      private function getPetBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         PetHorseManager.getIns().addItem(param1.pet);
         facade.sendNotification("LIST_UPDATE_PET",-1);
         alert(0,"领取成功");
      }
      
      public function getRecommend(param1:Object) : void
      {
         if(getTimerCountDown("getRecommend",countdown).time == countdown)
         {
            sendMessage("scene.petHandler.getRecommendMate",getRecommendBack,param1);
         }
         else
         {
            getRecommendBack(recommendData);
         }
      }
      
      private function getRecommendBack(param1:Object) : void
      {
         recommendData = param1;
         facade.sendNotification("OPEN_PLAYER_RECOMMEND",param1.data);
      }
      
      public function getFindFrend(param1:Object) : void
      {
         sendMessage("petMate.petMateHandler.getMateData",getFindFrendBack,param1);
      }
      
      private function getFindFrendBack(param1:Object) : void
      {
         if(param1.petMate)
         {
            facade.sendNotification("UPDATE_FIND_PET",param1.petMate);
         }
         else
         {
            alert(387,"未找到");
         }
      }
   }
}

