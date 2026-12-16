package controllers.battle
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FinishNewBattleCompleteCmd extends SimpleCommand
   {
      
      public function FinishNewBattleCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_FINISH_NEW_BATTLE";
         super.execute(param1);
         facade.sendNotification("CMD_CREATE_MODULE",null,"guide");
      }
   }
}

