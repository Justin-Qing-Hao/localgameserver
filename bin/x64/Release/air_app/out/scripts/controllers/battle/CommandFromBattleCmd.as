package controllers.battle
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CommandFromBattleCmd extends SimpleCommand
   {
      
      public function CommandFromBattleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         if(param1.getType() == "buyFirework")
         {
            facade.sendNotification("CMD_CREATE_MODULE",{"type":10},"shop");
         }
      }
   }
}

