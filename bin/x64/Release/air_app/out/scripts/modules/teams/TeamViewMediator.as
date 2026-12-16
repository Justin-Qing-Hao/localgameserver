package modules.teams
{
   import com.wdcgame.frame.MediatorBase;
   import models.vo.TeamVO;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamViewMediator extends MediatorBase
   {
      
      public static const NAME:String = "TeamViewMediator";
      
      private var _inter:uint;
      
      public function TeamViewMediator(param1:Object = null)
      {
         super("TeamViewMediator",param1);
      }
      
      public function get mcc() : TeamView
      {
         return viewComponent as TeamView;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "onPlayerJoinWaitingRoom":
               mcc.updateTeamVO(param1.getBody() as TeamVO);
               break;
            case "onKickOutWaitingRoom":
               mcc.updateTeamVO(param1.getBody() as TeamVO);
               break;
            case "onPlayerLeaveWaitingRoom":
               mcc.updateTeamVO(param1.getBody() as TeamVO);
               break;
            case "onPingWaitingRoom":
               mcc.onPingWaitingRoom(param1.getBody());
         }
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      private function ping() : void
      {
         facade.sendNotification("cmdTeamOperate",{
            "op":10,
            "roomId":getViewComponent().obj.team.roomId
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["onPlayerJoinWaitingRoom","onKickOutWaitingRoom","onPlayerLeaveWaitingRoom","onPingWaitingRoom"];
      }
   }
}

