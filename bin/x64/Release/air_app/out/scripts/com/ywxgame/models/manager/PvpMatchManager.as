package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.PvpSeasonVo;
   import modules.petWar.model.PetWarProxy;
   
   public class PvpMatchManager extends Singleton
   {
      
      public var myPvpVo:PvpSeasonVo = new PvpSeasonVo();
      
      public var hisPvpVo:PvpSeasonVo = new PvpSeasonVo();
      
      public var pvp2Vo:PvpSeasonVo = new PvpSeasonVo();
      
      public var pvpPetVo:PvpSeasonVo = new PvpSeasonVo();
      
      public function PvpMatchManager()
      {
         super();
      }
      
      public static function getIns() : PvpMatchManager
      {
         return Singleton.getIns(PvpMatchManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("pvpSeason"))
         {
            myPvpVo.buildFromObject(param1.pvpSeason);
         }
         if(param1.hasOwnProperty("pvp2Season"))
         {
            pvp2Vo.buildFromObject(param1.pvp2Season);
         }
         if(param1.hasOwnProperty("petPvp"))
         {
            pvpPetVo.buildFromObject(param1.petPvp[PetWarProxy.help.pvp]);
         }
      }
      
      public function setHisPvpVo(param1:Object) : void
      {
         if(param1.hasOwnProperty("pvpSeason"))
         {
            hisPvpVo.buildFromObject(param1.pvpSeason);
            hisPvpVo.fightPower = param1.fightPower;
         }
      }
   }
}

