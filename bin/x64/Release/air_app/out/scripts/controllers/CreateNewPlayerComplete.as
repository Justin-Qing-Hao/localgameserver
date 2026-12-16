package controllers
{
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CreateNewPlayerComplete extends SimpleCommand
   {
      
      public function CreateNewPlayerComplete()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         CommandModelManager.goToBattle(1001,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
      }
   }
}

