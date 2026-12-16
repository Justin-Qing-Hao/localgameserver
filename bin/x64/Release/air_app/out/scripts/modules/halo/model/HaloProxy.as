package modules.halo.model
{
   import com.ywxgame.models.manager.HaloManager;
   import models.EquipmentParam;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   
   public class HaloProxy extends RequestProxy
   {
      
      public static const NAME:String = "HaloProxy";
      
      public function HaloProxy(param1:String = null, param2:Object = null)
      {
         super("HaloProxy",param2);
      }
      
      public function active(param1:Object) : void
      {
         sendMessage("scene.haloHandler.activeHalo",activeBack,param1);
      }
      
      private function activeBack(param1:Object) : void
      {
         this.alert(0,"激活成功");
         this.updateSaveData(param1);
         HaloManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ATTR");
      }
      
      public function train(param1:Object) : void
      {
         sendMessage("scene.haloHandler.trainHalo",trainBack,param1);
      }
      
      private function trainBack(param1:Object) : void
      {
         this.alert(0,"激活成功");
         this.updateSaveData(param1);
         HaloManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ATTR");
      }
      
      public function upDown(param1:Object) : void
      {
         sendMessage("scene.haloHandler.equipHalo",upDownBack,param1);
      }
      
      private function upDownBack(param1:Object) : void
      {
         HaloManager.getIns().setBody(param1.haloId);
         var _loc3_:Number = 0;
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.haloId = HaloManager.getIns().getBody();
            _loc3_ = HaloManager.getIns().getMyHaloFacade(UserModelManager.getIns().playerUserVo1.haloId);
            UserModelManager.getIns().playerUserVo1.haloFacadeId = _loc3_;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.haloId = HaloManager.getIns().getBody();
            _loc3_ = HaloManager.getIns().getMyHaloFacade(UserModelManager.getIns().playerUserVo2.haloId);
            UserModelManager.getIns().playerUserVo2.haloFacadeId = _loc3_;
         }
         var _loc2_:EquipmentParam = new EquipmentParam();
         _loc2_.ChangeHalo(UserModelManager.getIns().getCurretPlayerInfo().uid,1,_loc3_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc2_);
         _loc2_.ChangeHalo(UserModelManager.getIns().getCurretPlayerInfo().uid,2,_loc3_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc2_);
         facade.sendNotification("UPDATE_UP_DOWN");
      }
      
      public function activeFacade(param1:Object) : void
      {
         sendMessage("scene.haloHandler.activeFacade",activeFacadeBack,param1);
      }
      
      private function activeFacadeBack(param1:Object) : void
      {
         this.alert(0,"激活成功");
         this.updateSaveData(param1);
         HaloManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ATTR");
      }
      
      public function useFacade(param1:Object) : void
      {
         sendMessage("scene.haloHandler.changeFacade",useFacadeBack,param1);
      }
      
      private function useFacadeBack(param1:Object) : void
      {
         HaloManager.getIns().initData(param1);
         var _loc2_:Number = 0;
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.haloId = HaloManager.getIns().getBody();
            _loc2_ = HaloManager.getIns().getMyHaloFacade(UserModelManager.getIns().playerUserVo1.haloId);
            UserModelManager.getIns().playerUserVo1.haloFacadeId = _loc2_;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.haloId = HaloManager.getIns().getBody();
            _loc2_ = HaloManager.getIns().getMyHaloFacade(UserModelManager.getIns().playerUserVo2.haloId);
            UserModelManager.getIns().playerUserVo2.haloFacadeId = _loc2_;
         }
         facade.sendNotification("UPDATE_ATTR");
      }
      
      public function setHaloShow(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setShowHalo",setHaloShowBack,param1);
      }
      
      private function setHaloShowBack(param1:*) : void
      {
         var _loc3_:Number = NaN;
         trace(param1);
         var _loc2_:int = param1.index + 1;
         var _loc5_:Boolean = param1.show == 1;
         if(param1.index == 0)
         {
            UserModelManager.getIns().playerUserVo1.showHalo = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         else
         {
            UserModelManager.getIns().playerUserVo2.showHalo = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         var _loc4_:EquipmentParam = new EquipmentParam();
         _loc4_.ChangeShowHalo(_loc3_,_loc2_,_loc5_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc4_);
      }
   }
}

