package controllers.createModule
{
   import com.ywxgame.models.manager.SocialManager;
   import controllers.ModuleCommand;
   import models.managers.CommandModelManager;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateMatchEntry extends ModuleCommand
   {
      
      public function CreateMatchEntry()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_MATCH_ENTRY";
         this.inputPassword();
      }
      
      private function inputPassword() : void
      {
         var tips:String = ItemVoManager.getIns().getTipsContentById(464);
         var password:String = SocialManager.getIns().matchTown;
         CreateComponent.createPassword(tips).backFunction = (function():*
         {
            var back:Function;
            return back = function(param1:String):void
            {
               if(password == param1)
               {
                  sendMessage();
               }
               else
               {
                  CreateComponent.createAutoWarnBar("密码错误");
               }
            };
         })();
      }
      
      private function sendMessage() : void
      {
         var _loc1_:int = 2101;
         CommandModelManager.exitBattle();
         CommandModelManager.goToTown(11,100);
         facade.sendNotification("CLOSE_MODULE");
      }
   }
}

