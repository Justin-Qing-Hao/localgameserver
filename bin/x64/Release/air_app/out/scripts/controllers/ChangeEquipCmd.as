package controllers
{
   import com.wdcgame.engine.error.NullError;
   import models.EquipmentParam;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeEquipCmd extends SimpleCommand
   {
      
      public function ChangeEquipCmd()
      {
         super();
         "CMD_CHANGE_EQUIP";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:EquipmentParam = param1.getBody() as EquipmentParam;
         if(!_loc2_)
         {
            throw new NullError("敏感EquipmentParam");
         }
         facade.sendNotification("nfPlayerChangeFashion",_loc2_);
      }
   }
}

