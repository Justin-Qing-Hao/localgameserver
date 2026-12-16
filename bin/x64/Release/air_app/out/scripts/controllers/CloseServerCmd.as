package controllers
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CloseServerCmd extends SimpleCommand
   {
      
      public function CloseServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "cmdCloseServer";
         facade.removeProxy("LoginSocketProxy");
      }
   }
}

