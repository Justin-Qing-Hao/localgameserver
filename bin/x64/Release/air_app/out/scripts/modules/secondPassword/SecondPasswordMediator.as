package modules.secondPassword
{
   import modules.BasicMediator;
   import modules.secondPassword.model.SPProxy;
   import modules.secondPassword.view.SPChangeMediator;
   import modules.secondPassword.view.SPCreateMediator;
   import modules.secondPassword.view.SPDeleteMediator;
   import modules.secondPassword.view.SPForgetMediator;
   import modules.secondPassword.view.SPHomeMediator;
   import modules.secondPassword.view.SPInputMediator;
   import modules.secondPassword.view.SPResetMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SecondPasswordMediator extends BasicMediator
   {
      
      private var viewer:SecondPasswordModule;
      
      public function SecondPasswordMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SecondPasswordModule;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["close password main"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("close password main" === _loc2_)
         {
            this.removeMySelf();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:Object = param1.localData;
         switch(_loc2_.type)
         {
            case "home":
               facade.sendNotification("OPEN_SP_HOME");
               break;
            case "create":
               facade.sendNotification("OPEN_SP_CREATE");
               break;
            case "change":
               facade.sendNotification("OPEN_SP_CHANGE");
               break;
            case "forget":
               facade.sendNotification("OPEN_SP_FORGET");
               break;
            case "delete":
               facade.sendNotification("OPEN_SP_DELETE");
               break;
            case "reset":
               facade.sendNotification("OPEN_SP_RESET");
               break;
            case "input":
               facade.sendNotification("OPEN_SP_INPUT",_loc2_);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new SPProxy());
         facade.registerMediator(new SPResetMediator("SP_RESET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SPCreateMediator("SP_CREATE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SPInputMediator("SP_INPUT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SPHomeMediator("SP_HOME_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SPForgetMediator("SP_FORGET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SPChangeMediator("SP_CHANGE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SPDeleteMediator("SP_DELETE_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SPProxy");
         facade.removeMediator("SP_RESET_MEDIATOR");
         facade.removeMediator("SP_CREATE_MEDIATOR");
         facade.removeMediator("SP_INPUT_MEDIATOR");
         facade.removeMediator("SP_HOME_MEDIATOR");
         facade.removeMediator("SP_FORGET_MEDIATOR");
         facade.removeMediator("SP_CHANGE_MEDIATOR");
         facade.removeMediator("SP_DELETE_MEDIATOR");
      }
   }
}

