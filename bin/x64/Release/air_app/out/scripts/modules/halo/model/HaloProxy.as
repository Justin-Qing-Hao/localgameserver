package modules.halo.model
{
   import com.ywxgame.models.manager.HaloManager;
   import models.EquipmentParam;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   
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
         refreshEquippedHalo();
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
         refreshEquippedHalo();
         facade.sendNotification("UPDATE_ATTR");
      }
      
      private function refreshEquippedHalo() : void
      {
         var manager:UserModelManager = UserModelManager.getIns();
         refreshPlayer(manager.playerUserVo1,1);
         refreshPlayer(manager.playerUserVo2,2);
      }

      private function refreshPlayer(player:UserVO,slot:int) : void
      {
         if(!player)
         {
            return;
         }
         player.haloId = HaloManager.getIns().getBody();
         player.haloFacadeId = HaloManager.getIns().getMyHaloFacade(player.haloId);
         var change:EquipmentParam = new EquipmentParam();
         change.ChangeHalo(player.userId,slot,player.showHalo == 1 ? player.haloFacadeId : -1);
         facade.sendNotification("CMD_CHANGE_EQUIP",change);
      }

      public function setHaloShow(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setShowHalo",setHaloShowBack,param1);
      }
      
      private function setHaloShowBack(param1:*) : void
      {
         var manager:UserModelManager = UserModelManager.getIns();
         var player:UserVO = param1.index == 0 ? manager.playerUserVo1 : manager.playerUserVo2;
         if(!player)
         {
            return;
         }
         player.showHalo = int(param1.show);
         var change:EquipmentParam = new EquipmentParam();
         change.ChangeShowHalo(player.userId,int(param1.index) + 1,player.showHalo == 1);
         facade.sendNotification("CMD_CHANGE_EQUIP",change);
      }
   }
}

