package models.constants
{
   public class RouteConst
   {
      
      public static const EnterRecord:String = "connector.entryHandler.entry";
      
      public static const EnterScene:String = "scene.playerHandler.enterScene";
      
      public static const CreateSinglePlayerCopy:String = "scene.copyHandler.createSinglePlayerCopy";
      
      public static const FinishSinglePlayerCopy:String = "scene.copyHandler.finishSingleCopy";
      
      public static const SyncDropInfo:String = "scene.copyHandler.syncDropInfo";
      
      public static const TurnCard:String = "scene.copyHandler.turnCard";
      
      public static const CatchHorse:String = "scene.animalHandler.catchHorse";
      
      public static const CatchPet:String = "scene.petHandler.capture";
      
      public static const Auth:String = "connector.entryHandler.auth";
      
      public static const EnterLeagueRoom:String = "scene.leagueHandler.enterLeagueRoom";
      
      public static const RoleMove:String = "league.leagueHandler.roleMove";
      
      public static const LeaveLeagueRoom:String = "league.leagueHandler.leaveLeagueRoom";
      
      public static const ChangeScene:String = "scene.playerHandler.changeArea";
      
      public static const EnterArena:String = "scene.copyHandler.enterArena";
      
      public static const Land_SEED:String = "scene.leagueHandler.tillLand";
      
      public static const Land_WATER:String = "scene.leagueHandler.wateringSeed";
      
      public static const Land_Harvest:String = "scene.leagueHandler.getResultItem";
      
      public static const Land_ClearCD:String = "scene.leagueHandler.removeLandCD";
      
      public static const LAND_SEED_POD:String = "scene.leagueHandler.getResultItemToBag";
      
      public static const RECORD_EXCEPTION:String = "scene.playerSecondHandler.playerCheat";
      
      public static const UPDATE_SAILING_INFO:String = "scene.playerSecondHandler.updateSailingInfo";
      
      public static const LeagueBossCalDamage:String = "scene.leagueBossHandler.calDamage";
      
      public static const EnterLegBossRoom:String = "scene.leagueBossHandler.enterLeagueBossRoom";
      
      public static const LeagueBoss_ROLE_DEAD:String = "scene.leagueBossHandler.killByLeagueBoss";
      
      public static const LeagueBoss_ROLE_REPLAY:String = "scene.leagueBossHandler.resurgenceLeagueBoss";
      
      public static const LeagueBos_ROLE_LEAVE:String = "league.leagueHandler.leaveLeagueBossRoom";
      
      public static const LeagueBoss_GET_REWARD:String = "scene.leagueBossHandler.getLeagueBossRewardInfo";
      
      public static const CHANGE_PROFESSION:String = "scene.playerThirdHandler.changeProfession";
      
      public function RouteConst()
      {
         super();
      }
   }
}

