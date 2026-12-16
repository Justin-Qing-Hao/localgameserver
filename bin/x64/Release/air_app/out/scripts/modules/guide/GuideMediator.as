package modules.guide
{
   import modules.BasicMediator;
   import modules.guide.view.ArrowMediator;
   import modules.guide.view.NewOldMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GuideMediator extends BasicMediator
   {
      
      private var viewer:GuideModule;
      
      public function GuideMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GuideModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new ArrowMediator("ARROW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new NewOldMediator("NEW_OLD_MEDIATOR",viewComponent,moduleName));
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_NEW_OLD_MEDIATOR");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_GUIDE" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_GUIDE"];
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("ARROW_MEDIATOR");
         facade.removeMediator("NEW_OLD_MEDIATOR");
      }
   }
}

