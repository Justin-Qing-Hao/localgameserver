package controllers.scene
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TurnCardCmd extends SimpleCommand
   {
      
      private var onBack2:Function;
      
      public function TurnCardCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         onBack2 = param1.getBody().back;
         var _loc2_:RequestVO = new RequestVO("scene.copyHandler.turnCard",null,null,onBack);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onBack(param1:Object) : void
      {
         if(param1.code == 200)
         {
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            facade.sendNotification("UPDATE_ITEM");
            if(param1.everyDaySetting)
            {
               EveryDaySetting.getIns().initData(param1);
            }
         }
         onBack2(param1);
      }
   }
}

