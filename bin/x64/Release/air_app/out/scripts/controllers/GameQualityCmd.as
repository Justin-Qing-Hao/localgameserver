package controllers
{
   import models.GameData;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GameQualityCmd extends SimpleCommand
   {
      
      public function GameQualityCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         GameData.stage.quality = "best";
      }
   }
}

