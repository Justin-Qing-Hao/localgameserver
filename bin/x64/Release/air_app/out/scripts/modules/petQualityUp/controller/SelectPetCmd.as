package modules.petQualityUp.controller
{
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.PetHorseManager;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SelectPetCmd extends BasicCommand
   {
      
      public static var p1Pos:String;
      
      public static var p2Pos:String;
      
      public static var p1Vo:PetInfoVo;
      
      public static var p2Vo:PetInfoVo;
      
      public static var playerRid:String;
      
      public static var playerRecommendId:String;
      
      public static var myPetInfoVo:PetInfoVo;
      
      public function SelectPetCmd()
      {
         super();
      }
      
      public static function removeData1() : void
      {
         p1Pos = "NO_PET";
         p1Vo = null;
      }
      
      public static function removeData2() : void
      {
         p2Pos = "NO_PET";
         p2Vo = null;
      }
      
      public static function checkPos(param1:String) : Boolean
      {
         return p1Pos == param1 || p2Pos == param1;
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:PetInfoVo = null;
         var _loc2_:String = null;
         "CMD_SELECT_PET";
         var _loc4_:Object = param1.getBody();
         var _loc5_:String = param1.getType();
         if(p1Pos == "NO_PET")
         {
            _loc3_ = this.checkData(_loc4_);
            p1Vo = _loc3_;
            if(!_loc3_.isPet)
            {
               alert(0,"坐宠暂不支持转生，请先切换成战宠再试。");
               return;
            }
            if(p2Vo && p2Vo.petItemVo.sex == _loc3_.petItemVo.sex)
            {
               alert(0,"同性不可转生");
               return;
            }
            if(!hasConfig(_loc3_))
            {
               alert(0,"该宠物暂不支持转生");
               return;
            }
            p1Pos = _loc5_;
         }
         else
         {
            if(p2Pos != "NO_PET")
            {
               alert(0,"位置已满");
               return;
            }
            _loc3_ = this.checkData(_loc4_);
            if(_loc5_ == "FROM_MYSELF")
            {
               _loc2_ = Unify.getIdValue(p1Vo.petItemVo.id,_loc3_.petItemVo.id);
               if(!ItemVoManager.getIns().hasConfigVoById(_loc2_,"PetQualityUp"))
               {
                  alert(0,"不匹配");
                  return;
               }
               if(p1Vo.petItemVo.sex == _loc3_.petItemVo.sex)
               {
                  alert(0,"同性不可转生");
                  return;
               }
            }
            p2Pos = _loc5_;
            p2Vo = _loc3_;
         }
         facade.sendNotification("SEND_PET_FACTORY",_loc3_);
      }
      
      private function hasConfig(param1:PetInfoVo) : Boolean
      {
         var _loc2_:String = Unify.getIdValue(param1.petItemVo.id,param1.petItemVo.id);
         return ItemVoManager.getIns().hasConfigVoById(_loc2_,"PetQualityUp");
      }
      
      private function checkData(param1:Object) : PetInfoVo
      {
         var _loc2_:PetInfoVo = null;
         if(param1 is PetInfoVo)
         {
            _loc2_ = param1 as PetInfoVo;
         }
         return _loc2_;
      }
      
      public function switchover(param1:Object) : void
      {
         sendMessage("scene.petHandler.petHorseSwitch",switchoverBack,param1);
      }
      
      private function switchoverBack(param1:Object) : void
      {
         PetHorseManager.getIns().updateItem(param1,"AC_switch");
         facade.sendNotification("UPDATE_PET");
         alert(0,"切换成功，可以转生。");
      }
   }
}

