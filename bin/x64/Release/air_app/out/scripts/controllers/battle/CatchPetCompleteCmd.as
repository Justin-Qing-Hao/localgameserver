package controllers.battle
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CatchPetCompleteCmd extends SimpleCommand
   {
      
      public function CatchPetCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:Object = param1.getBody();
      }
   }
}

