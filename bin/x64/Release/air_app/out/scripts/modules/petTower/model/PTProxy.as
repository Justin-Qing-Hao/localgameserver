package modules.petTower.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PetTowerManager;
   import localfix.LocalPetTrialUI;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   
   public class PTProxy extends RequestProxy
   {
      
      public static const NAME:String = "PTProxy";
      
      public static var petDungeonId:int;
      
      public function PTProxy(param1:String = null, param2:Object = null)
      {
         super("PTProxy",param2);
      }
      
      public static function getPvpReward(param1:int) : Array
      {
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("PvpReward");
         var _loc2_:Array = [];
         for each(var _loc3_:Object in _loc4_)
         {
            if(_loc3_.isOpen == 1)
            {
               if(_loc3_.winNum == param1)
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         return _loc2_;
      }
      
      public function reset(param1:Object) : void
      {
         if(LocalPetTrialUI.isLocal())
         {
            LocalPetTrialUI.action("resetPetChallengeDungeon",param1);
            return;
         }
         sendMessage("scene.petHandler.resetPetChallengeDungeon",resetBack,param1);
      }
      
      protected function resetBack(param1:Object) : void
      {
         PetTowerManager.getIns().updatePetDungeonSetting(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_VIEW");
         alert(0,"重置成功");
      }
      
      public function goNextLayer(param1:Object) : void
      {
         if(LocalPetTrialUI.isLocal())
         {
            LocalPetTrialUI.action("toNextLayer",param1);
            return;
         }
         if(PetTowerManager.getIns().currLayer < CommonConfig.PetChallengeLayerMax)
         {
            sendMessage("scene.petHandler.toNextLayer",goNextLayerBack,param1);
         }
         else
         {
            alert(553);
         }
      }
      
      protected function goNextLayerBack(param1:Object) : void
      {
         PetTowerManager.getIns().updatePetDungeonSetting(param1);
         facade.sendNotification("UPDATE_VIEW");
      }
      
      public function goPrevLayer(param1:Object) : void
      {
         if(LocalPetTrialUI.isLocal())
         {
            LocalPetTrialUI.action("resetPreLayer",param1);
            return;
         }
         sendMessage("scene.petHandler.resetPreLayer",goPrevLayerBack,param1);
      }
      
      protected function goPrevLayerBack(param1:Object) : void
      {
         PetTowerManager.getIns().updatePetDungeonSetting(param1);
         facade.sendNotification("UPDATE_VIEW");
      }
      
      public function saveTeam(param1:Object) : void
      {
         if(LocalPetTrialUI.isLocal())
         {
            LocalPetTrialUI.action("savePetDungeonTeam",param1);
            return;
         }
         sendMessage("scene.petHandler.savePetDungeonTeam",saveTeamBack,param1);
         PetTowerManager.getIns().updateTeam(param1);
      }
      
      protected function saveTeamBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_TEAM");
      }
      
      public function startFight(param1:Object) : void
      {
         PetTowerManager.getIns().startFight(param1,null);
      }
   }
}

