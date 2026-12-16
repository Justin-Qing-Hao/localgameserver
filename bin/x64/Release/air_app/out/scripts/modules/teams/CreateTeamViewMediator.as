package modules.teams
{
   import com.wdcgame.frame.MediatorBase;
   
   public class CreateTeamViewMediator extends MediatorBase
   {
      
      public static const NAME:String = "CreateTeamViewMediator";
      
      public function CreateTeamViewMediator(param1:Object = null)
      {
         super("CreateTeamViewMediator",param1);
      }
      
      public function get mcc() : CreateTeamView
      {
         return viewComponent as CreateTeamView;
      }
   }
}

