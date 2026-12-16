package modules.teams
{
   import com.wdcgame.frame.MediatorBase;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowTeamViewMediator extends MediatorBase
   {
      
      public static const NAME:String = "ShowTeamViewMediator";
      
      public function ShowTeamViewMediator(param1:Object = null)
      {
         super("ShowTeamViewMediator",param1);
      }
      
      public function get mcc() : ShowTeamView
      {
         return viewComponent as ShowTeamView;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
   }
}

