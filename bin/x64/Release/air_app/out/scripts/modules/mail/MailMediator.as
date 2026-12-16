package modules.mail
{
   import modules.BasicMediator;
   import modules.mail.model.MailProxy;
   import modules.mail.view.MailListMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MailMediator extends BasicMediator
   {
      
      private var viewer:MailModule;
      
      private var proxy:MailProxy;
      
      public function MailMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MailModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getRewardAndRemoveMail(param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MailProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MailListMediator("MAIL_LIST_MEDIATOR",viewComponent,moduleName));
      }
      
      private function checkMailData() : void
      {
         viewer.hideShowNoData();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["MAIL_SELECT","MAIL_UPDATE_REMOVE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "MAIL_SELECT":
               _loc2_ = param1.getBody();
               viewer.setData(_loc2_);
               proxy.changeStatus(_loc2_);
               break;
            case "MAIL_UPDATE_REMOVE":
               viewer.updateData();
               checkMailData();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MailProxy");
         facade.removeMediator("MAIL_LIST_MEDIATOR");
      }
   }
}

