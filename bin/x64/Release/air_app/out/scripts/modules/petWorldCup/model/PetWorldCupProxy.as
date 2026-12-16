package modules.petWorldCup.model
{
   import com.ywxgame.models.manager.PwcManager;
   import models.proxys.RequestProxy;
   
   public class PetWorldCupProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetWorldCupProxy";
      
      private var area:int = 0;
      
      private var final:int = 0;
      
      private var rank:int = 0;
      
      public function PetWorldCupProxy(param1:String = null, param2:Object = null)
      {
         super("PetWorldCupProxy",param2);
      }
      
      public function getConfig(param1:Object) : void
      {
         sendMessage("scene.petWorldCupHandler.getWorldCupConfig",getConfigBack,param1);
      }
      
      private function getConfigBack(param1:Object) : void
      {
         PwcManager.getIns().initData(param1);
         facade.sendNotification("INIT_CONFIG");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      public function pkAreaData(param1:Object) : void
      {
         area = param1.area;
         var _loc2_:Object = PwcManager.getIns().getAreaData(area);
         if(_loc2_)
         {
            facade.sendNotification("UPDATE_PK_DATA",_loc2_);
         }
         else
         {
            sendMessage("scene.petWorldCupHandler.getPetWorldCupAreaData",pkAreaDataBack,param1);
         }
      }
      
      private function pkAreaDataBack(param1:Object) : void
      {
         PwcManager.getIns().pustAreaData(param1.area,param1);
         facade.sendNotification("UPDATE_PK_DATA",param1);
      }
      
      public function pkFinalData(param1:Object) : void
      {
         var _loc2_:Object = PwcManager.getIns().getFinalData(final);
         if(_loc2_)
         {
            facade.sendNotification("UPDATE_PK_DATA",_loc2_);
         }
         else
         {
            sendMessage("scene.petWorldCupHandler.getPetWorldCupData",pkFinalDataBack,param1,alwayFinalDataBack);
         }
      }
      
      private function pkFinalDataBack(param1:Object) : void
      {
         PwcManager.getIns().pustFinalData(final,param1);
         facade.sendNotification("UPDATE_PK_DATA",param1);
      }
      
      private function alwayFinalDataBack(param1:Object) : void
      {
         if(param1.code == 500)
         {
            facade.sendNotification("OPEN_AREA");
         }
      }
      
      public function saveTeam(param1:Object) : void
      {
         if(area > 0)
         {
            param1["area"] = area;
         }
         sendMessage("scene.petWorldCupHandler.updatePetWorldCupTeam",saveTeamBack,param1);
      }
      
      private function saveTeamBack(param1:Object) : void
      {
         var _loc5_:int = int(param1.group);
         var _loc2_:int = int(param1.area);
         var _loc3_:String = param1.data.rid;
         var _loc4_:Object = param1.data.pets;
         if(PwcManager.getIns().isFinal)
         {
            PwcManager.getIns().updateFinalData(_loc2_,_loc5_,_loc3_,_loc4_);
            param1 = PwcManager.getIns().getFinalData(_loc2_);
         }
         else
         {
            PwcManager.getIns().updateAreaData(_loc2_,_loc5_,_loc3_,_loc4_);
            param1 = PwcManager.getIns().getAreaData(_loc2_);
         }
         facade.sendNotification("UPDATE_PK_DATA",param1);
      }
      
      public function getRank(param1:Object) : void
      {
         rank = param1.id;
         var _loc2_:Object = PwcManager.getIns().getRankData(rank);
         if(_loc2_)
         {
            facade.sendNotification("UPDATE_RANK_DATA",_loc2_);
         }
         else
         {
            sendMessage("scene.petWorldCupHandler.getPetWorldCupRank",getRankBack,param1);
         }
      }
      
      private function getRankBack(param1:Object) : void
      {
         PwcManager.getIns().pustRankData(rank,param1);
         facade.sendNotification("UPDATE_RANK_DATA",param1);
      }
      
      public function guess(param1:Object) : void
      {
         sendMessage("scene.petWorldCupHandler.guessChampion",guessBack,param1);
      }
      
      private function guessBack(param1:Object) : void
      {
         alert(0,"竞猜成功");
         PwcManager.getIns().updateGuess(param1);
         facade.sendNotification("UPDATE_GUESS_DATA",param1);
      }
   }
}

