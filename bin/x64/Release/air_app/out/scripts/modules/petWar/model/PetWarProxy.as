package modules.petWar.model
{
   import com.ywxgame.models.manager.PvpMatchManager;
   import models.proxys.RequestProxy;
   import models.vo.pet.PetBattleHelperVo;
   import modules.utils.Unify;
   
   public class PetWarProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetWarProxy";
      
      public static var serverData:Object;
      
      private static var _help:PetBattleHelperVo;
      
      public function PetWarProxy(param1:String = null, param2:Object = null)
      {
         super("PetWarProxy",param2);
      }
      
      public static function get help() : PetBattleHelperVo
      {
         if(!_help)
         {
            _help = Unify.vo(1,"PetBattleHelper");
         }
         return _help;
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.getPetPVPInfo",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         PvpMatchManager.getIns().initData(param1);
         serverData = param1.petPvp;
         facade.sendNotification("INFO_INIT_COM");
      }
      
      public function setPetList(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.setPetLib",getPetListBack,param1);
      }
      
      private function getPetListBack(param1:Object) : void
      {
         serverData = param1.petPvp;
         facade.sendNotification("UPDATE_PW_DATA");
      }
      
      public function upgradePet(param1:Object) : void
      {
         sendMessage("cene.petPvpHandler.addSysPetLv",upgradePetBack,param1);
      }
      
      private function upgradePetBack(param1:Object) : void
      {
      }
      
      public function setFightGroup(param1:Object, param2:int = 1) : void
      {
         param1 = String(param1);
         var _loc3_:Array = serverData.pet.btlPet;
         if(param2 == 1)
         {
            if(_loc3_.indexOf(param1) == -1)
            {
               _loc3_.push(param1);
            }
         }
         else
         {
            _loc3_.splice(param1,1);
         }
         sendMessage("scene.petPvpHandler.setBattleGroup",setFightGroupBack,{"btlList":_loc3_});
      }
      
      private function setFightGroupBack(param1:Object) : void
      {
         serverData = param1.petPvp;
         facade.sendNotification("UPDATE_PW_DATA");
      }
      
      public function setTallyGroup(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.setTallyGroup",setTallyGroupBack,param1);
      }
      
      public function setTianFuGroup(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.setTianFuGroup",setTallyGroupBack,param1);
      }
      
      private function setTallyGroupBack(param1:Object) : void
      {
         serverData = param1.petPvp;
         facade.sendNotification("UPDATE_PW_FULU");
      }
      
      public function startMatch(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.matchStart",startMatchpBack,param1);
      }
      
      private function startMatchpBack(param1:Object) : void
      {
         facade.sendNotification("START_MATCH");
      }
      
      public function cancelMatch(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.matchCancel",cancelMatchBack,param1);
      }
      
      private function cancelMatchBack(param1:Object) : void
      {
         facade.sendNotification("CANCEL_MATCH");
      }
      
      public function getRank(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.getPVPRank",getRankBack,param1);
      }
      
      private function getRankBack(param1:Object) : void
      {
         facade.sendNotification("RANK_UPDATE",param1);
      }
      
      public function getMyInfo(param1:Object) : void
      {
         sendMessage("scene.petPvpHandler.getMyPVPRank",getMyInfoBack,param1);
      }
      
      private function getMyInfoBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY",param1);
      }
   }
}

