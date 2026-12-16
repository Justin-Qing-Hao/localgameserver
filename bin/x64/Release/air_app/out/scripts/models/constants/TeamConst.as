package models.constants
{
   public class TeamConst
   {
      
      public static const OPEN_REVIVE:Boolean = true;
      
      public static const CMD_CREATE:String = "teamCmdCreate";
      
      public static const CMD_RECEIVE_SERVER_FRAME:String = "qcOnReceive";
      
      public static const CMD_SEND_KEY:String = "qcSendKey";
      
      public static const ROUTE_START_PK:String = "scene.leagueHandler.startPkPlayer";
      
      public static const CMD_START_PK:String = "cmdStartqc";
      
      public static const CMD_LOGIN_SERVER:String = "cmdLoginServerTeam";
      
      public static const NF_ALL_LOAD_COMPLETE:String = "nfAllLoadComplete";
      
      public static const CMD_BATTLE_EXIT:String = "qcCmdBattleExit";
      
      public static const ROUTE_INVITE_PLAYER:String = "scene.leagueHandler.invitePlayer";
      
      public static const CMD_INVITE_PLAYER:String = "qcCmdInvitePlayer";
      
      public static const CMD_ON_INVITE:String = "qcOnInvite";
      
      public static const ROUTE_ANSWER_INVITE:String = "scene.leagueHandler.answerInvitePlayer";
      
      public static const CMD_ANSWER_INVITE:String = "qcAnswerinvite";
      
      public static const ROUTE_PREPAR_CREATE_ONLINE_COPY:String = "room.waitingRoomHandler.prepareCreateOnlineCopy";
      
      public static const ROUTE_NOTICE_ONLINE_COPY_LOADING_PROGRESS:String = "room.waitingRoomHandler.loadingProgress";
      
      public function TeamConst()
      {
         super();
      }
   }
}

