package modules.halo
{
   import modules.BasicMediator;
   import modules.halo.model.HaloProxy;
   import modules.halo.view.HaloActiveMediator;
   import modules.halo.view.HaloFacadeMediator;
   import modules.halo.view.HaloTrainMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HaloMediator extends BasicMediator
   {
      
      private var viewer:HaloModule;
      
      public function HaloMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as HaloModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_ACTIVE");
         }
         else if(param1.data == 1)
         {
            facade.sendNotification("OPEN_TRAIN");
         }
         else if(param1.data == 2)
         {
            facade.sendNotification("OPEN_ACTIVE");
            facade.sendNotification("OPEN_FACADE");
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_HALO",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new HaloProxy());
         facade.registerMediator(new HaloTrainMediator("TRAIN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HaloActiveMediator("ACTIVE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HaloFacadeMediator("FACADE_MEDIATOR",viewComponent,moduleName));
         setTwoHead();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ATTR");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ATTR" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("HaloProxy");
         facade.removeMediator("TRAIN_MEDIATOR");
         facade.removeMediator("ACTIVE_MEDIATOR");
         facade.removeMediator("FACADE_MEDIATOR");
      }
   }
}

